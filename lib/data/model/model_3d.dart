class Model3D {
  final int id; // هنا التغيير
  final String name;
  final String thumbnailUrl;
  final String modelUrl;
  final String description;
  final dynamic price;
  final String category;

  Model3D({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
    required this.modelUrl,
    required this.description,
    required this.price,
    required this.category,
  });

  factory Model3D.fromJson(Map<String, dynamic> json) => Model3D(
    id: json['id'], // الآن هو int
    name: json['name'],
    thumbnailUrl: json['thumbnail_url'],
    modelUrl: json['model_url'],
    description: json['description'],
    price: json['price'],
    category: json['category'],
  );
}
