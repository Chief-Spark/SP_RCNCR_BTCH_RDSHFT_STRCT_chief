-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- mat_info_basica.sql  (Redshift Bureau / procesosbatch, base dba_batch)
-- Tabla destino del COPY de novedades: COPIA EXACTA de bdm_datos.mat_info_basica
-- de Redshift Reconocer (25 columnas, mismo orden, tipos, DISTKEY y SORTKEY).
-- Fuente: db_rcncr_btch_rdshft_strct, SLCOPRBA-1353 (comparado columna a
-- columna con el DDL real).
--
-- EL ORDEN DE LAS COLUMNAS ES CONTRATO: el UNLOAD exporta pk, sk
-- (y en d5/d7 tipo_identificacion, numero_identificacion) seguidos de
-- <tabla>.*, y sp_cargar_novedad arma la temporal del COPY con ese mismo
-- orden a partir de esta tabla. Si la tabla cambia en Reconocer, cambia aqui
-- en el mismo orden.
--
-- La cargan sp_cargar_novedad (FULL: DELETE + INSERT en una transaccion;
-- DELTA: MERGE por la llave de ctl_novedad_llave). La leen los 7 productos.
-- Idempotente (CREATE TABLE IF NOT EXISTS). Nunca GRANT ... TO PUBLIC.
-- ============================================================

CREATE TABLE IF NOT EXISTS bdm_datos.mat_info_basica (
  id                              BIGINT,         -- id_buro_persona. BIGINT y no INTEGER: D-NOV-04
  primer_nombre                   VARCHAR(100),
  segundo_nombre                  VARCHAR(100),
  primer_apellido                 VARCHAR(100),
  segundo_apellido                VARCHAR(100),
  nombre_completo                 VARCHAR(200),
  cod_tipo_ident_fte              VARCHAR(20),
  tipo_identificacion             VARCHAR(30),    -- NULL: falta V_Hom_Tip_Ident_Linea (C37)
  numero_identificacion           BIGINT,
  estado_documento                VARCHAR(20),    -- businessidstatus con LPAD a 2 (D-EDF-13)
  rango_edad                      VARCHAR(25),
  lugar_expedicion                VARCHAR(100),
  fecha_expedicion                DATE,
  genero                          VARCHAR(508),   -- M | F | O | vacio (D-EDF-14). Ancho del contrato
  ciiu                            VARCHAR(20),
  actividad_economica             VARCHAR(500),
  razon_social                    VARCHAR(500),   -- derivada: fullname cuando el tipo es NIT
  pagina_web                      VARCHAR(100),   -- NULL: NO EXISTE EN EDF (CCBR 251264543)
  mosaic_id                       INTEGER,        -- NULL: Mosaic fuera por decision legal (D-NOV-07)
  departamento_expedicion         VARCHAR(100),
  cod_pin_persona                 BIGINT,         -- BIGINT y no INTEGER: D-NOV-04
  rut                             VARCHAR(1),
  lote                            INTEGER,
  fecha_actualizacion             TIMESTAMP DEFAULT GETDATE(),
  usuario_bd                      VARCHAR(100)
)
DISTSTYLE KEY DISTKEY (id)
SORTKEY (id);

GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_basica TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.mat_info_basica TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_basica TO user_sp;
