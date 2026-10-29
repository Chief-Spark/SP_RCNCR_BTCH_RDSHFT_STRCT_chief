-- Catalog of PTOIN.TIPO codes classified as sucursal or competidor.
-- Feeds Distancia sucursal N and Distancia competidor N.
-- Allowed values of clase: sucursal or competidor.
-- DISTSTYLE ALL: small catalog table, a few rows only, that the export
-- procedures read in full and join; a copy on each node avoids
-- redistribution during those joins.
CREATE TABLE IF NOT EXISTS bdm_tempo.cat_tipo_punto_interes (
    codigo_tipo VARCHAR(30) NOT NULL,
    clase VARCHAR(20) NOT NULL,
    PRIMARY KEY (codigo_tipo, clase)
)
DISTSTYLE ALL;
