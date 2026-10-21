SELECT payment_method_id, method_code, name AS method_name,
       method_type, is_installment_capable, is_active
FROM payments.payment_methods
