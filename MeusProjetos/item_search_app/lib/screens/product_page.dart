import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:item_search_app/models/product.dart'; // Modelo para os produtos

class ProductPage extends StatefulWidget {
  final String catalogId; // Alterado para String, conforme a alteração anterior

  const ProductPage({super.key, required this.catalogId});

  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  // Lista de produtos para o catálogo atual
  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    // Carregar os produtos do Firebase
    _loadProducts();
  }

  // Método para carregar os produtos do Firestore
  void _loadProducts() async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('products') // Nome da coleção no Firebase
        .where('catalogId',
            isEqualTo: widget.catalogId) // Filtra pelo catalogId
        .get();

    setState(() {
      products = querySnapshot.docs.map((doc) {
        // Passamos o doc.id para o Product.fromMap
        return Product.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Produtos'),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product.name),
            subtitle: Text(product.description ?? 'Sem descrição'),
            leading: const Icon(Icons.inventory),
            trailing: Text('R\$ ${product.price.toStringAsFixed(2)}'),
          );
        },
      ),
    );
  }
}
