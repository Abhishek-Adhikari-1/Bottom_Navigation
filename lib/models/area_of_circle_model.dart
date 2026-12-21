class AreaOfCircleModel {
  final double radius;

  const AreaOfCircleModel({required this.radius});

  double calculate() => 22 / 7 * radius * radius;
}
