class Product {
  final String id; // Alterado para String
  final String name;
  final String description;
  final double price;
  final String? image;
  final String catalogId; // Tipo String para ser compatível com o Firestore
  final String? barcode;

  Product({
    required this.id, // Tornamos obrigatório o 'id' ser passado
    required this.name,
    required this.description,
    required this.price,
    this.image,
    required this.catalogId,
    this.barcode,
  });

  // Converte o Product para um mapa, para inserção no banco de dados
  Map<String, dynamic> toMap() {
    return {
      'id': id, // Adicionamos 'id' ao mapa para salvar no Firestore
      'name': name,
      'description': description,
      'price': price,
      'image': image,
      'catalogId': catalogId,
      'barcode': barcode,
    };
  }

  // Converte um mapa para um objeto Product
  factory Product.fromMap(Map<String, dynamic> map, String id) {
    return Product(
      id: id, // Agora o ID vem como parâmetro
      name: map['name'],
      description: map['description'],
      price: map['price'],
      image: map['image'],
      catalogId: map['catalogId'],
      barcode: map['barcode'],
    );
  }
}
