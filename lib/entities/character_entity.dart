class CharacterEntity {
  final int id;
  final String name;
  final String status;
  final String image;

  CharacterEntity({
    required this.id,
    required this.name,
    required this.status,
    required this.image,
  });

  factory CharacterEntity.fromJson(Map<String, dynamic> json) {
    return CharacterEntity(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      image: json['image'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'status': status,
      'image': image,
    };
  }
}