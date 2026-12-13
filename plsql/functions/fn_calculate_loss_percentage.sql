-- RAPHLMS | Group D | Student 29169
-- Generic reusable calculation. This function does not assume any CSV column names.
-- Call it only after the source numerator and denominator have been defined.
CREATE OR REPLACE FUNCTION fn_calculate_loss_percentage (
    p_quantity_lost IN NUMBER,
    p_quantity_basis IN NUMBER
) RETURN NUMBER
IS
BEGIN
    IF p_quantity_lost IS NULL OR p_quantity_basis IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Loss quantity and quantity basis are required.');
    END IF;

    IF p_quantity_lost < 0 OR p_quantity_basis <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Loss must be non-negative and basis must be greater than zero.');
    END IF;

    IF p_quantity_lost > p_quantity_basis THEN
        RAISE_APPLICATION_ERROR(-20003, 'Loss quantity cannot exceed the defined quantity basis.');
    END IF;

    RETURN ROUND((p_quantity_lost / p_quantity_basis) * 100, 2);
END;
/

-- Basic function test (expected result: 10)
SELECT fn_calculate_loss_percentage(10, 100) AS loss_percentage
FROM dual;
