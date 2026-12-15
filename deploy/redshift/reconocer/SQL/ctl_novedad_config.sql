-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- ============================================================
-- ctl_novedad_config.sql
-- Parametros por ambiente del COPY. El ambiente sale de
-- bdm_datos.parametros_proceso (parametro AMBIENTE), igual que en los SP del
-- Batch (sp_cargar_validos); asi ningun rol ni bucket va cableado en el SP.
-- Las filas van en el repo DT (dt_ctl_novedad_config.sql).
--
--   aws_account_id    cuenta del cluster; el SP la compara con
--                     CURRENT_AWS_ACCOUNT para no usar valores de otro ambiente.
--   iam_role_copy     role chaining: rol bureau-copy (asociado al cluster),
--                     coma, rol copy-xacct de la cuenta Reconocer.
--   bucket_novedades  unico bucket del que se acepta cargar.
--
-- Idempotente. DISTSTYLE ALL (12 filas).
-- ============================================================

CREATE TABLE IF NOT EXISTS bdm_datos.ctl_novedad_config (
  ambiente   VARCHAR(30)    NOT NULL,  -- DESARROLLO | QA | DEMO | PRODUCCION
  parametro  VARCHAR(64)    NOT NULL,
  valor      VARCHAR(1000)  NOT NULL
)
DISTSTYLE ALL;

GRANT SELECT ON bdm_datos.ctl_novedad_config TO ROLE rol_copy;
GRANT SELECT ON bdm_datos.ctl_novedad_config TO ROLE rol_sp;
GRANT SELECT ON bdm_datos.ctl_novedad_config TO user_sp;
