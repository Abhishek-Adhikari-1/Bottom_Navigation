import 'package:classwork_3/screens/dashboard_screen.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  MyApp({super.key});

  static const Color brand = Color(0xFF009688);

  final _scheme =
      ColorScheme.fromSeed(
        seedColor: brand,
        brightness: Brightness.light,
      ).copyWith(
        primary: brand,
      );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DashboardScreen(),
      theme: ThemeData(
        useMaterial3: true,
        brightness: .light,
        colorScheme: _scheme,
        actionIconTheme: ActionIconThemeData(
          backButtonIconBuilder: (context) => HugeIcon(
            icon: HugeIcons.strokeRoundedChevronLeft,
            color: IconTheme.of(context).color,
          ),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: brand,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }
}
