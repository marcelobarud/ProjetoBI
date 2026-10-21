SELECT h.order_status_history_id, h.sales_order_id,
       h.status AS event_status,
       h.occurred_at AT TIME ZONE 'America/Sao_Paulo' AS occurred_at_local,
       (h.occurred_at AT TIME ZONE 'America/Sao_Paulo')::date AS event_date,
       (o.placed_at AT TIME ZONE 'America/Sao_Paulo')::date AS order_date,
       o.customer_id, o.store_id, o.sales_channel_id, o.salesperson_employee_id
FROM sales.order_status_history h
JOIN sales.sales_orders o USING (sales_order_id)
