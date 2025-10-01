---ALUNOS:
-- João Vitor Teles Bonardi RA:194341
-- Rafael Roela Barbosa RA: 194578
 --Otávio Simões Santana
  -- Victor Hoffman 
-- =============================================
-- ETAPA 1: CRIAÇÃO DO BANCO DE DADOS
-- =============================================
CREATE DATABASE IF NOT EXISTS biblioteca;
USE biblioteca;

-- =============================================
-- ETAPA 2: CRIAÇÃO DAS TABELAS
-- =============================================

-- Tabela de Autores
CREATE TABLE author (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL
);

-- Tabela de Categorias
CREATE TABLE category (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE
);

-- Tabela de Alunos
CREATE TABLE student (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);

-- Tabela de Livros
-- A chave estrangeira para 'author' usa ON DELETE CASCADE,
-- o que significa que se um autor for deletado, todos os seus livros também serão.
CREATE TABLE book (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    ano_publicacao INT,
    autor_id INT,
    categoria_id INT,
    FOREIGN KEY (autor_id) REFERENCES author(id) ON DELETE CASCADE,
    FOREIGN KEY (categoria_id) REFERENCES category(id)
);

-- Tabela de Empréstimos (Relacionamento N:M entre Livros e Alunos)
-- A chave estrangeira para 'book' usa ON DELETE CASCADE.
-- Se um livro for deletado, seus registros de empréstimo também serão.
CREATE TABLE loan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    student_id INT,
    data_retirada DATE NOT NULL,
    data_prevista DATE NOT NULL,
    data_devolucao DATE, -- Pode ser nulo se o livro ainda não foi devolvido
    FOREIGN KEY (book_id) REFERENCES book(id) ON DELETE CASCADE,
    FOREIGN KEY (student_id) REFERENCES student(id)
);

-- =============================================
-- ETAPA 3: INSERÇÃO DE DADOS
-- =============================================

-- Inserindo 10 Autores
INSERT INTO author (nome) VALUES
('Machado de Assis'), ('J.K. Rowling'), ('George Orwell'),
('J.R.R. Tolkien'), ('Agatha Christie'), ('Isaac Asimov'),
('Clarice Lispector'), ('Yuval Noah Harari'), ('Stephen King'),
('Gabriel García Márquez');

-- Inserindo 5 Categorias
INSERT INTO category (nome) VALUES
('Romance'), ('Fantasia'), ('Distopia'), ('Ficção Científica'), ('Mistério');

-- Inserindo 30 Livros
INSERT INTO book (titulo, ano_publicacao, autor_id, categoria_id) VALUES
('Dom Casmurro', 1899, 1, 1), ('Memórias Póstumas de Brás Cubas', 1881, 1, 1),
('Harry Potter e a Pedra Filosofal', 1997, 2, 2), ('Harry Potter e a Câmara Secreta', 1998, 2, 2),
('1984', 1949, 3, 3), ('A Revolução dos Bichos', 1945, 3, 3),
('O Senhor dos Anéis: A Sociedade do Anel', 1954, 4, 2), ('O Hobbit', 1937, 4, 2),
('O Assassinato no Expresso do Oriente', 1934, 5, 5), ('Morte no Nilo', 1937, 5, 5),
('Eu, Robô', 1950, 6, 4), ('Fundação', 1951, 6, 4),
('A Hora da Estrela', 1977, 7, 1), ('Laços de Família', 1960, 7, 1),
('Sapiens: Uma Breve História da Humanidade', 2011, 8, 3),
('Homo Deus: Uma Breve História do Amanhã', 2015, 8, 3),
('O Iluminado', 1977, 9, 5), ('It: A Coisa', 1986, 9, 5),
('Cem Anos de Solidão', 1967, 10, 1), ('O Amor nos Tempos do Cólera', 1985, 10, 1),
('Quincas Borba', 1891, 1, 1),
('Harry Potter e o Prisioneiro de Azkaban', 1999, 2, 2),
('O Silmarillion', 1977, 4, 2),
('O Misterioso Caso de Styles', 1920, 5, 5),
('O Fim da Eternidade', 1955, 6, 4),
('A Paixão segundo G.H.', 1964, 7, 1),
('21 Lições para o Século 21', 2018, 8, 3),
('Carrie, a Estranha', 1974, 9, 5),
('Crônica de uma Morte Anunciada', 1981, 10, 1),
('O Alienista', 1882, 1, 1);

