import React, { useEffect, useState } from "react"; // Importa React e hooks useState e useEffect
import axios from "axios"; // Importa Axios para fazer requisições HTTP

// Componente que exibe a lista de produtos
function ListaDeProdutos({ aoEditar, atualizar }) {
  // useState cria o estado local para armazenar os produtos
  const [produtos, setProdutos] = useState([]);

  // Função para buscar todos os produtos na API
  const buscarProdutos = async () => {
    const resposta = await axios.get("http://localhost:5000/api/products"); // Requisição GET
    setProdutos(resposta.data); // Atualiza o estado com os produtos recebidos
  };

  // Função para excluir um produto da lista
  const excluirProduto = async (id) => {
    await axios.delete(`http://localhost:5000/api/products/${id}`); // Requisição DELETE
    buscarProdutos(); // Atualiza a lista após excluir para refletir a mudança
  };

  // useEffect é executado quando o componente é montado
  // ou quando a variável "atualizar" muda
  useEffect(() => {
    buscarProdutos(); // Chama a função para buscar produtos ao carregar
  }, [atualizar]); // Dependência "atualizar" garante que a lista atualize quando o estado muda

  return (
    <div>
      <h2>Lista de Produtos</h2>
      <ul>
        {/* Percorre todos os produtos e cria um <li> para cada */}
        {produtos.map((produto) => (
          <li key={produto.id}>
            {produto.name} - R$ {produto.price}{" "}
            {/* Exibe nome e preço do produto */}
            <div className="botoes">
              {/* Botão que chama a função aoEditar passada pelo componente pai */}
              <button onClick={() => aoEditar(produto)}>Editar</button>
              {/* Botão que chama a função excluirProduto com o id do produto */}
              <button onClick={() => excluirProduto(produto.id)}>
                Excluir
              </button>
            </div>
          </li>
        ))}
      </ul>
    </div>
  );
}

export default ListaDeProdutos; // Exporta o componente para uso em outros arquivos
