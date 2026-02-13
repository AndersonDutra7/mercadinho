const express = require('express');
const cors = require('cors');
const { Pool } = require('pg');

const app = express();
app.use(express.json());
app.use(cors());

// --- CONFIGURAÇÃO DO BANCO ---
// ⚠️ ALUNO: SUA SENHA VAI AQUI
const pool = new Pool({
  user: 'postgres',
  host: 'localhost',
  database: 'escola_db',
  password: 'admin', // <--- MUDAR SENHA
  port: 5432,
});

// --- ROTAS ---

// Teste
app.get('/', (req, res) => {
  res.send('API da Cantina Escolar rodando! 🌭');
});

// 1. Listar Alunos (Para o Admin ver quem está cadastrado)
app.get('/students', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM students');
    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Erro ao buscar alunos' });
  }
});

// 2. Listar Tickets (Para o Admin controlar quantos comeram hoje)
app.get('/tickets', async (req, res) => {
  try {
    // Trazemos o ticket JUNTANDO com o nome do aluno (SQL Join simples)
    // Se acharem complexo, use apenas 'SELECT * FROM tickets'
    const query = `
      SELECT tickets.id, tickets.status, tickets.created_at, students.name 
      FROM tickets 
      JOIN students ON tickets.student_id = students.id
    `;
    const result = await pool.query(query);
    res.json(result.rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Erro ao buscar tickets' });
  }
});

const PORT = 3000;
app.listen(PORT, () => {
  console.log(`🔥 API Cantina rodando na porta ${PORT}`);
});