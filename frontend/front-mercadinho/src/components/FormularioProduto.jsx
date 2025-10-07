import React, { useState, useEffect } from "react"; // Importa o React e os hooks de estado e efeito
import axios from "axios"; // Importa o Axios para fazer requisições HTTP

// Componente de formulário para adicionar ou editar produtos
function FormularioProduto({ produtoParaEditar, aoSalvar }) {
  // useState cria os estados locais para controlar os valores do formulário
  const [nome, setNome] = useState(""); // Estado para o nome do produto
  const [preco, setPreco] = useState(""); // Estado para o preço do produto

  // useEffect executa quando o produtoParaEditar muda
  // Serve para preencher os campos caso estejamos editando um produto existente
  useEffect(() => {
    if (produtoParaEditar) {
      setNome(produtoParaEditar.name); // Preenche o campo nome
      setPreco(produtoParaEditar.price); // Preenche o campo preço
    }
  }, [produtoParaEditar]); // Dispara apenas quando produtoParaEditar muda

  // Função chamada quando o formulário é enviado
  const aoEnviar = async (e) => {
    e.preventDefault(); // Impede que a página seja recarregada

    // 🔍 Validação dos campos antes de enviar
    // Se algum campo estiver vazio, mostra alerta e interrompe a função
    if (!nome || !preco) {
      alert("Preencha todos os campos!");
      return;
    }

    // Verifica se estamos editando ou criando um novo produto
    if (produtoParaEditar) {
      // Atualiza produto existente via requisição PUT
      await axios.put(
        `http://localhost:5000/api/products/${produtoParaEditar.id}`,
        { name: nome, price: preco }
      );
    } else {
      // Cria um novo produto via requisição POST
      await axios.post("http://localhost:5000/api/products", {
        name: nome,
        price: preco,
      });
    }

    // Limpa os campos do formulário após salvar
    setNome("");
    setPreco("");

    // Chama a função do componente pai para atualizar a lista de produtos
    aoSalvar();
  };

  return (
    // Formulário que chama a função aoEnviar quando enviado
    <form onSubmit={aoEnviar}>
      {/* Campo para o nome do produto */}
      <input
        placeholder="Nome do produto"
        value={nome}
        onChange={(e) => setNome(e.target.value)} // Atualiza o estado ao digitar
      />
      {/* Campo para o preço do produto */}
      <input
        placeholder="Preço"
        value={preco}
        onChange={(e) => setPreco(e.target.value)} // Atualiza o estado ao digitar
      />
      {/* Botão que muda o texto dependendo se estamos editando ou adicionando */}
      <button type="submit">
        {produtoParaEditar ? "Atualizar" : "Adicionar"}
      </button>
    </form>
  );
}

export default FormularioProduto; // Exporta o componente para uso em outros arquivos
