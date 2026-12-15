-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- mat_info_punto_interes.sql  (Redshift Bureau / procesosbatch, base dba_batch)
-- Tabla destino del COPY de novedades: COPIA EXACTA de bdm_datos.mat_info_punto_interes
-- de Redshift Reconocer (13 columnas, mismo orden, tipos, DISTKEY y SORTKEY).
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

CREATE TABLE IF NOT EXISTS bdm_datos.mat_info_punto_interes (
  id                               BIGINT,         -- derivada: FNV_HASH de la llave 1:N
  nombre                           VARCHAR(200),
  distancia                        INTEGER,        -- metros
  descripcion_tipo_punto_interes   VARCHAR(1000),  -- valor CRUDO: falta V_TIPO_PUNTO_INTERES
  ubicacion_id                     BIGINT,         -- cod_dw_ubic, NO la relacion persona-ubicacion
  nombre_entidad                   VARCHAR(1000),  -- NULL: falta RELACION_PUNTO_INTERES_X_PERS
  nit_entidad                      VARCHAR(20),    -- NULL: idem
  latitud                          VARCHAR(40),    -- del PUNTO DE INTERES. VARCHAR por el contrato
  longitud                         VARCHAR(40),    -- idem
  tipo                             VARCHAR(30),    -- codigo Linea (catalogo de homologacion)
  lote                             INTEGER,
  fecha_actualizacion              TIMESTAMP DEFAULT GETDATE(),
  usuario_bd                       VARCHAR(100)
)
DISTSTYLE KEY DISTKEY (ubicacion_id)
SORTKEY (ubicacion_id, id);

GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_punto_interes TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.mat_info_punto_interes TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_punto_interes TO user_sp;
