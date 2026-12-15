-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- mat_info_actividad_economica.sql  (Redshift Bureau / procesosbatch, base dba_batch)
-- Tabla destino del COPY de novedades: COPIA EXACTA de bdm_datos.mat_info_actividad_economica
-- de Redshift Reconocer (11 columnas, mismo orden, tipos, DISTKEY y SORTKEY).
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

CREATE TABLE IF NOT EXISTS bdm_datos.mat_info_actividad_economica (
  id                      INTEGER,
  ciiu                    VARCHAR(20),
  actividad_economica     VARCHAR(500),
  version                 INTEGER,
  fecha_reporte           DATE,
  info_basica_id          BIGINT,
  tipo_identificacion     VARCHAR(30),
  numero_identificacion   BIGINT,
  lote                    INTEGER,
  fecha_actualizacion     TIMESTAMP DEFAULT GETDATE(),
  usuario_bd              VARCHAR(100)
)
DISTSTYLE KEY DISTKEY (info_basica_id)
SORTKEY (info_basica_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_actividad_economica TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.mat_info_actividad_economica TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_actividad_economica TO user_sp;
