#!/usr/bin/env bash
# Só leitura: mostra a versão do MySQL e os usuários com o método antigo de senha.
# Se o MySQL Shell estiver instalado, roda também o verificador oficial de atualização para a 8.4.
# Uso: bash verificar-mysql.sh
set -euo pipefail

echo "Versão do servidor:"
sudo mysql -N -e "SELECT VERSION();"

echo "Usuários com mysql_native_password (desativado por padrão na 8.4):"
sudo mysql -N -e "SELECT CONCAT(user, '@', host) FROM mysql.user WHERE plugin = 'mysql_native_password';"

if command -v mysqlsh >/dev/null; then
  mysqlsh -- util checkForServerUpgrade root@localhost:3306 --target-version=8.4
else
  echo "MySQL Shell não instalado: verificador de atualização não executado."
fi
