// =====================================================
// CONSTRAINTS (garante unicidade de propriedades)
// =====================================================
CREATE CONSTRAINT id_user_unique
FOR (u:Usuario)
REQUIRE u.id_user_unique IS UNIQUE;

CREATE CONSTRAINT email_user_unique
FOR (u:Usuario)
REQUIRE u.email IS UNIQUE;

CREATE CONSTRAINT id_conteudo
FOR (c:Conteudo)
REQUIRE c.id_conteudo IS UNIQUE;

CREATE CONSTRAINT id_nome_grupos
FOR (g:Grupos)
REQUIRE g.id_nome_grupos IS UNIQUE;

// =====================================================
// CRIAÇÃO DE USUÁRIOS
// =====================================================
MERGE (u:Usuario {id_user_unique: "maria_silva"})
SET u.nome = "Maria Silva", u.email = "maria@gmail.com";

MERGE (u:Usuario {id_user_unique: "joao_fernandes"})
SET u.nome = "João Fernandes", u.email = "joao@gmail.com";

MERGE (u:Usuario {id_user_unique: "paulo_silva"})
SET u.nome = "Paulo Silva", u.email = "paulosilva@gmail.com";

MERGE (u:Usuario {id_user_unique: "joanapaulo"})
SET u.nome = "Joana Paulo", u.email = "joanapaulo1@gmail.com";

MERGE (u:Usuario {id_user_unique: "conceicaosantos"})
SET u.nome = "Conceição Santos", u.email = "consantos@gmail.com";

// =====================================================
// CRIAÇÃO DE GRUPOS
// =====================================================
MERGE (g:Grupos {id_nome_grupos: "comunidade de tecnologia"});
MERGE (g:Grupos {id_nome_grupos: "Pesquisa de Banco de dados"});
MERGE (g:Grupos {id_nome_grupos: "Grupo de estudos para provas finais"});

// =====================================================
// CRIAÇÃO DE CONTEÚDO
// =====================================================
MERGE (c:Conteudo {id_conteudo: "1"})
SET c.nome = "Relatório para avaliação final de base de dados",
c.descricao = "Lorem ipsum dolor sit amet, consectetur adipisci elit...";

MERGE (c:Conteudo {id_conteudo: "2"})
SET c.nome = "Estudos de tecnologia",
c.descricao = "Lorem ipsum dolor sit amet, consectetur adipisci elit...";

MERGE (c:Conteudo {id_conteudo: "3"})
SET c.nome = "Relatório de base de dados relacionais",
c.descricao = "Lorem ipsum dolor sit amet, consectetur adipisci elit...";

MERGE (c:Conteudo {id_conteudo: "4"})
SET c.nome = "Relatório o futuro da tecnologia",
c.descricao = "Lorem ipsum dolor sit amet, consectetur adipisci elit...";

MERGE (c:Conteudo {id_conteudo: "5"})
SET c.nome = "Matemática para TI",
c.descricao = "Lorem ipsum dolor sit amet, consectetur adipisci elit...";

MERGE (c:Conteudo {id_conteudo: "6"})
SET c.nome = "Estudo de Ciber Segurança nas empresas",
c.descricao = "Lorem ipsum dolor sit amet, consectetur adipisci elit...";

MERGE (c:Conteudo {id_conteudo: "7"})
SET c.nome = "Analises forenses de cibersegurança",
c.descricao = "Lorem ipsum dolor sit amet, consectetur adipisci elit...";

// =====================================================
// RELACIONAMENTOS DE AMIZADE
// =====================================================
MATCH (a:Usuario {nome: "João Fernandes"}), (b:Usuario {nome: "Maria Silva"})
CREATE (a)-[:AMIGO_DE]->(b);

MATCH (a:Usuario {nome: "Conceição Santos"}), (b:Usuario {nome: "Paulo Silva"})
CREATE (a)-[:AMIGO_DE]->(b);

MATCH (a:Usuario {nome: "Maria Silva"}), (b:Usuario {nome: "Conceição Santos"})
CREATE (a)-[:AMIGO_DE]->(b);

MATCH (a:Usuario {nome: "Joana Paulo"}), (b:Usuario {nome: "Paulo Silva"})
CREATE (a)-[:AMIGO_DE]->(b);

MATCH (a:Usuario {nome: "Maria Silva"}), (b:Usuario {nome: "Joana Paulo"})
CREATE (a)-[:AMIGO_DE]->(b);

