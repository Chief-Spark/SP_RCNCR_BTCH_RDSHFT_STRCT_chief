-- Tabla_Salida of bdm_tempo.sp_validacion_sin_datos.
-- Source: Reconocer_Validacion.xlsx, 14 sheet columns after the 4 control columns.
-- DISTSTYLE EVEN: the procedure deletes and inserts one lote per run and
-- the export reads the whole lote; the table is never joined, so there is
-- no join key to co-locate. KEY(lote) would put a whole lote on a single
-- slice, and ALL would copy a large table that is rewritten on every run
-- to each node. EVEN spreads the rows of every lote across all slices.
-- SORTKEY (lote): DELETE ... WHERE lote and the export filter by lote, so
-- zone maps skip the blocks of other lotes.
CREATE TABLE IF NOT EXISTS bdm_tempo.tbl_validacion_sin_datos (
    lote VARCHAR(18),
    fecha_ejecucion VARCHAR(256),
    nemotecnico VARCHAR(256),
    num_fila INTEGER,
    tipo_id VARCHAR(30),
    numero_id VARCHAR(20),
    primer_apellido VARCHAR(100),
    segundo_apellido VARCHAR(100),
    primer_nombre VARCHAR(100),
    segundo_nombre VARCHAR(100),
    nombre_completo VARCHAR(200),
    fecha_expedicion VARCHAR(10),
    ciudad_expedicion VARCHAR(100),
    departamento_expedicion VARCHAR(100),
    genero VARCHAR(508),
    rango_edad VARCHAR(25),
    ciiu VARCHAR(20),
    actividad_economica VARCHAR(500)
)
DISTSTYLE EVEN
SORTKEY (lote);
