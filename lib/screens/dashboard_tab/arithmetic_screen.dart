import "package:material_ui/material_ui.dart";
import "package:classwork_3/models/arthimetic_model.dart";
import "package:classwork_3/utils/validators.dart";
import "package:classwork_3/widgets/my_button_widget.dart";
import "package:classwork_3/widgets/my_text_form_field_widget.dart";

class ArithmeticScreen extends StatelessWidget {
  const ArithmeticScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arithmetic Screen"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: _MyArithmeticForm(),
        ),
      ),
    );
  }
}

class _MyArithmeticForm extends StatefulWidget {
  @override
  State<_MyArithmeticForm> createState() => _MyArithmeticFormState();
}

class _MyArithmeticFormState extends State<_MyArithmeticForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _firstNumberController = TextEditingController();
  final TextEditingController _secondNumberController = TextEditingController();

  double result = 0;

  void _calculate(ArithmeticOperation operation) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final ArthimeticModel arithmeticModel = ArthimeticModel(
      firstNumber: double.parse(_firstNumberController.text),
      secondNumber: double.parse(_secondNumberController.text),
    );

    final calculationResult = arithmeticModel.calculate(operation: operation);

    if (calculationResult == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cannot divide by zero")),
      );
      return;
    }

    setState(() => result = calculationResult);
  }

  @override
  void dispose() {
    _firstNumberController.dispose();
    _secondNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        spacing: 20,
        children: [
          MyTextFormFieldWidget(
            controller: _firstNumberController,
            labelText: "First Number",
            keyboardType: TextInputType.number,
            validator: compose([requiredText(), validNumber()]),
          ),

          MyTextFormFieldWidget(
            controller: _secondNumberController,
            labelText: "Second Number",
            keyboardType: TextInputType.number,
            textInputAction: .done,
            validator: compose([requiredText(), validNumber()]),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MyButtonWidget(
                labelText: "+",
                onPressed: () => _calculate(ArithmeticOperation.add),
              ),

              MyButtonWidget(
                labelText: "-",
                onPressed: () => _calculate(ArithmeticOperation.subtract),
              ),

              MyButtonWidget(
                labelText: "*",
                onPressed: () => _calculate(ArithmeticOperation.multiply),
              ),

              MyButtonWidget(
                labelText: "/",
                onPressed: () => _calculate(ArithmeticOperation.divide),
              ),
            ],
          ),

          Text(
            "Result: $result",
            style: const TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}
