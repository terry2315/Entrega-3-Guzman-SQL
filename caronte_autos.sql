CREATE DATABASE IF NOT EXISTS caronte_autos;
USE caronte_autos;

-- ELIMINAR OBJETOS SI EXISTEN

DROP TRIGGER IF EXISTS trg_actualizar_inventario_vehiculo;
DROP TRIGGER IF EXISTS trg_actualizar_estado_vehiculo;

DROP PROCEDURE IF EXISTS sp_registrar_pago;
DROP PROCEDURE IF EXISTS sp_registrar_venta_completa;
DROP PROCEDURE IF EXISTS sp_registrar_venta;

DROP FUNCTION IF EXISTS fn_calcular_valor_cuota;
DROP FUNCTION IF EXISTS fn_calcular_total_venta;

DROP VIEW IF EXISTS vista_historial_mantenimientos;
DROP VIEW IF EXISTS vista_pagos_por_metodo;
DROP VIEW IF EXISTS vista_inventario_disponible;
DROP VIEW IF EXISTS vista_total_vendido_por_vendedor;
DROP VIEW IF EXISTS vista_detalle_ventas_vehiculos;
DROP VIEW IF EXISTS vista_ventas_completa;

DROP TABLE IF EXISTS financiamientos;
DROP TABLE IF EXISTS mantenimientos;
DROP TABLE IF EXISTS pagos;
DROP TABLE IF EXISTS seguros_vehiculos;
DROP TABLE IF EXISTS inventario_vehiculos;
DROP TABLE IF EXISTS compras_vehiculos;
DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS venta_detalle;
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS vehiculos;
DROP TABLE IF EXISTS vendedores;
DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS tipos_mantenimiento;
DROP TABLE IF EXISTS metodos_pago;
DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS puestos_empleado;
DROP TABLE IF EXISTS sucursales;

-- CREACION DE TABLAS MAESTRAS

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    dni VARCHAR(20) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    direccion VARCHAR(150),
    fecha_registro DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE sucursales (
    id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
    nombre_sucursal VARCHAR(100) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    estado ENUM('ACTIVA', 'INACTIVA') DEFAULT 'ACTIVA'
);

CREATE TABLE puestos_empleado (
    id_puesto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_puesto VARCHAR(100) NOT NULL UNIQUE,
    descripcion_puesto VARCHAR(200)
);

CREATE TABLE proveedores (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre_proveedor VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100),
    direccion VARCHAR(150),
    empresa VARCHAR(100),
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO'
);

CREATE TABLE metodos_pago (
    id_metodo_pago INT AUTO_INCREMENT PRIMARY KEY,
    nombre_metodo VARCHAR(50) NOT NULL UNIQUE,
    descripcion_metodo VARCHAR(150),
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO'
);

CREATE TABLE tipos_mantenimiento (
    id_tipo_mantenimiento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo VARCHAR(100) NOT NULL UNIQUE,
    descripcion_tipo VARCHAR(200),
    costo_base DECIMAL(10,2) DEFAULT 0.00
);

CREATE TABLE vehiculos (
    id_vehiculo INT AUTO_INCREMENT PRIMARY KEY,
    vin VARCHAR(50) NOT NULL UNIQUE,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    anio YEAR NOT NULL,
    color VARCHAR(50),
    precio_lista DECIMAL(10,2) NOT NULL,
    estado ENUM('DISPONIBLE', 'VENDIDO') DEFAULT 'DISPONIBLE',
    tipo_combustible VARCHAR(50),
    transmision VARCHAR(50),
    INDEX idx_marca_vehiculo (marca),
    INDEX idx_estado_vehiculo (estado)
);

-- CREACION DE TABLAS DEPENDIENTES

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    fecha_contratacion DATE,
    salario DECIMAL(10,2),
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    id_puesto INT NOT NULL,
    id_sucursal INT NOT NULL,
    CONSTRAINT fk_empleados_puesto
        FOREIGN KEY (id_puesto) REFERENCES puestos_empleado(id_puesto),
    CONSTRAINT fk_empleados_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
);

