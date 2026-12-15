-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- mat_ubicacion_agregada.sql  (Redshift Bureau / procesosbatch, base dba_batch)
-- Tabla destino del COPY de novedades: COPIA EXACTA de bdm_datos.mat_ubicacion_agregada
-- de Redshift Reconocer (32 columnas, mismo orden, tipos, DISTKEY y SORTKEY).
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

CREATE TABLE IF NOT EXISTS bdm_datos.mat_ubicacion_agregada (
  tipo_identificacion             VARCHAR(30),    -- SI se puebla desde el 2026-10-21 (llego el catalogo)
  numero_identificacion           BIGINT,
  info_basica                     BIGINT,         -- id_buro_persona; BIGINT, ver cabecera
  codigo_dane                     VARCHAR(20),
  ciudad                          VARCHAR(30),
  departamento                    VARCHAR(30),
  ubicacion_dato                  VARCHAR(201),
  ubicacion_reportdesde           DATE,           -- SI se puebla: viene de la etapa 2
  ubicacion_ultreporte            DATE,           -- SI se puebla: viene de la etapa 2
  ubicacion_numentidades          INTEGER,        -- SI se puebla: viene de la etapa 2
  ubicacion_numreportes           INTEGER,        -- SI se puebla: viene de la etapa 2
  ubicacion_clase                 VARCHAR(5),
  ubicacion_tipocuenta            VARCHAR(1),     -- BLOQUEADA: falta V_TIPO_CORREO
  ubicacion_orden                 INTEGER,
  ubicacion_indicativo            VARCHAR(20),    -- BLOQUEADA: falta V_TELEFONO_FIJO
  ubicacion_estrato               VARCHAR(10),    -- BLOQUEADA: contrato GEO sin pinar
  ubicacion_zona                  VARCHAR(30),    -- BLOQUEADA: falta V_ZONA_UBICACION
  ubicacion_ciudad                VARCHAR(30),
  ubicacion_departamento          VARCHAR(30),
  ubicacion_codigodane            VARCHAR(20),
  ubicacion_barrio                VARCHAR(100),   -- BLOQUEADA: contrato GEO sin pinar
  ubicacion_localidad             VARCHAR(100),   -- BLOQUEADA: contrato GEO sin pinar
  ubicacion_codigopostal          VARCHAR(20),    -- BLOQUEADA: contrato GEO sin pinar
  ubicacion_longitud              DECIMAL(10,6),
  ubicacion_latitud               DECIMAL(10,6),
  tipo                            VARCHAR(30),    -- cadena agregada: 'R - L - C'
  fuente                          VARCHAR(30),    -- cadena agregada: 'SUS - CAM'
  id                              VARCHAR(1000),  -- lista de cod_dw_ubic separada por comas
  cod_pais                        VARCHAR(3),     -- BLOQUEADA: falta V_PAIS
  lote                            INTEGER,
  fecha_actualizacion             TIMESTAMP DEFAULT GETDATE(),
  usuario_bd                      VARCHAR(100)
)
DISTSTYLE KEY DISTKEY (info_basica)
SORTKEY (info_basica, ubicacion_dato);

GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_ubicacion_agregada TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.mat_ubicacion_agregada TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_ubicacion_agregada TO user_sp;
