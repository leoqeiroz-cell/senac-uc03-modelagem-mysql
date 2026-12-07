USE uc03_jogos;
-- 1
SELECT * FROM Usuario
WHERE data_cadastro > '2023-03-01';

-- 2
SELECT * FROM Jogo
WHERE preco > 100;

-- 3
SELECT * FROM Desenvolvedora
WHERE ano_fundacao > 2000;

-- 4
SELECT j.*
FROM Jogo j
JOIN Desenvolvedora d ON j.id_desenvolvedora = d.id
WHERE d.nome = 'Valve Corporation';

-- 5
SELECT AVG(preco) AS preco_medio FROM Jogo;

-- 6
SELECT SUM(j.preco) AS total_gasto
FROM Biblioteca b
JOIN Usuario u ON b.id_usuario = u.id
JOIN Jogo j ON b.id_jogo = j.id
WHERE u.nome = 'Carlos Silva';

-- 7
SELECT j.titulo, j.preco
FROM Jogo j
JOIN Desenvolvedora d ON j.id_desenvolvedora = d.id
WHERE d.nome = 'Rockstar Games'
ORDER BY j.preco DESC
LIMIT 1;

-- 8
SELECT j.titulo
FROM Jogo j
JOIN JogoCategoria jc ON j.id = jc.id_jogo
JOIN Categoria c ON jc.id_categoria = c.id
WHERE c.nome = 'RPG';

-- 9
SELECT u.nome, j.titulo
FROM Biblioteca b
JOIN Usuario u ON b.id_usuario = u.id
JOIN Jogo j ON b.id_jogo = j.id;

-- 10
SELECT COUNT(*) AS total
FROM Jogo j
JOIN Desenvolvedora d ON j.id_desenvolvedora = d.id
WHERE d.pais = 'EUA';
