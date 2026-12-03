SELECT id, cliente_id, importe, fecha
FROM pedidos
WHERE importe > (SELECT AVG(importe) FROM pedidos)
ORDER BY importe DESC
-- LIMIT 10;


-- SELECT cliente_id, SUM(importe)::INTEGER AS gasto
-- FROM pedidos
-- WHERE estado = 'completado'
-- GROUP BY cliente_id
-- HAVING SUM(importe) > (
--     SELECT AVG(total) FROM (
--         SELECT SUM(importe) AS total
--         FROM pedidos
--         WHERE estado = 'completado'
--         GROUP BY cliente_id
--     )
-- )
-- ORDER BY gasto DESC;