# Gera o backup de um banco PostgreSQL, restaura em um banco de TESTE e compara o número de linhas.
# Não altera o banco original. Só apaga o banco de teste que este script criou.
#
# Uso (PowerShell, com a pasta bin do PostgreSQL no PATH):
#   .\backup-restaurar-postgresql.ps1 -Banco loja -Tabela pedidos
# As ferramentas do PostgreSQL pedem a senha em cada etapa (6 vezes). Este script não guarda senha.
# Se o Windows bloquear o script baixado, leia o conteúdo e libere só este arquivo e só nesta janela:
#   Unblock-File .\backup-restaurar-postgresql.ps1
#   Set-ExecutionPolicy -Scope Process RemoteSigned
param(
    [Parameter(Mandatory)][ValidatePattern('^[A-Za-z_][A-Za-z0-9_]*$')][string]$Banco,
    [Parameter(Mandatory)][ValidatePattern('^[A-Za-z_][A-Za-z0-9_]*$')][string]$Tabela,
    [string]$Usuario = 'postgres'
)
$ErrorActionPreference = 'Stop'

# Para o script se a última ferramenta terminou com erro
function Confirmar($etapa) { if ($LASTEXITCODE -ne 0) { throw "Falhou: $etapa" } }

$teste = "${Banco}_restauracao_$(Get-Date -Format yyyyMMddHHmmss)"
$arquivo = Join-Path (Get-Location) "$Banco-$(Get-Date -Format yyyyMMddHHmmss).dump"

Write-Host "1/4 Gerando o backup em $arquivo"
pg_dump -U $Usuario -Fc -d $Banco -f $arquivo
if ($LASTEXITCODE -ne 0) {
    # Não deixa para trás um arquivo vazio ou incompleto com cara de backup
    if (Test-Path $arquivo) { Remove-Item $arquivo }
    throw 'Falhou: pg_dump'
}
Get-FileHash $arquivo | Format-List Algorithm, Hash

Write-Host "2/4 Restaurando no banco de teste $teste"
createdb -U $Usuario $teste; Confirmar 'createdb'
try {
    $tempo = Measure-Command { pg_restore -U $Usuario -d $teste $arquivo }
    Confirmar 'pg_restore'
    Write-Host "Tempo de restauração: $([int]$tempo.TotalSeconds) segundos"

    Write-Host "3/4 Comparando a tabela $Tabela"
    $origem = psql -U $Usuario -d $Banco -tAc "SELECT count(*) FROM $Tabela"; Confirmar 'contagem na origem'
    $copia = psql -U $Usuario -d $teste -tAc "SELECT count(*) FROM $Tabela"; Confirmar 'contagem na cópia'
    Write-Host "Origem: $origem linhas | Cópia: $copia linhas"
}
finally {
    # Roda mesmo com erro: o banco de teste é uma cópia completa dos dados
    Write-Host '4/4 Apagando o banco de teste'
    dropdb -U $Usuario $teste
    if ($LASTEXITCODE -ne 0) { Write-Warning "Apague o banco de teste manualmente: $teste" }
}
Write-Host "Pronto. O backup ficou em ${arquivo}: guarde uma cópia cifrada fora do computador."
