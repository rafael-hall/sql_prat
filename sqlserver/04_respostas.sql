USE sql_prat;
GO

-- Gabarito. Tente resolver antes de consultar.

-- ===== Modulo 1: SELECT + FROM =====

-- 1. Liste todas as colunas das empresas.
SELECT * FROM empresas;

-- 2. Mostre titulo, area e nivel de todas as vagas.
SELECT titulo, area, nivel FROM vagas;

-- 3. Liste as areas que existem nas vagas, sem repetir.
SELECT DISTINCT area FROM vagas;

-- ===== Modulo 2: WHERE =====

-- 4. Titulos das vagas ativas e remotas.
SELECT titulo FROM vagas
WHERE ativa = 1 AND remoto = 1;

-- 5. Vagas de dados com salario_max de pelo menos 9000.
SELECT titulo, salario_max FROM vagas
WHERE area = 'dados' AND salario_max >= 9000;

-- 6. Candidatos de Sao Paulo ou Recife com ate 2 anos de experiencia.
SELECT nome, cidade, anos_experiencia FROM candidatos
WHERE cidade IN ('Sao Paulo', 'Recife') AND anos_experiencia <= 2;

-- ===== Modulo 3: JOIN =====

-- 7. Cada vaga com o nome da empresa.
SELECT v.titulo, e.nome AS empresa
FROM vagas v
JOIN empresas e ON e.id = v.empresa_id;

-- 8. Cada candidatura com nome do candidato, titulo da vaga e status.
SELECT c.nome, v.titulo, ca.status
FROM candidaturas ca
JOIN candidatos c ON c.id = ca.candidato_id
JOIN vagas v ON v.id = ca.vaga_id;

-- 9. Empresas que nao tem nenhuma vaga cadastrada (dica: LEFT JOIN).
SELECT e.nome
FROM empresas e
LEFT JOIN vagas v ON v.empresa_id = e.id
WHERE v.id IS NULL;

-- ===== Modulo 4: GROUP BY =====

-- 10. Quantidade de vagas por area.
SELECT area, COUNT(*) AS total
FROM vagas
GROUP BY area;

-- 11. Menor salario_min, maior salario_max e media do salario_min por nivel.
SELECT nivel,
       MIN(salario_min) AS menor,
       MAX(salario_max) AS maior,
       CAST(AVG(salario_min * 1.0) AS DECIMAL(10,2)) AS media_min
FROM vagas
GROUP BY nivel;

-- 12. Vagas com 3 ou mais candidaturas (dica: HAVING).
SELECT v.titulo, COUNT(*) AS total
FROM candidaturas ca
JOIN vagas v ON v.id = ca.vaga_id
GROUP BY v.id, v.titulo
HAVING COUNT(*) >= 3;

-- ===== Modulo 5: ORDER BY =====

-- 13. Candidatos do mais experiente ao menos experiente; empate por nome.
SELECT nome, anos_experiencia FROM candidatos
ORDER BY anos_experiencia DESC, nome;

-- 14. As 5 vagas ativas com maior salario_max.
SELECT TOP 5 titulo, salario_max FROM vagas
WHERE ativa = 1
ORDER BY salario_max DESC;

-- 15. As 3 candidaturas mais recentes.
SELECT TOP 3 id, data_candidatura, status FROM candidaturas
ORDER BY data_candidatura DESC;

-- ===== Modulo 6: projeto final =====

-- 16. Qual area com vagas ativas tem a maior media salarial (meio da faixa)?
SELECT area,
       COUNT(*) AS vagas_ativas,
       CAST(AVG((salario_min + salario_max) / 2.0) AS DECIMAL(10,2)) AS media
FROM vagas
WHERE ativa = 1
GROUP BY area
ORDER BY media DESC;

-- 17. Quais empresas recebem mais candidaturas? Inclua as que tem zero.
SELECT e.nome, COUNT(ca.id) AS total
FROM empresas e
LEFT JOIN vagas v ON v.empresa_id = e.id
LEFT JOIN candidaturas ca ON ca.vaga_id = v.id
GROUP BY e.id, e.nome
ORDER BY total DESC, e.nome;

-- 18. Em quais candidaturas a pretensao do candidato passa do salario_max da vaga?
SELECT c.nome, v.titulo, c.pretensao_salarial, v.salario_max
FROM candidaturas ca
JOIN candidatos c ON c.id = ca.candidato_id
JOIN vagas v ON v.id = ca.vaga_id
WHERE c.pretensao_salarial > v.salario_max
ORDER BY c.nome, v.titulo;
