SELECT p.payment_id, p.sales_order_id, p.payment_method_id,
       p.status AS payment_status, p.amount, p.currency_code,
       p.attempted_at AT TIME ZONE 'America/Sao_Paulo' AS attempted_at_local,
       p.authorized_at AT TIME ZONE 'America/Sao_Paulo' AS authorized_at_local,
       p.settled_at AT TIME ZONE 'America/Sao_Paulo' AS settled_at_local,
       (p.attempted_at AT TIME ZONE 'America/Sao_Paulo')::date AS attempted_date,
       (p.settled_at AT TIME ZONE 'America/Sao_Paulo')::date AS settled_date,
       (o.placed_at AT TIME ZONE 'America/Sao_Paulo')::date AS order_date,
       o.customer_id, o.store_id, o.sales_channel_id, o.salesperson_employee_id,
       CASE WHEN p.settled_at >= p.attempted_at
            THEN extract(epoch FROM (p.settled_at - p.attempted_at))::double precision
       END AS settlement_seconds
FROM payments.payments p
JOIN sales.sales_orders o USING (sales_order_id)
