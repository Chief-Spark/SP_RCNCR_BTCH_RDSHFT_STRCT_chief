-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- mat_info_ubicacion.sql  (Redshift Bureau / procesosbatch, base dba_batch)
-- Tabla destino del COPY de novedades: COPIA EXACTA de bdm_datos.mat_info_ubicacion
-- de Redshift Reconocer (45 columnas, mismo orden, tipos, DISTKEY y SORTKEY).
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

CREATE TABLE IF NOT EXISTS bdm_datos.mat_info_ubicacion (
  cod_tipo_ident_fte              VARCHAR(20),
  tipo_identificacion             VARCHAR(30),
  numero_identificacion           BIGINT,
  id                              BIGINT,
  orden                           INTEGER,
  indicativo                      VARCHAR(20),
  dato                            VARCHAR(201),
  estrato                         VARCHAR(10),
  tipo                            VARCHAR(30),
  zona                            VARCHAR(30),
  ciudad                          VARCHAR(30),
  departamento                    VARCHAR(30),
  longitud                        DECIMAL(10,6),
  latitud                         DECIMAL(10,6),
  reportado_desde                 DATE,
  ultimo_reporte                  DATE,
  fuente                          INTEGER,
  numero_reportes                 INTEGER,
  numero_entidades                INTEGER,
  barrio                          VARCHAR(100),
  localidad                       VARCHAR(100),
  codigo_postal                   VARCHAR(20),
  clase                           VARCHAR(5),
  info_basica                     BIGINT,
  codigo_dane                     VARCHAR(20),
  es_tipo_crr                     VARCHAR(1),
  es_tipo_res                     VARCHAR(1),
  es_tipo_ppl                     VARCHAR(1),
  es_tipo_agn                     VARCHAR(1),
  es_tipo_suc                     VARCHAR(1),
  es_tipo_est                     VARCHAR(1),
  es_tipo_cdi                     VARCHAR(1),
  es_tipo_lab                     VARCHAR(1),
  tipo_cuenta                     VARCHAR(1),
  cod_dw_ubic                     BIGINT,
  cod_dw_direccion_fisica         BIGINT,
  cod_dw_telefono                 BIGINT,
  cod_dw_direccion_electronica    BIGINT,
  ind_unificacion                 INTEGER,
  cod_dw_tipo_ubicacion_dir       INTEGER,
  cod_pin_persona                 BIGINT,
  flag_op                         SMALLINT,     -- 1 = I, 2 = A, 3 = E
  lote                            INTEGER,
  fecha_actualizacion             TIMESTAMP DEFAULT GETDATE(),
  usuario_bd                      VARCHAR(100)
)
DISTSTYLE KEY DISTKEY (id)
SORTKEY (id);

GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_ubicacion TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.mat_info_ubicacion TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_ubicacion TO user_sp;
