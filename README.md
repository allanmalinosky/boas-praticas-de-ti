# Manuais de TI passo a passo

Manuais e scripts comentados que acompanham os posts de @allanmalinosky.tech no Instagram e do LinkedIn, sobre tecnologia, segurança e LGPD, para Windows e Linux.

| Tema | Manual | Script |
|---|---|---|
| Backup e restauração no PostgreSQL | [PDF](manuais/backup-e-restauracao-postgresql.pdf) | [Linux](scripts/backup-restaurar-postgresql.sh) · [Windows](scripts/backup-restaurar-postgresql.ps1) |
| Do MySQL 8.0 para o 8.4 LTS | [PDF](manuais/mysql-80-para-84.pdf) | [Linux](scripts/verificar-mysql.sh) · [Windows](scripts/verificar-mysql.ps1) (só leitura) |
| Cópia para homologação sem dados pessoais | [PDF](manuais/lgpd-copia-para-homologacao.pdf) | [SQL, Windows e Linux](scripts/descaracterizar-copia.sql) |
| Privilégio mínimo no PostgreSQL | [PDF](manuais/privilegio-minimo-postgresql.pdf) | [SQL, Windows e Linux](scripts/privilegio-minimo.sql) |

## Antes de usar um script

- Abra o arquivo e leia os comentários: cada etapa está explicada.
- Troque os nomes de banco, tabela e usuário, que são exemplos.
- Teste em homologação, com backup, antes de pensar em produção.
- Nenhum script pede ou guarda senha, baixa arquivos ou envia dados para fora.

## O que foi testado

Os scripts `.sh` e `.sql` foram executados no Ubuntu 24.04, com PostgreSQL 16 e MySQL 8.0 (o verificador do MySQL Shell não foi executado). Os `.ps1`, para Windows, ainda não foram executados.

## Sugestões

Achou um erro ou tem uma ideia de tema? Abra uma *issue* ou envie um *pull request*. Toda sugestão é lida e testada antes de entrar. Veja o [CONTRIBUTING.md](CONTRIBUTING.md).
