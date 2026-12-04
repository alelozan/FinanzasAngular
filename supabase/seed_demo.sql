-- ============================================================================
-- FinanzasPro — Datos de demostración (seed)
-- ============================================================================
-- SQL plano (sin bloques DO/plpgsql). Ejecutar completo en Supabase → SQL Editor.
--
--   Email:    demo@finanzaspro.app
--   Password: Demo1234!
--
-- Es idempotente: borra y recrea los datos demo cada vez que se ejecuta.
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 1. Limpiar datos demo anteriores (borrar el usuario cascada el resto)
DELETE FROM auth.users WHERE email = 'demo@finanzaspro.app';

-- 2. Crear usuario demo (UUID fijo)
INSERT INTO auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at,
  confirmation_token, email_change, email_change_token_new, recovery_token
) VALUES (
  '00000000-0000-0000-0000-000000000000',
  'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee',
  'authenticated', 'authenticated',
  'demo@finanzaspro.app',
  crypt('Demo1234!', gen_salt('bf')),
  now(),
  '{"provider":"email","providers":["email"]}',
  '{"name":"Usuario Demo"}',
  now(), now(),
  '', '', '', ''
);

-- 3. Cuentas
INSERT INTO cuentas (nombre, tipo, color, saldo_inicial, user_id) VALUES
  ('Cuenta Principal', 'Debito', '#0ea5e9', 1500, 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('Tarjeta de Credito', 'Credito', '#8b5cf6', 0, 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee');

-- 4. Categorías (UUIDs fijos para poder referenciarlas)
INSERT INTO categorias (id, nombre, tipo, color, user_id) VALUES
  ('c0000000-0000-0000-0000-000000000001', 'Nomina',       'ingreso', '#10b981', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000002', 'Alimentacion', 'gasto',   '#f59e0b', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000003', 'Transporte',   'gasto',   '#0ea5e9', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000004', 'Ocio',         'gasto',   '#8b5cf6', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000005', 'Servicios',    'gasto',   '#64748b', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000006', 'Salud',        'gasto',   '#ef4444', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000007', 'Ropa',         'gasto',   '#ec4899', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000008', 'Hogar',        'gasto',   '#14b8a6', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000009', 'Alquiler',     'gasto',   '#f97316', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'),
  ('c0000000-0000-0000-0000-000000000010', 'Educacion',    'gasto',   '#3b82f6', 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee');

-- 5. Movimientos (fechas relativas a hoy)
WITH accts AS (
  SELECT
    (SELECT id FROM cuentas WHERE user_id = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee' AND nombre = 'Cuenta Principal') AS principal,
    (SELECT id FROM cuentas WHERE user_id = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee' AND nombre = 'Tarjeta de Credito') AS tarjeta
)
INSERT INTO movimientos (fecha, concepto, importe, descripcion, categoria_id, cuenta_id, user_id)
SELECT v.fecha, v.concepto, v.importe, v.descripcion, v.categoria_id,
       CASE WHEN v.cuenta = 'principal' THEN accts.principal ELSE accts.tarjeta END,
       'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee'
FROM (VALUES
  -- Ingresos
  (CURRENT_DATE - 60, 'Nomina Empresa S.L.',    1800.00::numeric, 'Nomina mensual', 'c0000000-0000-0000-0000-000000000001'::uuid, 'principal'),
  (CURRENT_DATE - 30, 'Nomina Empresa S.L.',    1800.00, 'Nomina mensual', 'c0000000-0000-0000-0000-000000000001', 'principal'),
  (CURRENT_DATE - 2,  'Transferencia recibida',  250.00, 'Reembolso',      'c0000000-0000-0000-0000-000000000001', 'principal'),

  -- Gastos mes actual
  (CURRENT_DATE - 1,  'Alquiler piso',          -750.00, NULL, 'c0000000-0000-0000-0000-000000000009', 'principal'),
  (CURRENT_DATE - 3,  'Supermercado Mercadona',  -84.50, NULL, 'c0000000-0000-0000-0000-000000000002', 'principal'),
  (CURRENT_DATE - 5,  'Gasolinera Repsol',       -60.00, NULL, 'c0000000-0000-0000-0000-000000000003', 'principal'),
  (CURRENT_DATE - 6,  'Netflix suscripcion',     -12.99, NULL, 'c0000000-0000-0000-0000-000000000004', 'principal'),
  (CURRENT_DATE - 7,  'Factura luz Endesa',      -65.00, NULL, 'c0000000-0000-0000-0000-000000000005', 'principal'),
  (CURRENT_DATE - 8,  'Zara ropa',               -45.00, NULL, 'c0000000-0000-0000-0000-000000000007', 'principal'),
  (CURRENT_DATE - 9,  'Restaurante La Tasca',    -35.00, NULL, 'c0000000-0000-0000-0000-000000000002', 'principal'),
  (CURRENT_DATE - 10, 'Metro transporte',        -15.00, NULL, 'c0000000-0000-0000-0000-000000000003', 'principal'),
  (CURRENT_DATE - 12, 'Farmacia Central',        -12.50, NULL, 'c0000000-0000-0000-0000-000000000006', 'principal'),
  (CURRENT_DATE - 14, 'IKEA hogar',             -120.00, NULL, 'c0000000-0000-0000-0000-000000000008', 'principal'),
  (CURRENT_DATE - 15, 'Spotify Premium',          -9.99, NULL, 'c0000000-0000-0000-0000-000000000004', 'principal'),
  (CURRENT_DATE - 16, 'Telefono Movistar',       -25.00, NULL, 'c0000000-0000-0000-0000-000000000005', 'principal'),
  (CURRENT_DATE - 20, 'Curso ingles online',     -89.00, NULL, 'c0000000-0000-0000-0000-000000000010', 'principal'),

  -- Mes anterior
  (CURRENT_DATE - 33, 'Supermercado Carrefour',  -92.30, NULL, 'c0000000-0000-0000-0000-000000000002', 'principal'),
  (CURRENT_DATE - 35, 'Gasolinera BP',           -55.00, NULL, 'c0000000-0000-0000-0000-000000000003', 'principal'),
  (CURRENT_DATE - 38, 'Factura agua',            -32.00, NULL, 'c0000000-0000-0000-0000-000000000005', 'principal'),
  (CURRENT_DATE - 40, 'Cine y palomitas',        -18.00, NULL, 'c0000000-0000-0000-0000-000000000004', 'principal'),
  (CURRENT_DATE - 42, 'Decathlon deporte',       -70.00, NULL, 'c0000000-0000-0000-0000-000000000007', 'principal'),
  (CURRENT_DATE - 45, 'Leroy Merlin hogar',      -48.00, NULL, 'c0000000-0000-0000-0000-000000000008', 'principal'),
  (CURRENT_DATE - 48, 'Clinica dental',          -60.00, NULL, 'c0000000-0000-0000-0000-000000000006', 'principal'),

  -- Hace dos meses
  (CURRENT_DATE - 62, 'Supermercado Lidl',       -76.00, NULL, 'c0000000-0000-0000-0000-000000000002', 'principal'),
  (CURRENT_DATE - 65, 'Renfe tren',              -45.00, NULL, 'c0000000-0000-0000-0000-000000000003', 'principal'),
  (CURRENT_DATE - 68, 'Internet fibra',          -39.90, NULL, 'c0000000-0000-0000-0000-000000000005', 'principal'),

  -- Tarjeta de credito
  (CURRENT_DATE - 4,  'Amazon compra',           -56.99, NULL, 'c0000000-0000-0000-0000-000000000004', 'tarjeta'),
  (CURRENT_DATE - 11, 'Restaurante sushi',       -48.00, NULL, 'c0000000-0000-0000-0000-000000000002', 'tarjeta'),
  (CURRENT_DATE - 18, 'Zara online',            -110.00, NULL, 'c0000000-0000-0000-0000-000000000007', 'tarjeta')
) AS v(fecha, concepto, importe, descripcion, categoria_id, cuenta)
CROSS JOIN accts;

-- 6. Conciliación de ejemplo (un ingreso anula un gasto)
INSERT INTO conciliaciones (gasto_id, ingreso_id, user_id)
SELECT
  (SELECT id FROM movimientos WHERE user_id = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee' AND concepto = 'Restaurante La Tasca' LIMIT 1),
  (SELECT id FROM movimientos WHERE user_id = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee' AND concepto = 'Transferencia recibida' LIMIT 1),
  'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee';

-- 7. Meta de ahorro
INSERT INTO metas_ahorro (cuenta_id, user_id, nombre, porcentaje, fecha_inicio)
SELECT id, 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee', 'Fondo de emergencia', 20, CURRENT_DATE
FROM cuentas WHERE user_id = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee' AND nombre = 'Cuenta Principal';

-- 8. Apartado de presupuesto
INSERT INTO apartados (cuenta_id, user_id, nombre, color, importe, orden)
SELECT id, 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee', 'Gastos del hogar', '#14b8a6', 500, 0
FROM cuentas WHERE user_id = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee' AND nombre = 'Cuenta Principal';

-- 9. Regla de categorización inteligente
INSERT INTO categorizaciones_inteligentes (cuenta_id, user_id, nombre, categoria_id)
SELECT id, 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee', 'glovo', 'c0000000-0000-0000-0000-000000000002'
FROM cuentas WHERE user_id = 'aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee' AND nombre = 'Cuenta Principal';
