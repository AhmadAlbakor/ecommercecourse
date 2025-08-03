//مالو لزوم
class Favorite {
  final int id; 
  final String userId;
  final int modelId;

  Favorite({required this.id, required this.userId, required this.modelId});

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
    id: json['id'], 
    userId: json['user_id'],
    modelId: json['model_id'],
  );
}