CREATE TABLE vendedores (
    id_vendedor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    fecha_contratacion DATE,
    estado ENUM('ACTIVO', 'INACTIVO') DEFAULT 'ACTIVO',
    id_sucursal INT,
    CONSTRAINT fk_vendedores_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal),
    INDEX idx_estado_vendedor (estado)
);

CREATE TABLE compras_vehiculos (
    id_compra INT AUTO_INCREMENT PRIMARY KEY,
    id_proveedor INT NOT NULL,
    id_vehiculo INT NOT NULL,
    fecha_compra DATE NOT NULL,
    precio_compra DECIMAL(10,2) NOT NULL,
    observaciones VARCHAR(200),
    CONSTRAINT fk_compras_proveedor
        FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor),
    CONSTRAINT fk_compras_vehiculo
        FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo)
);

CREATE TABLE inventario_vehiculos (
    id_inventario INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    id_sucursal INT NOT NULL,
    fecha_ingreso DATE NOT NULL,
    estado_inventario ENUM('DISPONIBLE', 'RESERVADO', 'VENDIDO') DEFAULT 'DISPONIBLE',
    ubicacion_lote VARCHAR(100),
    CONSTRAINT fk_inventario_vehiculo
        FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo),
    CONSTRAINT fk_inventario_sucursal
        FOREIGN KEY (id_sucursal) REFERENCES sucursales(id_sucursal)
);

CREATE TABLE seguros_vehiculos (
    id_seguro INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    aseguradora VARCHAR(100) NOT NULL,
    numero_poliza VARCHAR(50) NOT NULL UNIQUE,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    cobertura VARCHAR(150),
    monto_asegurado DECIMAL(10,2),
    CONSTRAINT fk_seguro_vehiculo
        FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo)
);

CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_vendedor INT NOT NULL,
    fecha_venta DATE NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    impuestos DECIMAL(10,2) NOT NULL,
    descuento DECIMAL(10,2) DEFAULT 0.00,
    total DECIMAL(10,2) NOT NULL,
    estado_venta ENUM('REGISTRADA', 'PAGADA', 'ANULADA') DEFAULT 'REGISTRADA',
    INDEX idx_fecha_venta (fecha_venta),
    CONSTRAINT fk_ventas_clientes
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    CONSTRAINT fk_ventas_vendedores
        FOREIGN KEY (id_vendedor) REFERENCES vendedores(id_vendedor)
);

-- CREACION DE TABLAS TRANSACCIONALES

CREATE TABLE venta_detalle (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_vehiculo INT NOT NULL,
    precio_venta DECIMAL(10,2) NOT NULL,
    cantidad INT DEFAULT 1,
    CONSTRAINT fk_detalle_venta
        FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    CONSTRAINT fk_detalle_vehiculo
        FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo)
);

CREATE TABLE pagos (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_metodo_pago INT NOT NULL,
    fecha_pago DATE NOT NULL,
    monto_pago DECIMAL(10,2) NOT NULL,
    referencia_pago VARCHAR(100),
    estado_pago ENUM('PENDIENTE', 'PAGADO', 'ANULADO') DEFAULT 'PAGADO',
    CONSTRAINT fk_pagos_venta
        FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    CONSTRAINT fk_pagos_metodo
        FOREIGN KEY (id_metodo_pago) REFERENCES metodos_pago(id_metodo_pago)
);

CREATE TABLE mantenimientos (
    id_mantenimiento INT AUTO_INCREMENT PRIMARY KEY,
    id_vehiculo INT NOT NULL,
    id_tipo_mantenimiento INT NOT NULL,
    fecha_mantenimiento DATE NOT NULL,
    descripcion VARCHAR(200),
    costo DECIMAL(10,2) NOT NULL,
    estado_mantenimiento ENUM('PENDIENTE', 'REALIZADO', 'CANCELADO') DEFAULT 'REALIZADO',
    CONSTRAINT fk_mantenimiento_vehiculo
        FOREIGN KEY (id_vehiculo) REFERENCES vehiculos(id_vehiculo),
    CONSTRAINT fk_mantenimiento_tipo
        FOREIGN KEY (id_tipo_mantenimiento) REFERENCES tipos_mantenimiento(id_tipo_mantenimiento)
);

