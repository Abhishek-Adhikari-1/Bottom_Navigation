import 'package:material_ui/material_ui.dart';

class MyDropdownButtonFormFieldWidget<T> extends StatelessWidget {
  const MyDropdownButtonFormFieldWidget({
    super.key,
    required this.items,
    this.value,
    required this.onChanged,
    this.validator,
    this.labelText = "Select an option",
  });

  final List<T> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final FormFieldValidator<T?>? validator;
  final String? labelText;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      onChanged: onChanged,
      validator: validator,
      borderRadius: BorderRadius.circular(15),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        labelText: labelText,
      ),
      items: items
          .map(
            (option) => DropdownMenuItem<T>(
              value: option,
              child: Text(option.toString()),
            ),
          )
          .toList(),
    );
  }
}
