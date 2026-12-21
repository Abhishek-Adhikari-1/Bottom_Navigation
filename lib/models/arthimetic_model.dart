enum ArithmeticOperation {
  add,
  subtract,
  multiply,
  divide,
}

class ArthimeticModel {
  final double firstNumber;
  final double secondNumber;

  ArthimeticModel({
    required this.firstNumber,
    required this.secondNumber,
  });

  double add() => firstNumber + secondNumber;

  double subtract() => firstNumber - secondNumber;

  double multiply() => firstNumber * secondNumber;

  double? divide() {
    if (secondNumber == 0) {
      return null;
    }
    return firstNumber / secondNumber;
  }

  double? calculate({
    required ArithmeticOperation operation,
  }) {
    switch (operation) {
      case ArithmeticOperation.add:
        return add();
      case ArithmeticOperation.subtract:
        return subtract();
      case ArithmeticOperation.multiply:
        return multiply();
      case ArithmeticOperation.divide:
        return divide();
    }
  }
}
