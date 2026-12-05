class Breed {
  final String id;
  final String name;
  final String altNames;
  final String lifeSpan;
  final String temperament;
  final String origin;
  final String description;
  final String weightMetric;
  final int intelligence;
  final int affectionLevel;
  final int energyLevel;
  final int adaptability;

  const Breed({
    required this.id,
    required this.name,
    required this.altNames,
    required this.lifeSpan,
    required this.temperament,
    required this.origin,
    required this.description,
    required this.weightMetric,
    required this.intelligence,
    required this.affectionLevel,
    required this.energyLevel,
    required this.adaptability,
  });

  List<String> get temperamentList => temperament
      .split(',')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  factory Breed.fromJson(Map<String, dynamic> json) {
    final weight = json['weight'] as Map<String, dynamic>?;
    int level(String key) => (json[key] as num?)?.toInt() ?? 0;

    return Breed(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Unknown breed',
      altNames: json['alt_names'] as String? ?? '',
      lifeSpan: json['life_span'] as String? ?? '',
      temperament: json['temperament'] as String? ?? '',
      origin: json['origin'] as String? ?? '',
      description: json['description'] as String? ?? '',
      weightMetric: weight?['metric'] as String? ?? '',
      intelligence: level('intelligence'),
      affectionLevel: level('affection_level'),
      energyLevel: level('energy_level'),
      adaptability: level('adaptability'),
    );
  }
}
