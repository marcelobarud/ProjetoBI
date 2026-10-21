-- Escopo aprovado: cinco novas fontes para enriquecimento do Power BI.
-- Não cria views/tabelas nem concede escrita; altera somente os privilégios de leitura.
BEGIN;
DO $$
BEGIN
    IF current_database() <> 'projeto_bi' THEN
        RAISE EXCEPTION 'Database incorreta';
    END IF;
    IF current_setting('server_version_num')::integer NOT BETWEEN 180000 AND 189999 THEN
        RAISE EXCEPTION 'PostgreSQL 18 requerido';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'projetobi_pbi_ro') THEN
        RAISE EXCEPTION 'Role esperada ausente: parar sem criar role';
    END IF;
    IF EXISTS (
        SELECT 1 FROM (VALUES
            ('core', 'employees'), ('sales', 'order_status_history'),
            ('payments', 'payments'), ('payments', 'payment_methods'),
            ('catalog', 'brands')
        ) AS expected(schema_name, table_name)
        LEFT JOIN information_schema.tables t
          ON t.table_schema = expected.schema_name AND t.table_name = expected.table_name
         AND t.table_type = 'BASE TABLE'
        WHERE t.table_name IS NULL
    ) THEN
        RAISE EXCEPTION 'Tabela fonte esperada ausente';
    END IF;
END;
$$;
GRANT USAGE ON SCHEMA core, sales, payments, catalog TO projetobi_pbi_ro;
GRANT SELECT (employee_id, employee_code, first_name, last_name, status, hired_on, terminated_on)
    ON core.employees TO projetobi_pbi_ro;
GRANT SELECT (order_status_history_id, sales_order_id, status, occurred_at)
    ON sales.order_status_history TO projetobi_pbi_ro;
GRANT SELECT (payment_id, sales_order_id, payment_method_id, status, amount, currency_code,
              attempted_at, authorized_at, settled_at)
    ON payments.payments TO projetobi_pbi_ro;
GRANT SELECT (payment_method_id, method_code, name, method_type, is_installment_capable, is_active)
    ON payments.payment_methods TO projetobi_pbi_ro;
GRANT SELECT (brand_id, brand_code, name) ON catalog.brands TO projetobi_pbi_ro;
COMMIT;