CREATE TABLE financiamientos (
    id_financiamiento INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_cliente INT NOT NULL,
    monto_financiado DECIMAL(10,2) NOT NULL,
    tasa_interes DECIMAL(5,2) NOT NULL,
    cantidad_cuotas INT NOT NULL,
    valor_cuota DECIMAL(10,2) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado_financiamiento ENUM('ACTIVO', 'FINALIZADO', 'CANCELADO') DEFAULT 'ACTIVO',
    CONSTRAINT fk_financiamiento_venta
        FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    CONSTRAINT fk_financiamiento_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- INDICES ADICIONALES

CREATE INDEX idx_pagos_fecha ON pagos(fecha_pago);
CREATE INDEX idx_mantenimientos_fecha ON mantenimientos(fecha_mantenimiento);
CREATE INDEX idx_financiamientos_estado ON financiamientos(estado_financiamiento);
CREATE INDEX idx_inventario_estado ON inventario_vehiculos(estado_inventario);
CREATE INDEX idx_compras_fecha ON compras_vehiculos(fecha_compra);

-- VISTAS

CREATE VIEW vista_ventas_completa AS
SELECT 
    v.id_venta,
    v.fecha_venta,
    c.nombre AS nombre_cliente,
    c.apellido AS apellido_cliente,
    ve.nombre AS nombre_vendedor,
    ve.apellido AS apellido_vendedor,
    v.subtotal,
    v.impuestos,
    v.descuento,
    v.total,
    v.estado_venta
FROM ventas v
INNER JOIN clientes c ON v.id_cliente = c.id_cliente
INNER JOIN vendedores ve ON v.id_vendedor = ve.id_vendedor;

CREATE VIEW vista_detalle_ventas_vehiculos AS
SELECT
    v.id_venta,
    v.fecha_venta,
    vd.id_detalle,
    vh.id_vehiculo,
    vh.marca,
    vh.modelo,
    vh.anio,
    vd.precio_venta,
    vd.cantidad
FROM ventas v
INNER JOIN venta_detalle vd ON v.id_venta = vd.id_venta
INNER JOIN vehiculos vh ON vd.id_vehiculo = vh.id_vehiculo;

CREATE VIEW vista_total_vendido_por_vendedor AS
SELECT
    ve.id_vendedor,
    ve.nombre,
    ve.apellido,
    SUM(vd.precio_venta * vd.cantidad) AS total_vendido
FROM vendedores ve
INNER JOIN ventas v ON ve.id_vendedor = v.id_vendedor
INNER JOIN venta_detalle vd ON v.id_venta = vd.id_venta
GROUP BY ve.id_vendedor, ve.nombre, ve.apellido;

CREATE VIEW vista_inventario_disponible AS
SELECT
    i.id_inventario,
    vh.id_vehiculo,
    vh.vin,
    vh.marca,
    vh.modelo,
    vh.anio,
    s.nombre_sucursal,
    i.fecha_ingreso,
    i.estado_inventario,
    i.ubicacion_lote
FROM inventario_vehiculos i
INNER JOIN vehiculos vh ON i.id_vehiculo = vh.id_vehiculo
INNER JOIN sucursales s ON i.id_sucursal = s.id_sucursal
WHERE i.estado_inventario = 'DISPONIBLE';

CREATE VIEW vista_pagos_por_metodo AS
SELECT
    p.id_pago,
    p.fecha_pago,
    p.monto_pago,
    p.estado_pago,
    mp.nombre_metodo,
    v.id_venta
FROM pagos p
INNER JOIN metodos_pago mp ON p.id_metodo_pago = mp.id_metodo_pago
INNER JOIN ventas v ON p.id_venta = v.id_venta;

CREATE VIEW vista_historial_mantenimientos AS
SELECT
    m.id_mantenimiento,
    vh.id_vehiculo,
    vh.marca,
    vh.modelo,
    tm.nombre_tipo,
    m.fecha_mantenimiento,
    m.descripcion,
    m.costo,
    m.estado_mantenimiento
FROM mantenimientos m
INNER JOIN vehiculos vh ON m.id_vehiculo = vh.id_vehiculo
INNER JOIN tipos_mantenimiento tm ON m.id_tipo_mantenimiento = tm.id_tipo_mantenimiento;

-- FUNCIONES

DELIMITER $$

CREATE FUNCTION fn_calcular_total_venta(
    p_subtotal DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_total DECIMAL(10,2);
    SET v_total = p_subtotal + (p_subtotal * 0.18);
    RETURN v_total;
END $$

CREATE FUNCTION fn_calcular_valor_cuota(
    p_monto_financiado DECIMAL(10,2),
    p_cantidad_cuotas INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_valor_cuota DECIMAL(10,2);

    IF p_cantidad_cuotas <= 0 THEN
        RETURN 0.00;
    END IF;

    SET v_valor_cuota = p_monto_financiado / p_cantidad_cuotas;
    RETURN v_valor_cuota;
END $$

DELIMITER ;

-- STORED PROCEDURES

DELIMITER $$

CREATE PROCEDURE sp_registrar_venta_completa(
    IN p_id_cliente INT,
    IN p_id_vendedor INT,
    IN p_fecha_venta DATE,
    IN p_subtotal DECIMAL(10,2),
    IN p_id_vehiculo INT,
    IN p_precio_venta DECIMAL(10,2),
    IN p_cantidad INT,
    OUT p_id_venta_generada INT
)
BEGIN
    DECLARE v_impuestos DECIMAL(10,2);
    DECLARE v_total DECIMAL(10,2);

    SET v_impuestos = p_subtotal * 0.18;
    SET v_total = p_subtotal + v_impuestos;

    INSERT INTO ventas (
        id_cliente,
        id_vendedor,
        fecha_venta,
        subtotal,
        impuestos,
        descuento,
        total,
        estado_venta
    )
    VALUES (
        p_id_cliente,
        p_id_vendedor,
        p_fecha_venta,
        p_subtotal,
        v_impuestos,
        0.00,
        v_total,
        'REGISTRADA'
    );

    SET p_id_venta_generada = LAST_INSERT_ID();

    INSERT INTO venta_detalle (
        id_venta,
        id_vehiculo,
        precio_venta,
        cantidad
    )
    VALUES (
        p_id_venta_generada,
        p_id_vehiculo,
        p_precio_venta,
        p_cantidad
    );
END $$

CREATE PROCEDURE sp_registrar_pago(
    IN p_id_venta INT,
    IN p_id_metodo_pago INT,
    IN p_fecha_pago DATE,
    IN p_monto_pago DECIMAL(10,2),
    IN p_referencia_pago VARCHAR(100)
)
BEGIN
    INSERT INTO pagos (
        id_venta,
        id_metodo_pago,
        fecha_pago,
        monto_pago,
        referencia_pago,
        estado_pago
    )
    VALUES (
        p_id_venta,
        p_id_metodo_pago,
        p_fecha_pago,
        p_monto_pago,
        p_referencia_pago,
        'PAGADO'
    );
END $$

DELIMITER ;

-- TRIGGERS

DELIMITER $$

CREATE TRIGGER trg_actualizar_estado_vehiculo
AFTER INSERT ON venta_detalle
FOR EACH ROW
BEGIN
    UPDATE vehiculos
    SET estado = 'VENDIDO'
    WHERE id_vehiculo = NEW.id_vehiculo;
END $$

CREATE TRIGGER trg_actualizar_inventario_vehiculo
AFTER INSERT ON venta_detalle
FOR EACH ROW
BEGIN
    UPDATE inventario_vehiculos
    SET estado_inventario = 'VENDIDO'
    WHERE id_vehiculo = NEW.id_vehiculo;
END $$

DELIMITER ;
