import 'package:flutter/material.dart';
import 'package:item_search_app/models/catalog.dart';
import 'package:item_search_app/screens/product_page.dart';
import 'package:item_search_app/services/firebase_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Catalog> catalogs = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    // Carregar os catálogos ao iniciar
    _loadCatalogs();
  }

  // Método para carregar os catálogos do Firebase
  void _loadCatalogs() async {
    try {
      final firebaseService = FirebaseService();
      final catalogList = await firebaseService.getCatalogs();

      print('Catálogos carregados: ${catalogList.length}');
      for (var catalog in catalogList) {
        print('Nome: ${catalog.name}, Ícone: ${catalog.icon}');
      }

      print('Catálogos carregados: $catalogList'); // Log para depuração
      setState(() {
        catalogs = catalogList;
        isLoading = false; // Mudando o estado para finalizar o carregamento
      });
    } catch (e) {
      print('Erro ao carregar catálogos: $e'); // Log para depuração
      setState(() {
        isLoading = false;
        errorMessage = 'Erro ao carregar catálogos: $e';
      });
    }
  }

  // Método para navegar para a página de produtos do catálogo
  void _navigateToProducts(String catalogId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductPage(
            catalogId: catalogId), // Passa o ID do catálogo para a ProductPage
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogos'),
      ),
      body: isLoading
          ? const Center(
              child:
                  CircularProgressIndicator()) // Exibe um indicador de carregamento enquanto os catálogos não são carregados
          : errorMessage != null
              ? Center(
                  child: Text(
                      errorMessage!)) // Exibe a mensagem de erro se houver falha
              : GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Número de colunas do grid
                    crossAxisSpacing:
                        10.0, // Espaçamento horizontal entre os cards
                    mainAxisSpacing:
                        10.0, // Espaçamento vertical entre os cards
                    childAspectRatio: 0.8, // Ajusta o tamanho do card
                  ),
                  itemCount: catalogs.length,
                  itemBuilder: (context, index) {
                    final catalog = catalogs[index];
                    return GestureDetector(
                      onTap: () => _navigateToProducts(catalog.id),
                      child: Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.network(
                              catalog.icon,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover, // Ajuste da imagem
                            ),
                            const SizedBox(height: 8),
                            Text(
                              catalog.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Funcionalidade para adicionar um novo catálogo
          // Você pode implementar um formulário para adicionar catálogos
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
