import "package:material_ui/material_ui.dart";
import "package:classwork_3/models/simple_interest_model.dart";
import "package:classwork_3/utils/validators.dart";
import "package:classwork_3/widgets/my_button_widget.dart";
import "package:classwork_3/widgets/my_text_form_field_widget.dart";

class SimpleInterestScreen extends StatelessWidget {
  const SimpleInterestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Simple Interest Screen"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: _MySimpleInterestForm(),
        ),
      ),
    );
  }
}

class _MySimpleInterestForm extends StatefulWidget {
  @override
  State<_MySimpleInterestForm> createState() => _MySimpleInterestFormState();
}

class _MySimpleInterestFormState extends State<_MySimpleInterestForm> {
  final _formKey = GlobalKey<FormState>();

  final _principleController = TextEditingController();
  final _timeController = TextEditingController();
  final _rateController = TextEditingController();

  double result = 0;

  void _calculateSimpleInterest() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final model = SimpleInterestModel(
      principle: double.parse(_principleController.text),
      rate: double.parse(_rateController.text),
      time: double.parse(_timeController.text),
    );

    setState(() {
      result = model.calculate();
    });
  }

  @override
  void dispose() {
    _principleController.dispose();
    _timeController.dispose();
    _rateController.dispose();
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
            controller: _principleController,
            keyboardType: TextInputType.number,
            labelText: "Principle",
            validator: compose([requiredText(), validNumber()]),
          ),

          MyTextFormFieldWidget(
            controller: _rateController,
            keyboardType: TextInputType.number,
            labelText: "Rate",
            validator: compose([requiredText(), validNumber()]),
          ),

          MyTextFormFieldWidget(
            controller: _timeController,
            keyboardType: TextInputType.number,
            labelText: "Time",
            textInputAction: .done,
            validator: compose([requiredText(), validNumber()]),
          ),

          MyButtonWidget(
            onPressed: _calculateSimpleInterest,
            labelText: "Calculate",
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
