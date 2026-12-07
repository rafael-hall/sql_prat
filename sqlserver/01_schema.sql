IF DB_ID('sql_prat') IS NULL
    CREATE DATABASE sql_prat;
GO

USE sql_prat;
GO

DROP TABLE IF EXISTS candidaturas;
DROP TABLE IF EXISTS candidatos;
DROP TABLE IF EXISTS vagas;
DROP TABLE IF EXISTS empresas;

CREATE TABLE empresas (
    id      INT PRIMARY KEY,
    nome    VARCHAR(100) NOT NULL,
    cidade  VARCHAR(100) NOT NULL,
    porte   VARCHAR(100) NOT NULL CHECK (porte IN ('pequena', 'media', 'grande'))
);

CREATE TABLE vagas (
    id          INT PRIMARY KEY,
    empresa_id  INT NOT NULL REFERENCES empresas(id),
    titulo      VARCHAR(100) NOT NULL,
    area        VARCHAR(100) NOT NULL,
    salario_min INT NOT NULL,
    salario_max INT NOT NULL,
    nivel       VARCHAR(100) NOT NULL CHECK (nivel IN ('junior', 'pleno', 'senior')),
    remoto      INT NOT NULL CHECK (remoto IN (0, 1)),
    ativa       INT NOT NULL CHECK (ativa IN (0, 1)),
    CHECK (salario_max >= salario_min)
);

CREATE TABLE candidatos (
    id                 INT PRIMARY KEY,
    nome               VARCHAR(100) NOT NULL,
    cidade             VARCHAR(100) NOT NULL,
    anos_experiencia   INT NOT NULL,
    pretensao_salarial INT NOT NULL
);

CREATE TABLE candidaturas (
    id               INT PRIMARY KEY,
    candidato_id     INT NOT NULL REFERENCES candidatos(id),
    vaga_id          INT NOT NULL REFERENCES vagas(id),
    data_candidatura DATE NOT NULL,
    status           VARCHAR(100) NOT NULL CHECK (status IN ('enviada', 'entrevista', 'aprovada', 'recusada')),
    UNIQUE (candidato_id, vaga_id)
);
