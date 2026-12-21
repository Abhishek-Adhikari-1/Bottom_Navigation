import "package:material_ui/material_ui.dart";
import "package:classwork_3/models/area_of_circle_model.dart";
import "package:classwork_3/utils/validators.dart";
import "package:classwork_3/widgets/my_button_widget.dart";
import "package:classwork_3/widgets/my_text_form_field_widget.dart";

class AreaOfCircleScreen extends StatelessWidget {
  const AreaOfCircleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Area Of Circle Screen"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: _MyAreaOfCircleForm(),
        ),
      ),
    );
  }
}

class _MyAreaOfCircleForm extends StatefulWidget {
  @override
  State<_MyAreaOfCircleForm> createState() => _MyAreaOfCircleFormState();
}

class _MyAreaOfCircleFormState extends State<_MyAreaOfCircleForm> {
  final _formKey = GlobalKey<FormState>();

  final _radiusController = TextEditingController();

  double result = 0;

  void calculateArea() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final model = AreaOfCircleModel(
      radius: double.parse(_radiusController.text),
    );

    setState(() => result = model.calculate());
  }

  @override
  void dispose() {
    _radiusController.dispose();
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
            controller: _radiusController,
            labelText: "Radius",
            textInputAction: .done,
            validator: compose([requiredText(), validNumber()]),
          ),

          MyButtonWidget(
            onPressed: calculateArea,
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