-- Inserindo 30 Alunos
INSERT INTO student (nome, email) VALUES
('Ana Silva', 'ana.silva@email.com'), ('Bruno Costa', 'bruno.costa@email.com'),
('Carla Dias', 'carla.dias@email.com'), ('Daniel Martins', 'daniel.martins@email.com'),
('Eduarda Ferreira', 'eduarda.ferreira@email.com'), ('Felipe Almeida', 'felipe.almeida@email.com'),
('Gabriela Lima', 'gabriela.lima@email.com'), ('Heitor Souza', 'heitor.souza@email.com'),
('Isabela Santos', 'isabela.santos@email.com'), ('João Oliveira', 'joao.oliveira@email.com'),
('Larissa Pereira', 'larissa.pereira@email.com'), ('Marcos Rodrigues', 'marcos.rodrigues@email.com'),
('Natália Ribeiro', 'natalia.ribeiro@email.com'), ('Otávio Gomes', 'otavio.gomes@email.com'),
('Patrícia Barbosa', 'patricia.barbosa@email.com'), ('Rafael Castro', 'rafael.castro@email.com'),
('Sofia Azevedo', 'sofia.azevedo@email.com'), ('Thiago Vieira', 'thiago.vieira@email.com'),
('Beatriz Andrade', 'beatriz.andrade@email.com'), ('Caio Rocha', 'caio.rocha@email.com'),
('Yasmin Fernandes', 'yasmin.fernandes@email.com'), ('Lucas Moreira', 'lucas.moreira@email.com'),
('Júlia Nogueira', 'julia.nogueira@email.com'), ('Pedro Henrique', 'pedro.henrique@email.com'),
('Manuela Pinto', 'manuela.pinto@email.com'), ('Guilherme Teixeira', 'guilherme.teixeira@email.com'),
('Laura Ramos', 'laura.ramos@email.com'), ('Vinícius Carvalho', 'vinicius.carvalho@email.com'),
('Valentina Correia', 'valentina.correia@email.com'), ('Davi Mendes', 'davi.mendes@email.com');

-- Inserindo 20 Empréstimos (alguns atrasados)
INSERT INTO loan (book_id, student_id, data_retirada, data_prevista, data_devolucao) VALUES
(1, 1, '2025-08-01', '2025-08-15', '2025-08-14'), -- Em dia
(3, 2, '2025-08-02', '2025-08-16', '2025-08-18'), -- Atrasado
(5, 3, '2025-08-05', '2025-08-19', NULL),       -- Em andamento
(7, 4, '2025-08-10', '2025-08-24', '2025-08-24'), -- Em dia
(9, 5, '2025-08-11', '2025-08-25', '2025-08-29'), -- Atrasado
(11, 6, '2025-09-01', '2025-09-15', NULL),      -- Em andamento
(13, 7, '2025-09-03', '2025-09-17', '2025-09-16'), -- Em dia
(15, 8, '2025-09-05', '2025-09-19', '2025-09-22'), -- Atrasado
(17, 9, '2025-09-10', '2025-09-24', NULL),      -- Em andamento
(19, 10, '2025-09-12', '2025-09-26', '2025-09-25'), -- Em dia
(2, 11, '2025-09-15', '2025-09-29', '2025-10-02'), -- Atrasado
(4, 12, '2025-09-16', '2025-09-30', NULL),      -- Em andamento
(6, 13, '2025-08-20', '2025-09-03', '2025-09-03'), -- Em dia
(8, 14, '2025-08-21', '2025-09-04', '2025-09-08'), -- Atrasado
(10, 15, '2025-08-25', '2025-09-08', NULL),     -- Em andamento
(12, 16, '2025-09-01', '2025-09-15', '2025-09-14'), -- Em dia
(14, 17, '2025-09-02', '2025-09-16', '2025-09-20'), -- Atrasado
(16, 18, '2025-09-05', '2025-09-19', NULL),     -- Em andamento
(18, 19, '2025-09-08', '2025-09-22', '2025-09-21'), -- Em dia
(20, 20, '2025-09-10', '2025-09-24', '2025-09-28'); -- Atrasado


