USE caronte_autos;


-- INSERCION DE DATOS MAESTROS

INSERT INTO clientes (nombre, apellido, dni, telefono, email, direccion, fecha_registro) VALUES
('Carlos', 'Ramirez', '12345678', '555-1001', 'carlos.ramirez@email.com', 'Av. Central 101', '2026-04-01'),
('Laura', 'Martinez', '23456789', '555-1002', 'laura.martinez@email.com', 'Calle Norte 202', '2026-04-02'),
('Andres', 'Gomez', '34567890', '555-1003', 'andres.gomez@email.com', 'Residencial Sol 303', '2026-04-03'),
('Maria', 'Lopez', '45678901', '555-1004', 'maria.lopez@email.com', 'Av. Sur 404', '2026-04-04'),
('Daniela', 'Suarez', '56789012', '555-1005', 'daniela.suarez@email.com', 'Boulevard Este 505', '2026-04-05');

INSERT INTO sucursales (nombre_sucursal, direccion, ciudad, telefono, email, estado) VALUES
('Sucursal Centro', 'Av. Principal 100', 'Miami', '555-3001', 'centro@caronte.com', 'ACTIVA'),
('Sucursal Norte', 'Calle 45 Norte 220', 'Fort Lauderdale', '555-3002', 'norte@caronte.com', 'ACTIVA'),
('Sucursal Sur', 'Av. Costera 890', 'Hollywood', '555-3003', 'sur@caronte.com', 'ACTIVA');

INSERT INTO puestos_empleado (nombre_puesto, descripcion_puesto) VALUES
('Gerente', 'Responsable de la gestión general de la sucursal'),
('Administrador', 'Encargado de procesos administrativos y documentación'),
('Tecnico', 'Responsable de mantenimiento y revisiones de vehículos'),
('Asesor Comercial', 'Encargado de atención y ventas a clientes');

INSERT INTO proveedores (nombre_proveedor, telefono, email, direccion, empresa, estado) VALUES
('Jorge Molina', '555-4001', 'jorge.molina@proveedor.com', 'Zona Industrial 10', 'Autos del Este', 'ACTIVO'),
('Sandra Pineda', '555-4002', 'sandra.pineda@proveedor.com', 'Parque Comercial 20', 'Motores Premium', 'ACTIVO'),
('Luis Herrera', '555-4003', 'luis.herrera@proveedor.com', 'Ruta Nacional 5', 'VehiGlobal', 'ACTIVO');

INSERT INTO metodos_pago (nombre_metodo, descripcion_metodo, estado) VALUES
('Efectivo', 'Pago realizado en efectivo', 'ACTIVO'),
('Transferencia', 'Pago realizado por transferencia bancaria', 'ACTIVO'),
('Tarjeta', 'Pago realizado con tarjeta de credito o debito', 'ACTIVO'),
('Financiamiento', 'Pago sujeto a plan de financiamiento', 'ACTIVO');

INSERT INTO tipos_mantenimiento (nombre_tipo, descripcion_tipo, costo_base) VALUES
('Cambio de aceite', 'Servicio de cambio de aceite y revision basica', 120.00),
('Revision general', 'Inspeccion completa del vehiculo', 250.00),
('Alineacion y balanceo', 'Ajuste de alineacion y balanceo de ruedas', 180.00),
('Reparacion mecanica', 'Reparacion general de componentes mecanicos', 600.00);

INSERT INTO vehiculos (vin, marca, modelo, anio, color, precio_lista, estado, tipo_combustible, transmision) VALUES
('VIN0001', 'Toyota', 'Corolla', 2022, 'Blanco', 22000.00, 'DISPONIBLE', 'Gasolina', 'Automatica'),
('VIN0002', 'Honda', 'Civic', 2023, 'Negro', 25000.00, 'DISPONIBLE', 'Gasolina', 'Automatica'),
('VIN0003', 'Ford', 'Escape', 2021, 'Gris', 28000.00, 'DISPONIBLE', 'Gasolina', 'Automatica'),
('VIN0004', 'Nissan', 'Sentra', 2022, 'Azul', 21000.00, 'DISPONIBLE', 'Gasolina', 'Manual'),
('VIN0005', 'Chevrolet', 'Onix', 2023, 'Rojo', 20000.00, 'DISPONIBLE', 'Gasolina', 'Manual'),
('VIN0006', 'Hyundai', 'Elantra', 2024, 'Plata', 26500.00, 'DISPONIBLE', 'Gasolina', 'Automatica'),
('VIN0007', 'Kia', 'Sportage', 2023, 'Blanco', 31000.00, 'DISPONIBLE', 'Gasolina', 'Automatica');

