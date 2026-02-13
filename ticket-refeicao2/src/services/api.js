import axios from 'axios';

// Cole aqui o link gerado pelo Cloudflare (sem a barra no final)
const BASE_URL = 'https://routines-fish-brave-diary.trycloudflare.com';

const api = axios.create({
  baseURL: BASE_URL,
});

// Buscar todos os alunos
export const getStudents = async () => {
  try {
    const response = await api.get('/students'); // Certifique-se que a rota é essa no backend
    return response.data;
  } catch (error) {
    console.error('Erro ao buscar alunos:', error);
    return []; // Retorna array vazio para o app não travar
  }
};

// Buscar tickets
export const getTickets = async () => {
  try {
    const response = await api.get('/tickets');
    return response.data;
  } catch (error) {
    console.error('Erro ao buscar tickets:', error);
    return [];
  }
};

// Função de login
export const loginRequest = async (email, password) => {
  try {
    const response = await api.post('/login', {
      email,
      password,
    });
    return response.data;
    // Esperado : {user: {...} token: "abc123"}
  } catch (error) {
    console.error('Erro no login:', error);
    throw error;
  }
};

export default api;
