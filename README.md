# Modelagem e consultas MySQL — UC03

Três laboratórios acadêmicos do SENAC, revisados para publicação e execução em MySQL 8.

| Laboratório | Conteúdo | Execução |
| --- | --- | --- |
| Streaming | Usuários, endereço, estúdios, conteúdo e visualizações | `streaming/01_estrutura.sql`, depois `02_consultas.sql` |
| Kart | Temporadas, etapas, equipes, patrocinadores e pilotos; UPDATE/DELETE | `kart/01_laboratorio.sql` |
| Jogos | Catálogo, desenvolvedoras, categorias e biblioteca N:N | `jogos/01_estrutura_dados.sql`, depois `02_consultas.sql` |

Execute no MySQL Workbench ou importe cada arquivo com o cliente mysql. Os scripts criam bases `uc03_streaming`, `uc03_kart` e `uc03_jogos`. Foram preparados para instalação única em bases novas e não apagam bases preexistentes. Uma segunda importação exige uma base nova, pois contém CREATE e INSERT.

## Revisão técnica

- O nome de esquema vazio exportado pelo Workbench foi preenchido.
- A chave de conteúdo passou a ser somente id_conteudo, coerente com a referência da visualização e com sua identidade no modelo.
- Comandos DROP DATABASE foram removidos da instalação de kart.
- E-mails de exemplo usam example.test. Senhas em texto claro foram removidas da massa de jogos; autenticação está fora do exercício.
- As consultas cobrem filtros, junções, agregações e relacionamentos N:N.

Veja `docs/validacao.md` para os resultados dos testes. Modelos originais foram revisados, sem alegar que os scripts atuais são exportações byte a byte das entregas acadêmicas.


## Repetir as verificações

O workflow usa um serviço MySQL descartável. A senha visível no YAML é exclusiva desse contêiner de CI, sem relação com suas contas locais. Para testar manualmente, use uma instância isolada, configure MYSQL_HOST, MYSQL_PORT, MYSQL_USER e, se necessário, MYSQL_PWD no ambiente e execute `python tests/verificar.py`. A importação requer bases novas; o teste não apaga bases que já existam.