-- INSERCION DE DATOS DEPENDIENTES

INSERT INTO empleados (nombre, apellido, telefono, email, fecha_contratacion, salario, estado, id_puesto, id_sucursal) VALUES
('Roberto', 'Diaz', '555-5001', 'roberto.diaz@caronte.com', '2024-01-10', 4200.00, 'ACTIVO', 1, 1),
('Elena', 'Morales', '555-5002', 'elena.morales@caronte.com', '2024-02-15', 2800.00, 'ACTIVO', 2, 1),
('Victor', 'Salas', '555-5003', 'victor.salas@caronte.com', '2024-03-20', 2600.00, 'ACTIVO', 3, 2),
('Paola', 'Mendez', '555-5004', 'paola.mendez@caronte.com', '2024-04-12', 3000.00, 'ACTIVO', 4, 3);

INSERT INTO vendedores (nombre, apellido, telefono, email, fecha_contratacion, estado, id_sucursal) VALUES
('Miguel', 'Lopez', '555-2001', 'miguel.lopez@caronte.com', '2023-01-15', 'ACTIVO', 1),
('Sofia', 'Perez', '555-2002', 'sofia.perez@caronte.com', '2023-03-10', 'ACTIVO', 2),
('Daniel', 'Castro', '555-2003', 'daniel.castro@caronte.com', '2022-11-05', 'INACTIVO', 3),
('Camila', 'Rojas', '555-2004', 'camila.rojas@caronte.com', '2024-01-08', 'ACTIVO', 1);

INSERT INTO compras_vehiculos (id_proveedor, id_vehiculo, fecha_compra, precio_compra, observaciones) VALUES
(1, 1, '2026-03-10', 19000.00, 'Compra para stock de sucursal centro'),
(1, 2, '2026-03-12', 22000.00, 'Compra para stock de sucursal norte'),
(2, 3, '2026-03-15', 25000.00, 'Unidad SUV adquirida para stock'),
(2, 4, '2026-03-18', 18000.00, 'Sedan compacto para sucursal sur'),
(3, 5, '2026-03-20', 17000.00, 'Vehiculo economico para ventas'),
(3, 6, '2026-03-22', 23500.00, 'Vehiculo nuevo para sucursal centro'),
(2, 7, '2026-03-24', 28000.00, 'SUV para clientes premium');

INSERT INTO inventario_vehiculos (id_vehiculo, id_sucursal, fecha_ingreso, estado_inventario, ubicacion_lote) VALUES
(1, 1, '2026-03-11', 'DISPONIBLE', 'Lote A1'),
(2, 2, '2026-03-13', 'DISPONIBLE', 'Lote B1'),
(3, 2, '2026-03-16', 'DISPONIBLE', 'Lote B2'),
(4, 3, '2026-03-19', 'DISPONIBLE', 'Lote C1'),
(5, 1, '2026-03-21', 'DISPONIBLE', 'Lote A2'),
(6, 1, '2026-03-23', 'DISPONIBLE', 'Lote A3'),
(7, 3, '2026-03-25', 'DISPONIBLE', 'Lote C2');

INSERT INTO seguros_vehiculos (id_vehiculo, aseguradora, numero_poliza, fecha_inicio, fecha_fin, cobertura, monto_asegurado) VALUES
(1, 'Seguros Atlas', 'POL-1001', '2026-03-11', '2027-03-11', 'Cobertura total', 22000.00),
(2, 'Seguros Atlas', 'POL-1002', '2026-03-13', '2027-03-13', 'Cobertura total', 25000.00),
(3, 'Proteccion Vial', 'POL-1003', '2026-03-16', '2027-03-16', 'Cobertura premium', 28000.00),
(4, 'Proteccion Vial', 'POL-1004', '2026-03-19', '2027-03-19', 'Cobertura basica', 21000.00),
(5, 'AutoSafe', 'POL-1005', '2026-03-21', '2027-03-21', 'Cobertura basica', 20000.00);

-- INSERCION DE DATOS TRANSACCIONALES

INSERT INTO ventas (id_cliente, id_vendedor, fecha_venta, subtotal, impuestos, descuento, total, estado_venta) VALUES
(1, 1, '2026-04-01', 22000.00, 3960.00, 0.00, 25960.00, 'PAGADA'),
(2, 2, '2026-04-03', 25000.00, 4500.00, 500.00, 29000.00, 'PAGADA'),
(3, 1, '2026-04-05', 20000.00, 3600.00, 0.00, 23600.00, 'REGISTRADA');

