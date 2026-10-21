WITH milestones AS (
    SELECT sales_order_id,
           min(occurred_at) FILTER (WHERE status = 'placed') AS placed_at,
           min(occurred_at) FILTER (WHERE status = 'confirmed') AS confirmed_at,
           min(occurred_at) FILTER (WHERE status = 'completed') AS completed_at,
           min(occurred_at) FILTER (WHERE status = 'cancelled') AS cancelled_at
    FROM sales.order_status_history
    GROUP BY sales_order_id
)
SELECT o.sales_order_id, o.customer_id, o.store_id, o.sales_channel_id,
       o.salesperson_employee_id, o.order_status,
       (o.placed_at AT TIME ZONE 'America/Sao_Paulo')::date AS order_date,
       m.placed_at AT TIME ZONE 'America/Sao_Paulo' AS placed_at_local,
       m.confirmed_at AT TIME ZONE 'America/Sao_Paulo' AS confirmed_at_local,
       m.completed_at AT TIME ZONE 'America/Sao_Paulo' AS completed_at_local,
       m.cancelled_at AT TIME ZONE 'America/Sao_Paulo' AS cancelled_at_local,
       CASE WHEN m.confirmed_at >= m.placed_at
            THEN extract(epoch FROM (m.confirmed_at - m.placed_at))::double precision
       END AS confirmation_seconds,
       CASE WHEN m.completed_at >= m.placed_at
            THEN extract(epoch FROM (m.completed_at - m.placed_at))::double precision
       END AS completion_seconds,
       (m.confirmed_at IS NOT NULL AND m.placed_at IS NOT NULL
        AND m.confirmed_at < m.placed_at)
       OR (m.completed_at IS NOT NULL AND m.placed_at IS NOT NULL
           AND m.completed_at < m.placed_at) AS has_invalid_sequence
FROM sales.sales_orders o
LEFT JOIN milestones m USING (sales_order_id)
