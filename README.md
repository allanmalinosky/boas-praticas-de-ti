# Boas práticas de TI

Manuais e scripts comentados que acompanham os posts de @allanmalinosky.tech no Instagram e do LinkedIn, sobre tecnologia, segurança e LGPD, para Windows e Linux.

| Tema | Manual | Script |
|---|---|---|
| Backup e restauração no PostgreSQL | [PDF](manuais/backup-e-restauracao-postgresql.pdf) | [Linux](scripts/backup-restaurar-postgresql.sh) · [Windows](scripts/backup-restaurar-postgresql.ps1) |
| Do MySQL 8.0 para o 8.4 LTS | [PDF](manuais/mysql-80-para-84.pdf) | [Linux](scripts/verificar-mysql.sh) · [Windows](scripts/verificar-mysql.ps1) (só leitura) |
| Cópia para homologação sem dados pessoais | [PDF](manuais/lgpd-copia-para-homologacao.pdf) | [SQL, Windows e Linux](scripts/descaracterizar-copia.sql) |
| Privilégio mínimo no PostgreSQL | [PDF](manuais/privilegio-minimo-postgresql.pdf) | [SQL, Windows e Linux](scripts/privilegio-minimo.sql) |
| IP na prática: ver, configurar e testar o endereço do computador | [Para ler e imprimir](manuais/ip-na-pratica-folha.pdf) · [Em formato de palestra](manuais/ip-na-pratica-palestra.pdf) | Comandos dentro do PDF |

Fontes da série sobre redes: [bibliografia em PDF](manuais/bibliografia-redes.pdf).

## Antes de usar um script

- Abra o arquivo e leia os comentários: cada etapa está explicada.
- Troque os nomes de banco, tabela e usuário, que são exemplos.
- Teste em homologação, com backup, antes de pensar em produção.
- Nenhum script pede ou guarda senha, baixa arquivos ou envia dados para fora.

## Se o Windows bloquear o script

O PowerShell pode impedir a execução de scripts baixados da internet. Leia o arquivo e, se concordar com o que ele faz, libere só ele e só na janela aberta:

```powershell
Unblock-File .\verificar-mysql.ps1
Set-ExecutionPolicy -Scope Process RemoteSigned
.\verificar-mysql.ps1
```

Ao fechar a janela, a regra volta ao que era. Em computador da empresa, a política pode ser definida pela TI: nesse caso, fale com ela.

## O que foi testado

- **Linux e SQL:** os scripts `.sh` e `.sql` foram executados no Ubuntu 24.04, com PostgreSQL 16 e MySQL 8.0 (o verificador do MySQL Shell não foi executado). A versão atual de `backup-restaurar-postgresql.sh` também foi executada no Debian, com PostgreSQL 17, inclusive com erros provocados.
- **Windows:** os dois `.ps1` foram executados no Windows Server 2025, com Windows PowerShell 5.1, PostgreSQL 17.12 e MySQL 8.4.13. O de PostgreSQL também foi testado com erros provocados.
- **IP na prática:** os comandos que mudam o endereço foram executados em laboratório, no Windows 11, no Debian 13, no CentOS Stream 10 e no Ubuntu Server 26.04. O laboratório não tinha internet: os testes de ping em sites e na internet não foram executados.

## Sugestões

Achou um erro ou tem uma ideia de tema? Abra uma *issue* ou envie um *pull request*. Toda sugestão é lida e testada antes de entrar. Veja o [CONTRIBUTING.md](CONTRIBUTING.md).
