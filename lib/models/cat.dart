import 'breed.dart';

class Cat {
  final String id;
  final String imageUrl;
  final Breed breed;

  const Cat({required this.id, required this.imageUrl, required this.breed});

  factory Cat.fromJson(Map<String, dynamic> json) {
    final raw = json['breeds'];
    final breeds = raw is List
        ? raw.whereType<Map<String, dynamic>>().map(Breed.fromJson).toList()
        : <Breed>[];

    if (breeds.isEmpty) {
      throw FormatException('Cat ${json['id']} has no breed data');
    }

    return Cat(
      id: json['id'] as String? ?? '',
      imageUrl: json['url'] as String? ?? '',
      breed: breeds.first,
    );
  }
}