MATCH (a:Usuario {nome: "Paulo Silva"}), (b:Usuario {nome: "João Fernandes"})
CREATE (a)-[:AMIGO_DE]->(b);

// =====================================================
// RELACIONAMENTOS DE PUBLICAÇÃO
// =====================================================
MATCH (a:Usuario {nome: "Conceição Santos"}), (b:Conteudo {nome: "Matemática para TI"})
CREATE (a)-[:PUBLICOU]->(b);

MATCH (a:Usuario {nome: "Paulo Silva"}), (b:Conteudo {nome: "Relatório o futuro da tecnologia"})
CREATE (a)-[:PUBLICOU]->(b);

MATCH (a:Usuario {nome: "Maria Silva"}), (b:Conteudo {nome: "Estudos de tecnologia"})
CREATE (a)-[:PUBLICOU]->(b);

MATCH (a:Usuario {nome: "João Fernandes"}), (b:Conteudo {nome: "Testes de projeto para WebSite"})
CREATE (a)-[:PUBLICOU]->(b);

MATCH (a:Usuario {nome: "Maria Silva"}), (b:Conteudo {nome: "Analises forenses de cibersegurança"})
CREATE (a)-[:PUBLICOU]->(b);

MATCH (a:Usuario {nome: "Conceição Santos"}), (b:Conteudo {nome: "Estudo de Ciber Segurança nas empresas"})
CREATE (a)-[:PUBLICOU]->(b);

// =====================================================
// RELACIONAMENTOS DE INTERAÇÃO COM CONTEÚDO
// =====================================================
MATCH (u:Usuario {id_user_unique: 'maria_silva'}), (c:Conteudo {id_conteudo: '1'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Gostei muito deste conteúdo!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'joanapaulo'}), (c:Conteudo {id_conteudo: '2'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Bom Trabalho!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'paulo_silva'}), (c:Conteudo {id_conteudo: '3'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Bom trabalho, pode inserir mais detalhes!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'joao_fernandes'}), (c:Conteudo {id_conteudo: '4'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Gostei muito deste conteúdo!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'conceicaosantos'}), (c:Conteudo {id_conteudo: '5'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Gostei muito deste conteúdo!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'paulo_silva'}), (c:Conteudo {id_conteudo: '6'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Gostei muito deste conteúdo!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'maria_silva'}), (c:Conteudo {id_conteudo: '7'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Gostei muito deste conteúdo!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'paulo_silva'}), (c:Conteudo {id_conteudo: '1'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Gostei muito deste conteúdo!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'conceicaosantos'}), (c:Conteudo {id_conteudo: '3'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Gostei muito deste conteúdo!', data: date()}]->(c);

MATCH (u:Usuario {id_user_unique: 'joanapaulo'}), (c:Conteudo {id_conteudo: '7'})
CREATE (u)-[:INTERAGE_COM {tipo: 'comentario', mensagem: 'Bom Trabalho!', data: date()}]->(c);

// =====================================================
// RELACIONAMENTOS DE PARTICIPAÇÃO EM GRUPOS
// =====================================================
MATCH (u:Usuario {id_user_unique: 'joanapaulo'}), (g:Grupos {id_nome_grupos: 'Pesquisa de Banco de dados'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);

MATCH (u:Usuario {id_user_unique: 'joanapaulo'}), (g:Grupos {id_nome_grupos: 'comunidade de tecnologia'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);

MATCH (u:Usuario {id_user_unique: 'conceicaosantos'}), (g:Grupos {id_nome_grupos: 'comunidade de tecnologia'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);

MATCH (u:Usuario {id_user_unique: 'paulo_silva'}), (g:Grupos {id_nome_grupos: 'Grupo de estudos para provas finais'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);

MATCH (u:Usuario {id_user_unique: 'maria_silva'}), (g:Grupos {id_nome_grupos: 'Grupo de estudos para provas finais'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);

MATCH (u:Usuario {id_user_unique: 'joao_fernandes'}), (g:Grupos {id_nome_grupos: 'Pesquisa de Banco de dados'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);

MATCH (u:Usuario {id_user_unique: 'joao_fernandes'}), (g:Grupos {id_nome_grupos: 'Grupo de estudos para provas finais'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);

MATCH (u:Usuario {id_user_unique: 'maria_silva'}), (g:Grupos {id_nome_grupos: 'Pesquisa de Banco de dados'})
MERGE (u)-[:PARTICIPA {data: date()}]->(g);
