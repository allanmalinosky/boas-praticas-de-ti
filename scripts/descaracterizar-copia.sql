-- Troca nome, e-mail e CPF por dados fictícios em uma CÓPIA do banco. Vale para Windows e Linux.
-- Trava: só roda se o nome do banco terminar em _teste.
-- Windows: psql -U postgres -d loja_teste -v ON_ERROR_STOP=1 -f descaracterizar-copia.sql
-- Linux:   sudo -u postgres psql -d loja_teste -v ON_ERROR_STOP=1 -f - < descaracterizar-copia.sql
-- Antes de rodar, ajuste a tabela e as colunas ao seu banco e repita para as outras tabelas com dado pessoal.
\encoding UTF8
BEGIN;

DO $$
BEGIN
  IF current_database() NOT LIKE '%\_teste' THEN
    RAISE EXCEPTION 'Banco % não termina em _teste: nada foi alterado', current_database();
  END IF;
END $$;

UPDATE clientes
   SET nome  = 'Cliente ' || id,
       email = 'cliente' || id || '@exemplo.invalid',      -- .invalid é reservado: nenhum e-mail sai
       cpf   = lpad(id::text, 11, '0');

-- Confira: o resultado esperado é 0
SELECT count(*) AS emails_reais
  FROM clientes
 WHERE email IS NULL OR email NOT LIKE '%@exemplo.invalid';

COMMIT;

VACUUM FULL clientes;                                      -- remove as versões antigas das linhas
