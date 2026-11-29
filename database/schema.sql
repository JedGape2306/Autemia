-- =============================================================================
-- AUTEMIA TECH SOLUTIONS · ESQUEMA RELACIONAL POSTGRESQL 16 (ACID)
-- Proyecto: Sistema Modular de Automatización de Ventas y Chatbots
-- Caso de Estudio: Cosméticos Valles / Divas Accesorios
-- Objetivo 3.2.3: Integración y centralización evitando dispersión de datos
-- =============================================================================

-- Extensiones requeridas para generación de UUIDs y funciones criptográficas
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- -----------------------------------------------------------------------------
-- 1. TABLA: INVENTARIO CENTRALIZADO DE PRODUCTOS
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS inventario (
    sku VARCHAR(30) PRIMARY KEY,
    marca VARCHAR(80) NOT NULL,
    producto VARCHAR(120) NOT NULL,
    tono VARCHAR(80) NOT NULL,
    precio NUMERIC(10, 2) NOT NULL CHECK (precio >= 0),
    stock_fisico INT NOT NULL DEFAULT 0 CHECK (stock_fisico >= 0),
    stock_apartado INT NOT NULL DEFAULT 0 CHECK (stock_apartado >= 0),
    ubicacion_mostrador VARCHAR(60) NOT NULL DEFAULT 'Mostrador',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_apartados_no_exceden_fisico CHECK (stock_apartado <= stock_fisico)
);

-- -----------------------------------------------------------------------------
-- 2. TABLA: APARTADOS Y RESERVAS DIGITALES (WHATSAPP CLOUD API)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS apartados (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    codigo_ap VARCHAR(20) UNIQUE NOT NULL,      -- Ej: #AP-496
    cliente_nombre VARCHAR(120) NOT NULL,
    cliente_telefono VARCHAR(25) NOT NULL,      -- Formato E.164: +524811023456
    sku VARCHAR(30) NOT NULL REFERENCES inventario(sku) ON UPDATE CASCADE,
    cantidad INT NOT NULL DEFAULT 1 CHECK (cantidad > 0),
    total_cobro NUMERIC(10, 2) NOT NULL CHECK (total_cobro >= 0),
    vigencia_horas INT NOT NULL DEFAULT 24,
    fecha_creacion TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    fecha_expiracion TIMESTAMP WITH TIME ZONE NOT NULL,
    estado VARCHAR(25) NOT NULL DEFAULT 'VIGENTE' 
        CHECK (estado IN ('VIGENTE', 'EXPIRADO', 'ENTREGADO', 'CANCELADO')),
    n8n_execution_id VARCHAR(80),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_apartados_estado ON apartados(estado);
CREATE INDEX idx_apartados_telefono ON apartados(cliente_telefono);
CREATE INDEX idx_apartados_sku ON apartados(sku);

-- -----------------------------------------------------------------------------
-- 3. VISTA: DISPONIBILIDAD NETA EN TIEMPO REAL (ESPEJO GOOGLE SHEETS =MAX(0, F-G))
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_disponibilidad_mostrador AS
SELECT 
    sku,
    marca,
    producto,
    tono,
    precio,
    stock_fisico,
    stock_apartado,
    GREATEST(0, stock_fisico - stock_apartado) AS stock_disponible_bot,
    ubicacion_mostrador,
    CASE 
        WHEN (stock_fisico - stock_apartado) <= 0 THEN 'AGOTADO'
        WHEN (stock_fisico - stock_apartado) <= 2 THEN 'STOCK_BAJO'
        ELSE 'OPTIMO'
    END AS semaforo_inventario,
    updated_at
FROM inventario;

-- -----------------------------------------------------------------------------
-- 4. FUNCIÓN TRANSACCIONAL ATÓMICA CON BLOQUEO ACID (SELECT FOR UPDATE)
-- Garantiza Cero Sobreventas (Zero Oversell) en interacción con el Chatbot
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION procesar_apartado_atomico(
    p_cliente_nombre VARCHAR,
    p_cliente_telefono VARCHAR,
    p_sku VARCHAR,
    p_cantidad INT DEFAULT 1,
    p_codigo_ap VARCHAR DEFAULT NULL,
    p_n8n_id VARCHAR DEFAULT NULL
)
RETURNS TABLE (
    resultado_codigo VARCHAR,
    nuevo_folio VARCHAR,
    piezas_restantes INT,
    mensaje VARCHAR
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_item RECORD;
    v_disponible INT;
    v_folio VARCHAR;
    v_nuevo_id UUID;
BEGIN
    -- BLOQUEO A NIVEL DE FILA (Row-Level Locking)
    -- Impide que otra sesión o hilo de WhatsApp reserve la misma unidad simultáneamente
    SELECT * INTO v_item
    FROM inventario
    WHERE sku = p_sku
    FOR UPDATE;

    IF NOT FOUND THEN
        RETURN QUERY SELECT 'ERROR_SKU_NO_EXISTE'::VARCHAR, NULL::VARCHAR, 0, 'El producto solicitado no existe en catálogo.'::VARCHAR;
        RETURN;
    END IF;

    -- Calcular disponibilidad neta actual
    v_disponible := v_item.stock_fisico - v_item.stock_apartado;

    IF v_disponible < p_cantidad THEN
        -- Abortar transacción por falta de stock (ROLLBACK)
        RETURN QUERY SELECT 
            'RECHAZADO_SIN_STOCK'::VARCHAR, 
            NULL::VARCHAR, 
            GREATEST(0, v_disponible), 
            FORMAT('Stock insuficiente. Se solicitaron %s pero solo hay %s disponibles.', p_cantidad, GREATEST(0, v_disponible))::VARCHAR;
        RETURN;
    END IF;

    -- Generar folio si no fue provisto
    IF p_codigo_ap IS NULL OR p_codigo_ap = '' THEN
        v_folio := '#AP-' || (495 + (SELECT COUNT(*) FROM apartados) + 1)::VARCHAR;
    ELSE
        v_folio := p_codigo_ap;
    END IF;

    -- 1. Incrementar apartados en inventario
    UPDATE inventario
    SET stock_apartado = stock_apartado + p_cantidad,
        updated_at = CURRENT_TIMESTAMP
    WHERE sku = p_sku;

    -- 2. Insertar registro de apartado con expiración exacta de 24 horas
    INSERT INTO apartados (
        codigo_ap, cliente_nombre, cliente_telefono, sku, cantidad,
        total_cobro, vigencia_horas, fecha_expiracion, estado, n8n_execution_id
    ) VALUES (
        v_folio, p_cliente_nombre, p_cliente_telefono, p_sku, p_cantidad,
        v_item.precio * p_cantidad, 24, CURRENT_TIMESTAMP + INTERVAL '24 hours', 'VIGENTE', p_n8n_id
    );

    -- 3. Retornar éxito
    RETURN QUERY SELECT 
        'APROBADO_200_OK'::VARCHAR, 
        v_folio, 
        (v_disponible - p_cantidad), 
        'Apartado creado exitosamente y reservado en mostrador.'::VARCHAR;
END;
$$;
