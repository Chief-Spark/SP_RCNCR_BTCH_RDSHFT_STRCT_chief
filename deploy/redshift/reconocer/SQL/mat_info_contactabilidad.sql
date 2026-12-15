-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- mat_info_contactabilidad.sql  (Redshift Bureau / procesosbatch, base dba_batch)
-- Tabla destino del COPY de novedades: COPIA EXACTA de bdm_datos.mat_info_contactabilidad
-- de Redshift Reconocer (15 columnas, mismo orden, tipos, DISTKEY y SORTKEY).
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

CREATE TABLE IF NOT EXISTS bdm_datos.mat_info_contactabilidad (
  id                              BIGINT,         -- NULL: es COD_DW_CONTACTABILIDAD, la llave del evento de gestion
  contactabilidad                 VARCHAR(2),     -- NULL: necesita V_CONTACTO_EFECTIVO y el indicador de efectividad
  fecha_ultimo_contacto           TIMESTAMP,      -- SI se puebla, con OTRA semantica: ContactEventLastUpdated
  fecha_gestion                   TIMESTAMP,      -- NULL: no hay eventos de gestion
  mejor_dia_gestion               VARCHAR(10),    -- NULL: se deriva de fecha_gestion
  mejor_hora_gestion              VARCHAR(20),    -- NULL: pide hora del dia, que EDF no trae
  reportado_por                   INTEGER,        -- SI se puebla, con OTRA semantica: quien REPORTO, no quien gestiono
  sector                          VARCHAR(100),   -- NULL: falta V_PERSONA_CLASE_BURO y v_clase_buro
  ubicacion_id                    BIGINT,         -- SI se puebla: cod_dw_persona_ubic
  peso                            BIGINT,         -- NULL: es COUNT(*) de eventos de gestion
  mejor_resultado_3meses          VARCHAR(100),   -- NULL: codigo GESTION de la ventana de 3 meses
  mejor_resultado_6meses          VARCHAR(100),   -- NULL: idem, 6 meses
  lote                            INTEGER,
  fecha_actualizacion             TIMESTAMP DEFAULT GETDATE(),
  usuario_bd                      VARCHAR(100)
)
DISTSTYLE KEY DISTKEY (ubicacion_id)
SORTKEY (ubicacion_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_contactabilidad TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.mat_info_contactabilidad TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.mat_info_contactabilidad TO user_sp;
