-- Sequence table with the integers 1..20. Replaces generate_series, which is
-- leader-node only in Redshift. The con_datos export procedures join it to
-- the block position (UBICA row number per persona and clase) to keep the
-- positions of each canal (TEL, DIR, EMAIL, CEL).
-- numero must stay unique: the procedures join it directly, so a repeated
-- number would duplicate rows. Redshift does not enforce PRIMARY KEY; the
-- INSERT below only adds the numbers that are missing, so it can be run
-- again without creating duplicates.
-- DISTSTYLE ALL: tiny table read by every export procedure; a copy on each
-- node avoids redistribution in those joins.
CREATE TABLE IF NOT EXISTS bdm_tempo.mock_numeros (
    numero INTEGER NOT NULL,
    PRIMARY KEY (numero)
)
DISTSTYLE ALL;

INSERT INTO bdm_tempo.mock_numeros (numero)
SELECT NUEVOS.numero
FROM (
    SELECT 1 AS numero
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
    UNION ALL SELECT 6
    UNION ALL SELECT 7
    UNION ALL SELECT 8
    UNION ALL SELECT 9
    UNION ALL SELECT 10
    UNION ALL SELECT 11
    UNION ALL SELECT 12
    UNION ALL SELECT 13
    UNION ALL SELECT 14
    UNION ALL SELECT 15
    UNION ALL SELECT 16
    UNION ALL SELECT 17
    UNION ALL SELECT 18
    UNION ALL SELECT 19
    UNION ALL SELECT 20
) NUEVOS
WHERE NOT EXISTS (
    SELECT 1
    FROM bdm_tempo.mock_numeros MNUM
    WHERE MNUM.numero = NUEVOS.numero
);
