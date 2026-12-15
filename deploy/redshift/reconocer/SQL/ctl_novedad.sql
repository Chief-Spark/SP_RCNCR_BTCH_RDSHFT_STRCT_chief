-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- ctl_novedad.sql  (Redshift Bureau / procesosbatch, base dba_batch)
-- Archivo final de cada corrida del Calculo Reconocer
-- (s3://<triggers>/nov/<run_id>/7_tablas_finish000.json), cargado por
-- bdm_datos.sp_registrar_ctl_novedad. Una fila por run_id.
-- sp_cargar_novedad lee de aqui el tipo_carga y, del arreglo dominios, la
-- ruta S3 y los registros_esperados de cada tabla.
--
-- dominios es SUPER: [{"nombre":..,"s3_path":..,"registros_esperados":..}]
-- (lo arma bdm_datos.fn_novedades_dominio_json en Redshift Reconocer).
-- s3_uri no viene en el JSON: lo agrega el SP con la ruta que recibio.
--
-- Idempotente (CREATE TABLE IF NOT EXISTS). UTF-8 sin BOM. ASCII sin acentos.
-- Nunca GRANT ... TO PUBLIC: los permisos van a los roles estandar del DBA
-- (Confluence EDRSL 350060685): rol_copy escribe (COPY de la Step Function) y
-- rol_sp lee (SP de productos). Se mantiene el GRANT directo a user_sp (DEV).
-- Tabla pequena (una fila por corrida): DISTSTYLE ALL.
-- ============================================================

CREATE TABLE IF NOT EXISTS bdm_datos.ctl_novedad (
  run_id      VARCHAR(64)    NOT NULL,  -- <YYYYMMDDTHH24MISSZ>_<FULL|DELTA>
  tipo_carga  VARCHAR(10)    NOT NULL,  -- FULL | DELTA
  fecha_fin   VARCHAR(30),              -- fin del UNLOAD en Reconocer (ISO UTC)
  dominios    SUPER,                    -- las 7 tablas con ruta y conteo
  s3_uri      VARCHAR(1024),            -- archivo final leido
  registrado  TIMESTAMP      DEFAULT GETDATE()
)
DISTSTYLE ALL
SORTKEY (run_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.ctl_novedad TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.ctl_novedad TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE, DELETE ON bdm_datos.ctl_novedad TO user_sp;
