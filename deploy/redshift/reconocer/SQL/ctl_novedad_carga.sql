-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- ctl_novedad_carga.sql
-- HISTORIAL de cargas: una fila por intento de cada tabla de cada corrida.
-- Responde que se cargo, cuando, cuanto tardo, cuantas filas y por que fallo.
--
-- Quien escribe:
--   sp_registrar_ctl_novedad  fila de tabla = 'ctl_novedad' (archivo final).
--   sp_cargar_novedad         fila por tabla: EN_PROCESO al empezar y
--                             OK o ERROR al terminar (origen SP).
--   sp_log_novedad            lo llama la Step Function cuando un paso falla.
--                             Cierra la fila que quedo EN_PROCESO (timeout,
--                             orden abortada) o crea una (origen SFN).
--
-- Estados: EN_PROCESO -> OK | ERROR.
-- Consulta tipica:
--   SELECT * FROM bdm_datos.ctl_novedad_carga ORDER BY inicio DESC LIMIT 50;
--
-- Idempotente. Crece 8 filas por corrida: DISTSTYLE ALL, orden por inicio.
-- ============================================================

CREATE TABLE IF NOT EXISTS bdm_datos.ctl_novedad_carga (
  run_id               VARCHAR(64)    NOT NULL,
  tabla                VARCHAR(64)    NOT NULL,  -- una de las 7, o ctl_novedad, o corrida
  intento              INTEGER        NOT NULL,  -- 1, 2, ... por run_id y tabla
  tipo_carga           VARCHAR(10),              -- FULL | DELTA
  estado               VARCHAR(20)    NOT NULL,  -- EN_PROCESO | OK | ERROR
  origen               VARCHAR(10)    NOT NULL,  -- SP | SFN (quien escribio el estado)
  registros_esperados  BIGINT,                   -- segun el archivo final
  registros_copiados   BIGINT,                   -- filas que dejo el COPY en la temporal
  filas_antes          BIGINT,                   -- filas de la tabla destino antes
  filas_despues        BIGINT,                   -- filas de la tabla destino despues
  duplicados_llave     BIGINT,                   -- llaves repetidas en el origen (aviso)
  mensaje              VARCHAR(4000),            -- error o resumen
  inicio               TIMESTAMP      DEFAULT GETDATE(),
  fin                  TIMESTAMP,
  duracion_seg         INTEGER,
  usuario_bd           VARCHAR(128)
)
DISTSTYLE ALL
SORTKEY (inicio);

GRANT SELECT, INSERT, UPDATE ON bdm_datos.ctl_novedad_carga TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.ctl_novedad_carga TO ROLE rol_sp;
GRANT SELECT, INSERT, UPDATE ON bdm_datos.ctl_novedad_carga TO user_sp;
