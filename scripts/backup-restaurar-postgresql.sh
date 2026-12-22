#!/usr/bin/env bash
# Gera o backup de um banco PostgreSQL, restaura em um banco de TESTE e compara o número de linhas.
# Não altera o banco original. Só apaga o banco de teste que este script criou.
#
# Uso (no servidor Linux, com um usuário que tenha sudo):
#   bash backup-restaurar-postgresql.sh loja pedidos
#     loja    = banco de origem
#     pedidos = tabela usada na comparação
set -euo pipefail

banco="${1:?Informe o banco. Exemplo: bash backup-restaurar-postgresql.sh loja pedidos}"
tabela="${2:?Informe a tabela usada na comparação}"
# Só letras, números e _ nos nomes: evita que um nome estranho vire comando
[[ "$banco" =~ ^[A-Za-z_][A-Za-z0-9_]*$ && "$tabela" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || { echo "Nome inválido"; exit 1; }

teste="${banco}_restauracao_$(date +%Y%m%d%H%M%S)"
pasta="$(sudo -u postgres mktemp -d)"          # pasta temporária que só o usuário postgres lê
arquivo="$pasta/$banco.dump"
cd /

echo "1/4 Gerando o backup em $arquivo"
if ! sudo -u postgres pg_dump -Fc -d "$banco" -f "$arquivo"; then
  sudo rm -rf -- "$pasta"                      # não deixa um arquivo vazio com cara de backup
  echo "Falhou: pg_dump"; exit 1
fi
sudo sha256sum "$arquivo"

echo "2/4 Restaurando no banco de teste $teste"
sudo -u postgres createdb "$teste"
# Roda ao sair, mesmo com erro: o banco de teste é uma cópia completa dos dados
apagar_teste() {
  echo "4/4 Apagando o banco de teste"
  sudo -u postgres dropdb "$teste" || echo "Atenção: apague o banco de teste manualmente: $teste"
}
trap apagar_teste EXIT
inicio=$SECONDS
sudo -u postgres pg_restore -d "$teste" "$arquivo"
echo "Tempo de restauração: $((SECONDS - inicio)) segundos"

echo "3/4 Comparando a tabela $tabela"
origem="$(sudo -u postgres psql -d "$banco" -tAc "SELECT count(*) FROM \"$tabela\"")"
copia="$(sudo -u postgres psql -d "$teste" -tAc "SELECT count(*) FROM \"$tabela\"")"
echo "Origem: $origem linhas | Cópia: $copia linhas"

trap - EXIT
apagar_teste
echo "Pronto. O backup ficou em $arquivo: mova para um lugar definitivo, com cópia cifrada fora do servidor."
