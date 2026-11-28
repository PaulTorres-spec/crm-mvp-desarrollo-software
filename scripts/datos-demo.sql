-- =====================================================================
-- Datos de demostración del CRM Amazonas (v1.0.0)
-- ---------------------------------------------------------------------
-- Uso (después de arrancar el backend al menos una vez, para que Flyway
-- cree las tablas):
--   psql -U crm -d crm_db -f scripts/datos-demo.sql
--
-- Agrega 18 clientes y ventas de mayo a noviembre de 2026 para las
-- demostraciones y las pruebas de aceptación. NO es una migración de
-- Flyway: no se aplica sola y no debe cargarse en producción.
-- Todos los clientes de demostración llevan "(Demo)" en la dirección.
-- Si ya se cargó antes, el script no hace nada.
-- =====================================================================

DO $$
DECLARE
    v_cliente   RECORD;
    v_venta_id  BIGINT;
    v_fecha     DATE;
    v_items     INT;
    v_prod      RECORD;
    v_cant      NUMERIC(10,2);
    v_subtotal  NUMERIC(12,2);
    v_igv       NUMERIC(12,2);
    v_usuario   BIGINT;
    v_mes       INT;
    v_cant_mes  INT;
    i           INT;
    j           INT;
BEGIN
    IF EXISTS (SELECT 1 FROM cliente WHERE direccion LIKE '%(Demo)%') THEN
        RAISE NOTICE 'Los datos de demostración ya estaban cargados: no se hizo nada.';
        RETURN;
    END IF;

    PERFORM setseed(0.42);  -- mismos datos en cada instalación

    -- 1. Clientes ------------------------------------------------------
    INSERT INTO cliente (tipo_documento, numero_documento, razon_social, tipo_cliente, persona_contacto,
                         telefono, correo, direccion, registrado_por_id, fecha_registro)
    VALUES
    ('RUC','20698760011','Confecciones Gamarra Sur S.A.C.','CONFECCIONISTA','Luis Ccori Paredes','987654321','compras@gamarrasur.pe','Jr. Gamarra 1024, La Victoria, Lima (Demo)',1,'2026-04-20 09:15'),
    ('RUC','20698760029','Distribuidora Textil Norteña E.I.R.L.','DISTRIBUIDOR','Rosa Huamán Torres','944512870','ventas@textilnortena.pe','Av. España 1450, Trujillo (Demo)',1,'2026-04-22 10:40'),
    ('RUC','20698760037','Colegio Nacional Hipólito Unanue','INSTITUCIONAL','Carmen Rojas Vela','014258796','logistica@hunanue.edu.pe','Av. Arequipa 3520, San Isidro, Lima (Demo)',3,'2026-04-28 11:05'),
    ('RUC','20698760045','Tejidos y Punto Arequipa S.A.C.','CONFECCIONISTA','Javier Mamani Cruz','958741236','pedidos@tejidosaqp.pe','Calle Mercaderes 214, Arequipa (Demo)',1,'2026-05-04 16:20'),
    ('DNI','45879632','Rosa Elvira Chávez Llanos','CONFECCIONISTA',NULL,'976321458','rchavez.confecciones@gmail.com','Jr. Antonio Bazo 650, La Victoria, Lima (Demo)',1,'2026-05-06 12:30'),
    ('RUC','20698760053','Hilados del Centro S.R.L.','DISTRIBUIDOR','Pedro Quispe Huaraca','964123587','compras@hiladoscentro.pe','Jr. Áncash 455, Huancayo (Demo)',3,'2026-05-12 09:50'),
    ('RUC','20698760061','Modas Sofía E.I.R.L.','CONFECCIONISTA','Sofía Paredes Lino','912365478','sofia@modassofia.pe','Av. Aviación 1820, La Victoria, Lima (Demo)',1,'2026-05-20 15:10'),
    ('RUC','20698760079','Hospital Regional de Ica','INSTITUCIONAL','Miguel Ángel Soto','056234187','abastecimiento@hrica.gob.pe','Av. Ayabaca s/n, Ica (Demo)',1,'2026-06-02 10:00'),
    ('RUC','20698760087','Textiles Chiclayo S.A.C.','DISTRIBUIDOR','Ana Lucía Vílchez','979456123','ventas@textileschiclayo.pe','Av. Balta 1230, Chiclayo (Demo)',1,'2026-06-15 17:45'),
    ('RUC','20698760095','Confecciones Mi Perú S.A.C.','CONFECCIONISTA','Óscar Ríos Benites','985214763','oscar@confeccionesmiperu.pe','Jr. Huánuco 870, La Victoria, Lima (Demo)',3,'2026-07-01 08:55'),
    ('DNI','40125896','Juan Carlos Ticona Apaza','CONFECCIONISTA',NULL,'951478236','jticona.textil@gmail.com','Av. Ejército 312, Juliaca (Demo)',1,'2026-07-09 13:25'),
    ('RUC','20698760109','Uniformes Corporativos Lima S.A.C.','CONFECCIONISTA','Patricia León Arce','936874512','compras@uniformeslima.pe','Av. Industrial 2580, Ate, Lima (Demo)',1,'2026-07-23 10:35'),
    ('RUC','20698760117','Distribuidora El Telar S.A.','DISTRIBUIDOR','Héctor Salazar Mego','947123658','pedidos@eltelar.pe','Jr. Lampa 960, Cercado de Lima (Demo)',3,'2026-08-05 11:15'),
    ('RUC','20698760125','Punto Fino Trujillo E.I.R.L.','CONFECCIONISTA','Gloria Castillo Ruiz','968745213','gloria@puntofino.pe','Av. América Sur 1540, Trujillo (Demo)',1,'2026-08-19 16:05'),
    ('RUC','20698760133','Escuela Militar de Chorrillos','INSTITUCIONAL','Raúl Medina Torres','012514789','adquisiciones@emch.edu.pe','Av. Escuela Militar s/n, Chorrillos, Lima (Demo)',1,'2026-09-08 09:40'),
    ('RUC','20698760141','Algodonera Piura S.A.C.','DISTRIBUIDOR','Fernando Seminario','973258146','ventas@algodonerapiura.pe','Av. Grau 980, Piura (Demo)',1,'2026-09-30 14:50'),
    ('RUC','20698760159','Creaciones Andinas Cusco S.R.L.','CONFECCIONISTA','Wilma Huallpa Quispe','984563217','wilma@creacionesandinas.pe','Av. El Sol 765, Cusco (Demo)',3,'2026-10-14 12:10'),
    ('RUC','20698760167','Moda Express Gamarra S.A.C.','CONFECCIONISTA','Kevin Flores Arana','925874136','kevin@modaexpress.pe','Jr. Gamarra 680, La Victoria, Lima (Demo)',1,'2026-11-03 10:20');

    -- 2. Ventas: de 7 a 14 por mes, de mayo a noviembre de 2026 --------
    FOR v_mes IN 5..11 LOOP
        v_cant_mes := 7 + floor(random() * 8)::INT;
        FOR i IN 1..v_cant_mes LOOP
            -- fecha dentro del mes (en noviembre, hasta el día 27)
            v_fecha := make_date(2026, v_mes, 1)
                       + floor(random() * (CASE WHEN v_mes = 11 THEN 27 ELSE 28 END))::INT;

            -- un cliente ya registrado en esa fecha
            SELECT * INTO v_cliente FROM cliente
             WHERE direccion LIKE '%(Demo)%' AND fecha_registro::DATE <= v_fecha
             ORDER BY random() LIMIT 1;
            CONTINUE WHEN v_cliente IS NULL;

            v_usuario := CASE WHEN random() < 0.75 THEN 1 ELSE 3 END;

            INSERT INTO venta (numero, cliente_id, fecha, observaciones, subtotal, igv, total,
                               registrado_por_id, fecha_registro)
            VALUES ('V-2026-' || lpad(nextval('venta_correlativo_seq')::TEXT, 4, '0'),
                    v_cliente.id, v_fecha,
                    CASE WHEN random() < 0.3 THEN 'Entrega en el almacén del cliente.' END,
                    0, 0, 0, v_usuario, v_fecha + TIME '09:00' + (random() * INTERVAL '9 hours'))
            RETURNING id INTO v_venta_id;

            -- de 1 a 3 productos distintos
            v_items := 1 + floor(random() * 3)::INT;
            j := 0;
            FOR v_prod IN SELECT * FROM producto WHERE activo ORDER BY random() LIMIT v_items LOOP
                j := j + 1;
                v_cant := CASE WHEN v_cliente.tipo_cliente = 'INSTITUCIONAL' THEN 150 ELSE 40 END
                          + floor(random() * 12)::INT * 10;
                INSERT INTO detalle_venta (venta_id, producto_id, cantidad, precio_unitario, subtotal)
                VALUES (v_venta_id, v_prod.id, v_cant, v_prod.precio_referencial,
                        ROUND(v_cant * v_prod.precio_referencial, 2));
            END LOOP;

            -- montos de la venta: IGV 18 % redondeado a 2 decimales (HALF_UP)
            SELECT SUM(subtotal) INTO v_subtotal FROM detalle_venta WHERE venta_id = v_venta_id;
            v_igv := ROUND(v_subtotal * 0.18, 2);
            UPDATE venta SET subtotal = v_subtotal, igv = v_igv, total = v_subtotal + v_igv
             WHERE id = v_venta_id;
        END LOOP;
    END LOOP;

    RAISE NOTICE 'Datos de demostración cargados: % clientes y % ventas.',
        (SELECT count(*) FROM cliente WHERE direccion LIKE '%(Demo)%'),
        (SELECT count(*) FROM venta v JOIN cliente c ON c.id = v.cliente_id WHERE c.direccion LIKE '%(Demo)%');
END $$;
