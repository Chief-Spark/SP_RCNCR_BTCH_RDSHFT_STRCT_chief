-- Tabla_Salida of bdm_tempo.sp_conocimiento_cliente_inconsistencias.
-- Source: Reconocer_Conocimiento del cliente.xlsx, 11 sheet columns after the 4 control columns.
-- DISTSTYLE EVEN: the procedure deletes and inserts one lote per run and
-- the export reads the whole lote; the table is never joined, so there is
-- no join key to co-locate. KEY(lote) would put a whole lote on a single
-- slice, and ALL would copy a large table that is rewritten on every run
-- to each node. EVEN spreads the rows of every lote across all slices.
-- SORTKEY (lote): DELETE ... WHERE lote and the export filter by lote, so
-- zone maps skip the blocks of other lotes.
CREATE TABLE IF NOT EXISTS bdm_tempo.tbl_conocimiento_cliente_inconsistencias (
    lote VARCHAR(18),
    fecha_ejecucion VARCHAR(256),
    nemotecnico VARCHAR(256),
    num_fila INTEGER,
    id_solicitud VARCHAR(100),
    id_plantilla VARCHAR(256),
    tipo_id VARCHAR(30),
    numero_id VARCHAR(20),
    nombre_completo VARCHAR(200),
    nombre_entidad VARCHAR(256),
    fecha_expedicion VARCHAR(10),
    ciudad_expedicion VARCHAR(100),
    departamento_expedicion VARCHAR(100),
    estado VARCHAR(100),
    causal VARCHAR(100)
)
DISTSTYLE EVEN
SORTKEY (lote);
