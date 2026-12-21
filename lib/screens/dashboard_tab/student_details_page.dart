import 'package:classwork_3/screens/students_list_page.dart';
import 'package:classwork_3/models/student_data.dart';
import 'package:classwork_3/utils/validators.dart';
import 'package:classwork_3/widgets/my_button_widget.dart';
import 'package:classwork_3/widgets/my_dropdown_button_form_field_widget.dart';
import 'package:classwork_3/widgets/my_text_form_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatelessWidget {
  const StudentDetailsPage({super.key, required this.students});

  final List<StudentData> students;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: _StudentDetailsForm(students: students),
      ),
    );
  }
}

class _StudentDetailsForm extends StatefulWidget {
  const _StudentDetailsForm({required this.students});

  final List<StudentData> students;

  @override
  State<_StudentDetailsForm> createState() => _StudentDetailsFormState();
}

class _StudentDetailsFormState extends State<_StudentDetailsForm> {
  var _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _ageController = TextEditingController();
  String? _selectedDepartment;

  final List<String> _departments = ["IT", "Sales", "Marketing"];

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _showStudents() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => StudentsListPage(students: widget.students),
      ),
    );
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    String firstName = _firstNameController.text.trim();
    String lastName = _lastNameController.text.trim();

    final data = StudentData(
      firstName:
          "${firstName[0].toUpperCase()}${firstName.substring(1).toLowerCase()}",
      lastName:
          "${lastName[0].toUpperCase()}${lastName.substring(1).toLowerCase()}",
      age: int.parse(_ageController.text.trim()),
      department: _selectedDepartment!,
    );

    widget.students.add(data);

    FocusScope.of(context).unfocus();
    _firstNameController.clear();
    _lastNameController.clear();
    _ageController.clear();

    setState(() {
      _selectedDepartment = null;
      _formKey = GlobalKey<FormState>();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 16,
        children: [
          MyTextFormFieldWidget(
            controller: _firstNameController,
            labelText: "First Name",
            validator: compose([
              requiredText(message: "First name is required"),
              minLength(3),
              maxLength(30),
            ]),
          ),

          MyTextFormFieldWidget(
            controller: _lastNameController,
            labelText: "Last Name",
            validator: compose([
              requiredText(message: "Last name is required"),
              minLength(3),
              maxLength(30),
            ]),
          ),

          MyTextFormFieldWidget(
            controller: _ageController,
            labelText: "Age",
            keyboardType: TextInputType.number,
            validator: compose([
              requiredText(message: "Age is required"),
              (value) =>
                  int.tryParse(value!) == null ? "Enter a whole number" : null,
              numberRange(1, 120),
            ]),
          ),

          MyDropdownButtonFormFieldWidget<String>(
            items: _departments,
            labelText: "Select Department",
            onChanged: (String? value) {
              setState(() {
                _selectedDepartment = value;
              });
            },
            validator: compose([
              requiredText(message: "Department is required"),
            ]),
          ),

          MyButtonWidget(labelText: "Submit", onPressed: _submitForm),

          OutlinedButton(
            onPressed: _showStudents,
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text("View Students"),
          ),
        ],
      ),
    );
  }
}
