-- Cria um usuário de aplicação que só lê e insere em uma tabela. Vale para Windows e Linux.
-- Windows: psql -U postgres -d loja -v ON_ERROR_STOP=1 -f privilegio-minimo.sql
-- Linux:   sudo -u postgres psql -d loja -v ON_ERROR_STOP=1 -f - < privilegio-minimo.sql
-- Antes de rodar, troque app_vendas, loja, pedidos e pedidos_id_seq pelos nomes do seu ambiente.
-- Tudo roda em uma transação: se um comando falhar, nada é gravado.
\encoding UTF8
BEGIN;

CREATE ROLE app_vendas LOGIN;                              -- sem senha: defina depois com \password app_vendas
GRANT CONNECT ON DATABASE loja TO app_vendas;              -- pode conectar
GRANT USAGE ON SCHEMA public TO app_vendas;                -- enxerga o esquema, não os dados
GRANT SELECT, INSERT ON pedidos TO app_vendas;             -- lê e insere só nesta tabela
GRANT USAGE ON SEQUENCE pedidos_id_seq TO app_vendas;      -- gera o id nos INSERT

-- Confira: deve listar só INSERT e SELECT
SELECT table_name, privilege_type
  FROM information_schema.role_table_grants
 WHERE grantee = 'app_vendas';

COMMIT;
