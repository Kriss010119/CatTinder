import 'package:flutter/foundation.dart';

@immutable
class PawSpec {
  final double x;
  final double y;
  final double size;

  const PawSpec({required this.x, required this.y, required this.size});

  static const List<PawSpec> defaultSet = <PawSpec>[
    PawSpec(x: 0.55, y: 0.07, size: 46),
    PawSpec(x: 0.18, y: 0.15, size: 38),
    PawSpec(x: 0.80, y: 0.24, size: 42),
    PawSpec(x: 0.08, y: 0.34, size: 46),
    PawSpec(x: 0.54, y: 0.38, size: 34),
    PawSpec(x: 0.82, y: 0.44, size: 48),
    PawSpec(x: 0.32, y: 0.48, size: 28),
  ];
}
