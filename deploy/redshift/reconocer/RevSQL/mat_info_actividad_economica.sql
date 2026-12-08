-- HU SLCOPRBA-2263 (SLCOPRBA-2264) - COPY novedades Reconocer a Bureau
-- Se despliega con la rama de SLCOPRBA-1580 (STRCT SP Batch)
-- Rollback de mat_info_actividad_economica.sql
-- ============================================================
-- ROLLBACK SEGURO: borra bdm_datos.mat_info_actividad_economica SOLO SI ESTA VACIA.
--
-- Por que: Jenkins corre RLLBCK_PRECHECK -> DPLY -> RLLBCK_FINAL -> DPLY en
-- cada despliegue y compara el esquema antes (DDL_1) y despues (DDL_3) del
-- rollback. Un DROP sin condicion dejaria la tabla VACIA en cada
-- redespliegue del strct y se perderian sus datos.
--   - Primer despliegue: la tabla esta vacia -> DROP. DDL_1 y DDL_3 sin ella.
--   - Redespliegue con datos: la tabla ya existia antes del despliegue y se
--     conserva. DDL_1 y DDL_3 con ella. La comparacion cuadra igual.
-- Para quitar de verdad una tabla con datos hay que hacerlo a mano.
--
-- El helper se crea, se usa y se borra en este mismo archivo, asi no queda
-- ningun objeto de mas en DDL_3.
-- ============================================================

CREATE OR REPLACE PROCEDURE bdm_datos.sp_tmp_drop_si_vacia(in_esquema VARCHAR, in_tabla VARCHAR)
LANGUAGE plpgsql
AS $$
DECLARE
  v_existe  BIGINT;
  v_filas   BIGINT;
  v_obj     VARCHAR(200);
  v_msg     VARCHAR(500);
BEGIN
  IF in_esquema NOT IN ('bdm_datos', 'bdm_tempo') OR in_tabla !~ '^[a-z_]+$' THEN
    v_msg := 'sp_tmp_drop_si_vacia: esquema o tabla invalido: ' || COALESCE(in_esquema, '') || '.' || COALESCE(in_tabla, '');
    RAISE EXCEPTION '%', v_msg;
  END IF;
  v_obj := in_esquema || '.' || in_tabla;

  SELECT COUNT(*) INTO v_existe
  FROM svv_tables
  WHERE table_schema = in_esquema AND table_name = in_tabla;
  IF v_existe = 0 THEN
    v_msg := v_obj || ' no existe: nada que revertir';
    RAISE INFO '%', v_msg;
    RETURN;
  END IF;

  EXECUTE 'SELECT COUNT(*) FROM ' || v_obj INTO v_filas;
  IF v_filas = 0 THEN
    EXECUTE 'DROP TABLE ' || v_obj;
    v_msg := v_obj || ' vacia: DROP';
  ELSE
    v_msg := v_obj || ' se conserva: tiene ' || v_filas::VARCHAR || ' filas';
  END IF;
  RAISE INFO '%', v_msg;
END;
$$;

CALL bdm_datos.sp_tmp_drop_si_vacia('bdm_datos', 'mat_info_actividad_economica');

DROP PROCEDURE bdm_datos.sp_tmp_drop_si_vacia(VARCHAR, VARCHAR);
