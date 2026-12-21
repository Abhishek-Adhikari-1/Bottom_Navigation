import 'package:classwork_3/models/student_data.dart';
import 'package:classwork_3/screens/dashboard_tab/area_of_circle_screen.dart';
import 'package:classwork_3/screens/dashboard_tab/arithmetic_screen.dart';
import 'package:classwork_3/screens/dashboard_tab/simple_interest_screen.dart';
import 'package:classwork_3/screens/dashboard_tab/student_details_page.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final Duration _animationDuration = const Duration(milliseconds: 350);

  final _students = <StudentData>[];

  late final List<
    ({
      StatelessWidget destination,
      List<List<dynamic>> icon,
      String label,
      List<List<dynamic>> selectedIcon,
    })
  >
  _tabs = [
    (
      label: "AOC",
      icon: HugeIcons.strokeRoundedPieChart01,
      selectedIcon: HugeIcons.strokeRoundedPieChart01,
      destination: const AreaOfCircleScreen(),
    ),
    (
      label: "Math",
      icon: HugeIcons.strokeRoundedCalculate,
      selectedIcon: HugeIcons.strokeRoundedCalculate,
      destination: const ArithmeticScreen(),
    ),
    (
      label: "SI",
      icon: HugeIcons.strokeRoundedPercentCircle,
      selectedIcon: HugeIcons.strokeRoundedPercentCircle,
      destination: const SimpleInterestScreen(),
    ),
    (
      label: "Student",
      icon: HugeIcons.strokeRoundedStudents,
      selectedIcon: HugeIcons.strokeRoundedStudents,
      destination: StudentDetailsPage(students: _students),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: _animationDuration,
        child: _tabs[_selectedIndex].destination,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        labelBehavior: .alwaysShow,

        animationDuration: _animationDuration,

        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },

        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: HugeIcon(
                icon: tab.icon,
              ),
              label: tab.label,
              selectedIcon: HugeIcon(icon: tab.selectedIcon),
            ),
        ],
      ),
    );
  }
}
