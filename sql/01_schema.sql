PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS candidaturas;
DROP TABLE IF EXISTS candidatos;
DROP TABLE IF EXISTS vagas;
DROP TABLE IF EXISTS empresas;

CREATE TABLE empresas (
    id      INTEGER PRIMARY KEY,
    nome    TEXT NOT NULL,
    cidade  TEXT NOT NULL,
    porte   TEXT NOT NULL CHECK (porte IN ('pequena', 'media', 'grande'))
);

CREATE TABLE vagas (
    id          INTEGER PRIMARY KEY,
    empresa_id  INTEGER NOT NULL REFERENCES empresas(id),
    titulo      TEXT NOT NULL,
    area        TEXT NOT NULL,
    salario_min INTEGER NOT NULL,
    salario_max INTEGER NOT NULL CHECK (salario_max >= salario_min),
    nivel       TEXT NOT NULL CHECK (nivel IN ('junior', 'pleno', 'senior')),
    remoto      INTEGER NOT NULL CHECK (remoto IN (0, 1)),
    ativa       INTEGER NOT NULL CHECK (ativa IN (0, 1))
);

CREATE TABLE candidatos (
    id                 INTEGER PRIMARY KEY,
    nome               TEXT NOT NULL,
    cidade             TEXT NOT NULL,
    anos_experiencia   INTEGER NOT NULL,
    pretensao_salarial INTEGER NOT NULL
);

CREATE TABLE candidaturas (
    id               INTEGER PRIMARY KEY,
    candidato_id     INTEGER NOT NULL REFERENCES candidatos(id),
    vaga_id          INTEGER NOT NULL REFERENCES vagas(id),
    data_candidatura TEXT NOT NULL,
    status           TEXT NOT NULL CHECK (status IN ('enviada', 'entrevista', 'aprovada', 'recusada')),
    UNIQUE (candidato_id, vaga_id)
);
