-- Escreva sua consulta abaixo de cada enunciado.

-- ===== Modulo 1: SELECT + FROM =====

-- 1. Liste todas as colunas das empresas.

SELECT * FROM empresas

-- 2. Mostre titulo, area e nivel de todas as vagas.

SELECT * FROM vagas

SELECT
	titulo,
	area,
	nivel
FROM
	vagas

-- 3. Liste as areas que existem nas vagas, sem repetir.

SELECT DISTINCT area FROM vagas

-- ===== Modulo 2: WHERE =====

-- 4. Titulos das vagas ativas e remotas.

SELECT 
	titulo 
FROM 
	vagas
WHERE remoto = 1 AND ativa = 1

-- 5. Vagas de dados com salario_max de pelo menos 9000.

SELECT
	titulo
FROM	
	vagas
WHERE area = 'dados' AND salario_max >= 9000

-- 6. Candidatos de Sao Paulo ou Recife com ate 2 anos de experiencia.

SELECT * FROM candidatos

SELECT 
	nome,
	cidade,
	anos_experiencia
FROM candidatos
WHERE cidade IN ('Sao Paulo', 'Recife') AND anos_experiencia <= 2

-- ===== Modulo 3: JOIN =====

-- 7. Cada vaga com o nome da empresa.

SELECT * FROM vagas
SELECT * FROM empresas

SELECT 
	v.titulo,
	e.nome
FROM 
	vagas AS v
INNER JOIN empresas AS e
ON v.empresa_id = e.id


-- 8. Cada candidatura com nome do candidato, titulo da vaga e status.

SELECT * FROM candidatos
SELECT * FROM vagas
SELECT * FROM candidaturas 

SELECT 
	 c.nome AS 'nome do candidato',
	 v.titulo AS 'titulo da vaga', 
	 ca.status
FROM 
	candidatos AS c
JOIN candidaturas AS ca
ON c.id = ca.candidato_id 
	JOIN vagas AS v
	ON v.id = ca.vaga_id

-- 9. Empresas que nao tem nenhuma vaga cadastrada (dica: LEFT JOIN).

SELECT * FROM empresas
SELECT * FROM vagas

SELECT 
	e.nome
FROM 
	empresas AS e
LEFT JOIN vagas AS v
ON v.empresa_id = e.id
WHERE v.id IS NULL

-- ===== Modulo 4: GROUP BY =====

-- 10. Quantidade de vagas por area.

SELECT * FROM vagas

SELECT 
	area,
	COUNT(*) AS total
 FROM
	vagas
GROUP BY area

-- 11. Menor salario_min, maior salario_max e media do salario_min por nivel.

SELECT 
	nivel,
	MIN(salario_min) AS 'menor salario',
	max(salario_max) AS 'maior salario', 
	AVG(salario_min) AS 'media salarial'
FROM
	vagas
GROUP BY nivel 

-- 12. Vagas com 3 ou mais candidaturas (dica: HAVING).

SELECT * FROM vagas
SELECT * FROM candidaturas 

SELECT
	v.titulo,
	COUNT(*) AS 'total de candidaturas'
FROM
	candidaturas AS c
INNER JOIN vagas AS v
ON v.id = c.vaga_id 
GROUP BY v.id, v.titulo
HAVING COUNT(*) >= 3

-- ===== Modulo 5: ORDER BY =====

-- 13. Candidatos do mais experiente ao menos experiente; empate por nome.

SELECT nome, anos_experiencia FROM candidatos ORDER BY anos_experiencia DESC, nome

-- 14. As 5 vagas ativas com maior salario_max.

SELECT * FROM vagas

SELECT TOP(5)
	titulo,
	salario_max
FROM 
	vagas
WHERE ativa = 1
ORDER BY salario_max DESC


-- 15. As 3 candidaturas mais recentes.

SELECT TOP(3)
	* 
FROM 
	candidaturas 
ORDER BY data_candidatura DESC

-- ===== Modulo 6: projeto final =====

-- 16. Qual area com vagas ativas tem a maior media salarial (meio da faixa)?

SELECT * FROM vagas

SELECT area,
       COUNT(*) AS vagas_ativas,
       AVG((salario_min + salario_max) / 2.0) AS media
FROM vagas
WHERE ativa = 1
GROUP BY area
ORDER BY media DESC

-- 17. Quais empresas recebem mais candidaturas? Inclua as que tem zero.

SELECT * FROM candidaturas
SELECT * FROM empresas
SELECT * FROM vagas

SELECT 
	e.nome AS 'nome da empresa',
	COUNT(c.id) AS 'total'
FROM
	empresas AS e
LEFT JOIN vagas AS v
ON v.empresa_id = e.id 
LEFT JOIN candidaturas AS c 
ON c.vaga_id = v.id
GROUP BY e.id, e.nome
ORDER BY total DESC, e.nome 

-- 18. Em quais candidaturas a pretensao do candidato passa do salario_max da vaga?

SELECT * FROM candidaturas
SELECT * FROM candidatos
SELECT * FROM vagas

SELECT 
	c.nome,
	v.titulo,
	c.pretensao_salarial,
	v.salario_max
FROM 
	candidaturas ca
JOIN candidatos c 
ON c.id = ca.candidato_id
JOIN vagas v
ON v.id = ca.vaga_id
WHERE c.pretensao_salarial > v.salario_max
ORDER BY c.nome, v.titulo;