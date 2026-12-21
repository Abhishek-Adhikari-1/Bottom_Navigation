class SimpleInterestModel {
  final double principle;
  final double rate;
  final double time;

  const SimpleInterestModel({
    required this.principle,
    required this.rate,
    required this.time,
  });

  double calculate() => principle * rate * time / 100;
}