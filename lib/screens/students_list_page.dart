import 'package:classwork_3/models/student_data.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class StudentsListPage extends StatefulWidget {
  const StudentsListPage({super.key, required this.students});

  final List<StudentData> students;

  @override
  State<StudentsListPage> createState() => _StudentsListPageState();
}

class _StudentsListPageState extends State<StudentsListPage> {
  Future<void> _deleteStudent(StudentData student) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text(
          'Remove ${student.firstName} ${student.lastName} from the list?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() {
        widget.students.remove(student);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final students = widget.students;

    return Scaffold(
      appBar: AppBar(title: const Text('Students')),

      body: students.isEmpty
          ? const Center(child: Text('No students added yet.'))
          : ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];
                final initials =
                    student.firstName.characters.take(1).toString() +
                    student.lastName.characters.take(1).toString();

                return ListTile(
                  title: Text('${student.firstName} ${student.lastName}'),
                  subtitle: Text('Age ${student.age} • ${student.department}'),
                  leading: CircleAvatar(
                    radius: 25,
                    child: Text(initials.toUpperCase()),
                  ),
                  trailing: IconButton(
                    tooltip: 'Delete student',
                    icon: const HugeIcon(
                      icon: HugeIcons.strokeRoundedDelete02,
                      color: Colors.red,
                    ),
                    onPressed: () => _deleteStudent(student),
                  ),

                  onLongPress: () => _deleteStudent(student),
                );
              },
            ),
    );
  }
}