-- =============================================
-- ETAPA 4: CONSULTAS
-- =============================================

-- 4.1: Liste todos os livros com seus autores e categorias.
SELECT
    b.titulo AS "Título do Livro",
    a.nome AS "Autor",
    c.nome AS "Categoria"
FROM book b
JOIN author a ON b.autor_id = a.id
JOIN category c ON b.categoria_id = c.id;

-- 4.2: Liste os empréstimos mostrando: aluno, título do livro e datas.
SELECT
    s.nome AS "Aluno",
    b.titulo AS "Título do Livro",
    l.data_retirada,
    l.data_prevista,
    l.data_devolucao
FROM loan l
JOIN student s ON l.student_id = s.id
JOIN book b ON l.book_id = b.id;

-- 4.3: Liste apenas os empréstimos atrasados.
SELECT
    s.nome AS "Aluno",
    b.titulo AS "Título do Livro",
    l.data_prevista,
    l.data_devolucao
FROM loan l
JOIN student s ON l.student_id = s.id
JOIN book b ON l.book_id = b.id
WHERE l.data_devolucao > l.data_prevista;

-- 4.4: Mostre os autores que têm mais de um livro na biblioteca.
SELECT
    a.nome AS "Autor",
    COUNT(b.id) AS "Quantidade de Livros"
FROM author a
JOIN book b ON a.id = b.autor_id
GROUP BY a.nome
HAVING COUNT(b.id) > 1;


-- =============================================
-- ETAPA 5: ATUALIZAÇÕES E EXCLUSÕES
-- =============================================

-- 5.1: Atualize a categoria de um livro (ex: de "Romance" para "Clássico").
-- Primeiro, vamos adicionar a categoria "Clássico" se ela não existir.
INSERT IGNORE INTO category (nome) VALUES ('Clássico');
-- Agora, atualizamos o livro 'Dom Casmurro'
UPDATE book
SET categoria_id = (SELECT id FROM category WHERE nome = 'Clássico')
WHERE titulo = 'Dom Casmurro';

-- 5.2: Altere o e-mail de um aluno.
UPDATE student
SET email = 'ana.silva.nova@email.com'
WHERE nome = 'Ana Silva';

-- 5.3: Exclua um autor e observe o que acontece com seus livros.
-- Ao deletar o autor 'George Orwell', os livros '1984' e 'A Revolução dos Bichos'
-- também serão removidos da tabela 'book' por causa do ON DELETE CASCADE.
-- Consequentemente, os empréstimos relacionados a esses livros também serão removidos.
DELETE FROM author WHERE nome = 'George Orwell';

-- Verificando que os livros do autor foram removidos:
SELECT * FROM book WHERE autor_id = 3; -- Deve retornar um conjunto vazio.


-- =============================================
-- ETAPA 6: DESAFIO EXTRA
-- =============================================

-- 6.1: Crie uma VIEW chamada vw_loans.
-- Esta VIEW mostra o título do livro, o nome do aluno, a data prevista
-- e um status calculado ('Atrasado' ou 'Em dia').
CREATE OR REPLACE VIEW vw_loans AS
SELECT
    b.titulo AS "Título do Livro",
    s.nome AS "Aluno",
    l.data_prevista,
    CASE
        WHEN l.data_devolucao IS NULL AND CURDATE() > l.data_prevista THEN 'Atrasado (Não devolvido)'
        WHEN l.data_devolucao > l.data_prevista THEN 'Atrasado (Devolvido)'
        WHEN l.data_devolucao IS NOT NULL THEN 'Em dia (Devolvido)'
        ELSE 'Em dia (Em andamento)'
    END AS "Status"
FROM loan l
JOIN book b ON l.book_id = b.id
JOIN student s ON l.student_id = s.id;

-- Consultando a VIEW
SELECT * FROM vw_loans;

-- 6.2: Crie uma consulta que mostre a quantidade de livros emprestados por categoria.
SELECT
    c.nome AS "Categoria",
    COUNT(l.id) AS "Quantidade de Empréstimos"
FROM loan l
JOIN book b ON l.book_id = b.id
JOIN category c ON b.categoria_id = c.id
GROUP BY c.nome
ORDER BY COUNT(l.id) DESC;
