# Só leitura: mostra o serviço, a versão do MySQL e os usuários com o método antigo de senha.
# Uso (PowerShell, com a pasta bin do MySQL no PATH): .\verificar-mysql.ps1
# A senha é pedida pelo próprio cliente mysql. Este script não guarda senha.
# Se o Windows bloquear o script baixado, leia o conteúdo e libere só este arquivo e só nesta janela:
#   Unblock-File .\verificar-mysql.ps1
#   Set-ExecutionPolicy -Scope Process RemoteSigned
param([string]$Usuario = 'root')
$ErrorActionPreference = 'Stop'

Get-Service MySQL* | Format-Table Status, Name, DisplayName

Write-Host 'Versão do servidor e usuários com mysql_native_password (desativado por padrão na 8.4):'
mysql -u $Usuario -p -e "SELECT VERSION(); SELECT user, host FROM mysql.user WHERE plugin = 'mysql_native_password';"
if ($LASTEXITCODE -ne 0) { throw 'O cliente mysql terminou com erro' }
