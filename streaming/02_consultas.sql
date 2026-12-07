USE uc03_streaming;
SELECT c.id_conteudo,c.titulo,e.nome AS estudio FROM conteudo c JOIN estudio e ON e.id_studio=c.estudio_id;
SELECT u.id_usuario,u.nome,COUNT(v.id_visualizacao) AS visualizacoes FROM usuario u LEFT JOIN `visualização` v ON v.usuario_id=u.id_usuario GROUP BY u.id_usuario,u.nome;
