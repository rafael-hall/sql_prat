USE sql_prat;
GO

-- Dados ficticios, criados apenas para estudo.

INSERT INTO empresas (id, nome, cidade, porte) VALUES
(1, 'Nuvem Azul', 'Sao Paulo', 'grande'),
(2, 'DadosCerto', 'Belo Horizonte', 'media'),
(3, 'Pixel Norte', 'Recife', 'pequena'),
(4, 'CodaSul', 'Porto Alegre', 'media'),
(5, 'Banco Horizonte', 'Sao Paulo', 'grande'),
(6, 'AgroByte', 'Goiania', 'pequena'),
(7, 'Mar Digital', 'Florianopolis', 'media');

INSERT INTO vagas (id, empresa_id, titulo, area, salario_min, salario_max, nivel, remoto, ativa) VALUES
(1, 1, 'Analista de Dados Junior', 'dados', 3500, 4500, 'junior', 1, 1),
(2, 1, 'Engenheiro de Dados Pleno', 'dados', 8000, 11000, 'pleno', 1, 1),
(3, 1, 'Desenvolvedor Backend Senior', 'desenvolvimento', 13000, 17000, 'senior', 0, 1),
(4, 2, 'Analista de BI Pleno', 'dados', 6000, 8000, 'pleno', 0, 1),
(5, 2, 'Cientista de Dados Senior', 'dados', 12000, 16000, 'senior', 1, 1),
(6, 2, 'Estagio Convertido em Junior de BI', 'dados', 2800, 3500, 'junior', 0, 0),
(7, 3, 'Desenvolvedor Frontend Junior', 'desenvolvimento', 3000, 4000, 'junior', 1, 1),
(8, 3, 'Designer de Produto Pleno', 'produto', 5500, 7500, 'pleno', 1, 0),
(9, 4, 'Desenvolvedor Full Stack Pleno', 'desenvolvimento', 7500, 10000, 'pleno', 1, 1),
(10, 4, 'Analista de Suporte Junior', 'infraestrutura', 2500, 3200, 'junior', 0, 1),
(11, 5, 'Analista de Seguranca Senior', 'seguranca', 14000, 18000, 'senior', 0, 1),
(12, 5, 'Analista de Dados Pleno', 'dados', 7000, 9500, 'pleno', 1, 1),
(13, 5, 'DevOps Pleno', 'infraestrutura', 9000, 12000, 'pleno', 1, 1),
(14, 6, 'Desenvolvedor Python Junior', 'desenvolvimento', 3800, 4800, 'junior', 0, 1),
(15, 1, 'Administrador de Banco de Dados Senior', 'dados', 11000, 15000, 'senior', 0, 0);

INSERT INTO candidatos (id, nome, cidade, anos_experiencia, pretensao_salarial) VALUES
(1, 'Ana Teste', 'Sao Paulo', 1, 4000),
(2, 'Bruno Exemplo', 'Recife', 0, 3200),
(3, 'Carla Ficticia', 'Belo Horizonte', 4, 8000),
(4, 'Diego Modelo', 'Porto Alegre', 7, 14000),
(5, 'Elisa Amostra', 'Sao Paulo', 3, 7000),
(6, 'Fabio Demo', 'Goiania', 1, 4500),
(7, 'Gabi Simulada', 'Florianopolis', 5, 10000),
(8, 'Heitor Prova', 'Sao Paulo', 10, 17000),
(9, 'Iris Ensaio', 'Recife', 2, 5000),
(10, 'Joao Rascunho', 'Curitiba', 0, 2800);

INSERT INTO candidaturas (id, candidato_id, vaga_id, data_candidatura, status) VALUES
(1, 1, 1, '2026-08-03', 'entrevista'),
(2, 1, 4, '2026-08-10', 'recusada'),
(3, 2, 7, '2026-08-12', 'aprovada'),
(4, 2, 1, '2026-08-15', 'recusada'),
(5, 3, 4, '2026-08-20', 'entrevista'),
(6, 3, 2, '2026-09-01', 'enviada'),
(7, 3, 12, '2026-09-02', 'aprovada'),
(8, 4, 3, '2026-09-05', 'entrevista'),
(9, 4, 11, '2026-09-08', 'enviada'),
(10, 5, 12, '2026-09-10', 'entrevista'),
(11, 5, 1, '2026-09-11', 'enviada'),
(12, 6, 14, '2026-09-15', 'aprovada'),
(13, 7, 9, '2026-09-20', 'entrevista'),
(14, 7, 13, '2026-09-22', 'recusada'),
(15, 8, 5, '2026-10-01', 'aprovada'),
(16, 8, 11, '2026-10-03', 'entrevista'),
(17, 9, 7, '2026-10-05', 'enviada'),
(18, 9, 1, '2026-10-07', 'enviada'),
(19, 5, 4, '2026-10-12', 'recusada'),
(20, 6, 1, '2026-10-18', 'enviada');


SELECT * FROM empresas