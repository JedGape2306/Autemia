-- =============================================================================
-- AUTEMIA TECH SOLUTIONS · DATOS INICIALES (SEED DATA)
-- Datasheet Oficial de Cosméticos Valles / Divas Accesorios
-- =============================================================================

INSERT INTO inventario (sku, marca, producto, tono, precio, stock_fisico, stock_apartado, ubicacion_mostrador) VALUES
('MAY-F120', 'Maybelline New York', 'Base Fit Me Matte', '120 Classic Ivory', 219.00, 4, 1, 'Vitrina 1'),
('MAY-F220', 'Maybelline New York', 'Base Fit Me Matte', '220 Natural Beige', 219.00, 1, 0, 'Vitrina 1'),
('MAY-F310', 'Maybelline New York', 'Base Fit Me Matte', '310 Sun Beige',     219.00, 0, 0, 'Vitrina 1'),
('BIS-L04',  'Bissú Cosméticos',     'Labial Matte Tinta', '04 Rojo Pasión',    85.00, 8, 2, 'Anaquel 2B'),
('BIS-L09',  'Bissú Cosméticos',     'Labial Matte Tinta', '09 Nude Canela',    85.00, 2, 1, 'Anaquel 2B'),
('YUY-PC1',  'Bailando Juntos Yuya', 'Polvo Compacto Duo', '01 Tono Medio',    195.00, 5, 0, 'Anaquel 3A')
ON CONFLICT (sku) DO UPDATE SET
    stock_fisico = EXCLUDED.stock_fisico,
    stock_apartado = EXCLUDED.stock_apartado;

INSERT INTO apartados (codigo_ap, cliente_nombre, cliente_telefono, sku, cantidad, total_cobro, fecha_creacion, fecha_expiracion, estado) VALUES
('#AP-485', 'Sofía Castillo 💅', '+52 481 389 7712', 'BIS-L04',  2, 170.00, CURRENT_TIMESTAMP - INTERVAL '21 hours', CURRENT_TIMESTAMP + INTERVAL '3 hours',  'VIGENTE'),
('#AP-489', 'Mariana López ✨',  '+52 481 102 3456', 'MAY-F120', 1, 219.00, CURRENT_TIMESTAMP - INTERVAL '2 hours',  CURRENT_TIMESTAMP + INTERVAL '22 hours', 'VIGENTE'),
('#AP-492', 'Valeria Ramos 🌸',  '+52 481 204 9981', 'YUY-PC1',  1, 195.00, CURRENT_TIMESTAMP - INTERVAL '1 hours',  CURRENT_TIMESTAMP + INTERVAL '23 hours', 'VIGENTE')
ON CONFLICT (codigo_ap) DO NOTHING;
