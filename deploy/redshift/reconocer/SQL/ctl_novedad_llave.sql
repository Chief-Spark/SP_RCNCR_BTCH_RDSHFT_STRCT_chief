-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- ctl_novedad_llave.sql
-- Catalogo de las tablas que se cargan y su llave. Es la LISTA BLANCA de
-- sp_cargar_novedad (una tabla que no este aqui no se carga) y la lista con
-- la que sp_registrar_ctl_novedad comprueba que el archivo final trae todas.
-- Las filas van en el repo DT (dt_ctl_novedad_llave.sql).
--
--   llave        columnas del ON del MERGE (DELTA), separadas por coma.
--   trae_persona TRUE en las tablas que el UNLOAD exporta con
--                tipo_identificacion y numero_identificacion tras el sk
--                (d5 contactabilidad y d7 punto_interes, que no tienen esas
--                columnas y las toman del cruce con mat_info_ubicacion).
--
-- Idempotente. DISTSTYLE ALL (7 filas).
-- ============================================================

CREATE TABLE IF NOT EXISTS bdm_datos.ctl_novedad_llave (
  tabla         VARCHAR(64)   NOT NULL,
  llave         VARCHAR(512)  NOT NULL,
  trae_persona  BOOLEAN       NOT NULL DEFAULT FALSE
)
DISTSTYLE ALL;

GRANT SELECT ON bdm_datos.ctl_novedad_llave TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.ctl_novedad_llave TO ROLE rol_sp;
GRANT SELECT ON bdm_datos.ctl_novedad_llave TO user_sp;
