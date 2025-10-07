import React, { useState } from "react"; // Importa React e o hook useState
import ListaDeProdutos from "./components/ListaDeProdutos.jsx"; // Importa o componente de lista
import FormularioProduto from "./components/FormularioProduto.jsx"; // Importa o formulário de produtos
import "./App.css"; // Importa o arquivo de estilos da aplicação

// Componente principal da aplicação
function App() {
  // Estado que guarda o produto que está sendo editado
  const [produtoEmEdicao, setProdutoEmEdicao] = useState(null);

  // Estado usado para forçar a atualização da lista de produtos
  const [atualizar, setAtualizar] = useState(false);

  // Função chamada após salvar um produto (novo ou editado)
  const aoSalvar = () => {
    setProdutoEmEdicao(null); // Limpa o produto em edição
    setAtualizar(!atualizar); // Alterna o estado para disparar o useEffect da lista
  };

  return (
    <div>
      {/* Título da aplicação */}
      <h1>Mercadinho do Seu Zé</h1>

      {/* Formulário de produtos */}
      <FormularioProduto
        produtoParaEditar={produtoEmEdicao} // Passa o produto que está sendo editado
        aoSalvar={aoSalvar} // Passa a função que será chamada após salvar
      />

      {/* Lista de produtos */}
      <ListaDeProdutos
        aoEditar={(produto) => setProdutoEmEdicao(produto)} // Passa a função que define o produto em edição
        atualizar={atualizar} // Passa o estado que força atualização da lista
      />
    </div>
  );
}

export default App; // Exporta o componente principal
