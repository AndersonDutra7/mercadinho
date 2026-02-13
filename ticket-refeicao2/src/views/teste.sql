-- 1. Cria o Banco de Dados
DROP DATABASE IF EXISTS escola_db; -- Garante que limpa o antigo se existir
CREATE DATABASE escola_db;

-- ⚠️ CONECTE-SE AO BANCO 'escola_db' AGORA!

-- 2. Tabela de Alunos (Usuários do App)
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    registration VARCHAR(20) UNIQUE NOT NULL, -- Matrícula escolar
    email VARCHAR(100),
    password VARCHAR(100) DEFAULT '123456'
);

-- 3. Tabela de Tickets (Fichas de Merenda)
CREATE TABLE tickets (
    id SERIAL PRIMARY KEY,
    student_id INTEGER REFERENCES students(id),
    status VARCHAR(20) DEFAULT 'VALIDO', -- VALIDO, USADO
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- Data de emissão
);

-- 4. Inserindo Dados
-- Alunos
INSERT INTO students (name, registration, email) VALUES 
('Carlos Silva', '2024001', 'carlos@escola.com'),
('Ana Julia', '2024002', 'ana@escola.com'),
('Roberto Almeida', '2024003', 'beto@escola.com');

-- Tickets (Simulando: Carlos tem um ticket pra hoje, Ana já comeu)
INSERT INTO tickets (student_id, status) VALUES 
(1, 'VALIDO'), 
(2, 'USADO');