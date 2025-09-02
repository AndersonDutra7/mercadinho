class Catalog {
  final String id;
  final String name;
  final String icon;

  Catalog({required this.id, required this.name, required this.icon});

  factory Catalog.fromMap(Map<String, dynamic> data, String id) {
    return Catalog(
      id: id,
      name: data['name'] ??
          'Desconhecido', // Use um valor padrão caso o campo não exista
      icon: data['icon'] ?? '', // Use uma string vazia caso o campo não exista
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'icon': icon,
    };
  }
}
