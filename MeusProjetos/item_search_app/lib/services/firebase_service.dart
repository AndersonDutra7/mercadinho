import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:item_search_app/models/catalog.dart';
import 'package:item_search_app/models/product.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Carregar todos os catálogos do Firebase
  Future<List<Catalog>> getCatalogs() async {
    try {
      final snapshot = await _db.collection('catalogs').get();

      if (snapshot.docs.isEmpty) {
        print('Nenhum catálogo encontrado.');
        return [];
      }

      return snapshot.docs
          .map((doc) => Catalog.fromMap(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print('Erro ao carregar catálogos: $e');
      rethrow; // Repassa o erro para quem chamar
    }
  }

  // Carregar produtos de um catálogo específico
  Future<List<Product>> getProductsByCatalog(String catalogId) async {
    final snapshot = await _db
        .collection('products')
        .where('catalogId',
            isEqualTo:
                catalogId) // Certifique-se de que o campo no Firestore seja 'catalogId'
        .get();

    return snapshot.docs
        .map((doc) => Product.fromMap(
            doc.data(), doc.id)) // Assumindo que o Product tem um ID
        .toList();
  }

  // Inserir um novo catálogo
  Future<void> addCatalog(Catalog catalog) async {
    await _db.collection('catalogs').add(catalog.toMap());
  }

  // Inserir um novo produto
  Future<void> addProduct(Product product) async {
    await _db.collection('products').add(product.toMap());
  }

  // Atualizar um catálogo
  Future<void> updateCatalog(Catalog catalog) async {
    await _db.collection('catalogs').doc(catalog.id).update(catalog.toMap());
  }

  // Atualizar um produto
  Future<void> updateProduct(Product product) async {
    await _db.collection('products').doc(product.id).update(product.toMap());
  }

  // Excluir um catálogo
  Future<void> deleteCatalog(String catalogId) async {
    await _db.collection('catalogs').doc(catalogId).delete();
  }

  // Excluir um produto
  Future<void> deleteProduct(String productId) async {
    await _db.collection('products').doc(productId).delete();
  }
}