INSERT INTO venta_detalle (id_venta, id_vehiculo, precio_venta, cantidad) VALUES
(1, 1, 22000.00, 1),
(2, 2, 25000.00, 1),
(3, 5, 20000.00, 1);

INSERT INTO pagos (id_venta, id_metodo_pago, fecha_pago, monto_pago, referencia_pago, estado_pago) VALUES
(1, 1, '2026-04-01', 25960.00, 'EF-001', 'PAGADO'),
(2, 2, '2026-04-03', 15000.00, 'TR-002', 'PAGADO'),
(2, 3, '2026-04-04', 14000.00, 'TC-003', 'PAGADO'),
(3, 4, '2026-04-05', 5000.00, 'FIN-004', 'PENDIENTE');

INSERT INTO mantenimientos (id_vehiculo, id_tipo_mantenimiento, fecha_mantenimiento, descripcion, costo, estado_mantenimiento) VALUES
(3, 2, '2026-03-28', 'Revision completa previa a venta', 250.00, 'REALIZADO'),
(4, 1, '2026-03-29', 'Cambio de aceite preventivo', 120.00, 'REALIZADO'),
(6, 3, '2026-03-30', 'Alineacion y balanceo antes de exhibicion', 180.00, 'REALIZADO'),
(7, 4, '2026-04-02', 'Ajuste mecanico menor', 600.00, 'REALIZADO');

INSERT INTO financiamientos (id_venta, id_cliente, monto_financiado, tasa_interes, cantidad_cuotas, valor_cuota, fecha_inicio, fecha_fin, estado_financiamiento) VALUES
(3, 3, 18600.00, 12.50, 12, 1550.00, '2026-04-06', '2027-04-06', 'ACTIVO');

-- PRUEBAS DE FUNCIONES

SELECT fn_calcular_total_venta(20000.00) AS total_calculado;
SELECT fn_calcular_valor_cuota(18600.00, 12) AS valor_cuota_calculado;

-- PRUEBAS DE STORED PROCEDURES

CALL sp_registrar_venta_completa(4, 2, '2026-04-15', 21000.00, 4, 21000.00, 1, @ultima_venta);

SELECT @ultima_venta AS id_ultima_venta_registrada;

CALL sp_registrar_pago(@ultima_venta, 2, '2026-04-15', 24780.00, 'TR-005');

-- CONSULTAS DE VERIFICACION DE TABLAS

SELECT * FROM clientes;
SELECT * FROM sucursales;
SELECT * FROM puestos_empleado;
SELECT * FROM proveedores;
SELECT * FROM metodos_pago;
SELECT * FROM tipos_mantenimiento;
SELECT * FROM vehiculos;
SELECT * FROM empleados;
SELECT * FROM vendedores;
SELECT * FROM compras_vehiculos;
SELECT * FROM inventario_vehiculos;
SELECT * FROM seguros_vehiculos;
SELECT * FROM ventas ORDER BY id_venta;
SELECT * FROM venta_detalle ORDER BY id_detalle;
SELECT * FROM pagos ORDER BY id_pago;
SELECT * FROM mantenimientos ORDER BY id_mantenimiento;
SELECT * FROM financiamientos ORDER BY id_financiamiento;

-- CONSULTAS DE VERIFICACION DE LA ULTIMA VENTA REGISTRADA

SELECT @ultima_venta AS id_ultima_venta_registrada;

SELECT *
FROM ventas
WHERE id_venta = @ultima_venta;

SELECT *
FROM venta_detalle
WHERE id_venta = @ultima_venta;

SELECT *
FROM pagos
WHERE id_venta = @ultima_venta;

-- CONSULTAS DE VERIFICACION DE TRIGGERS

SELECT id_vehiculo, vin, marca, modelo, estado
FROM vehiculos
WHERE id_vehiculo = 4;

SELECT id_inventario, id_vehiculo, id_sucursal, estado_inventario, ubicacion_lote
FROM inventario_vehiculos
WHERE id_vehiculo = 4;

-- CONSULTAS DE VERIFICACION DE VISTAS

SELECT * FROM vista_ventas_completa;
SELECT * FROM vista_detalle_ventas_vehiculos;
SELECT * FROM vista_total_vendido_por_vendedor;
SELECT * FROM vista_inventario_disponible;
SELECT * FROM vista_pagos_por_metodo;
SELECT * FROM vista_historial_mantenimientos;



