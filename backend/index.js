// Importa o Express para criar o servidor
const express = require("express");
// Importa o CORS para permitir requisições de outras origens (como o front React)
const cors = require("cors");

const app = express(); // Cria a aplicação Express
const PORT = 5000; // Define a porta em que o servidor vai rodar

// Middlewares
app.use(cors()); // Habilita o CORS
app.use(express.json()); // Permite que o servidor receba dados em JSON

// "Banco de dados" em memória
let products = []; // Array que vai armazenar os produtos temporariamente
let nextId = 1; // ID incremental para cada produto

// ======================== ROTAS ========================

// Rota GET para listar todos os produtos
app.get("/api/products", (req, res) => {
  res.json(products); // Retorna o array de produtos em JSON
});

// Rota POST para adicionar um novo produto
app.post("/api/products", (req, res) => {
  const { name, price } = req.body; // Recebe nome e preço do corpo da requisição
  const newProduct = { id: nextId++, name, price }; // Cria um novo objeto produto com ID único
  products.push(newProduct); // Adiciona ao array de produtos
  res.status(201).json(newProduct); // Retorna o produto criado com status 201 (Criado)
});

// Rota PUT para atualizar um produto existente
app.put("/api/products/:id", (req, res) => {
  const { id } = req.params; // Pega o ID do produto da URL
  const { name, price } = req.body; // Pega os novos dados do corpo da requisição
  const product = products.find((p) => p.id == id); // Procura o produto pelo ID

  if (!product)
    // Se não encontrar, retorna erro 404
    return res.status(404).json({ error: "Produto não encontrado" });

  product.name = name; // Atualiza o nome
  product.price = price; // Atualiza o preço
  res.json(product); // Retorna o produto atualizado
});

// Rota DELETE para remover um produto
app.delete("/api/products/:id", (req, res) => {
  const { id } = req.params; // Pega o ID do produto da URL
  products = products.filter((p) => p.id != id); // Remove o produto do array
  res.status(204).send(); // Retorna 204 (sem conteúdo) para indicar sucesso
});

// ===================== START DO SERVIDOR =====================
app.listen(PORT, () => {
  console.log(`Servidor rodando em http://localhost:${PORT}`); // Mensagem de confirmação
});
