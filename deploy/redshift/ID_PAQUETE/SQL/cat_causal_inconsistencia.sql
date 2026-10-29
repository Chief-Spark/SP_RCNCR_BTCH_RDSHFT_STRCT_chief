-- Catalog of inconsistency causes evaluated by SP_Inconsistencias.
-- One row per producto and codigo_causal. condicion is a predicate
-- over BASIC, without statement separators or comment markers.
-- DISTSTYLE ALL: small catalog table, a few rows only, that the export
-- procedures read in full and join; a copy on each node avoids
-- redistribution during those joins.
CREATE TABLE IF NOT EXISTS bdm_tempo.cat_causal_inconsistencia (
    producto VARCHAR(30) NOT NULL,
    codigo_causal VARCHAR(50) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    condicion VARCHAR(4000) NOT NULL,
    PRIMARY KEY (producto, codigo_causal)
)
DISTSTYLE ALL;
