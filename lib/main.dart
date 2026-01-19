import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:localstorage/localstorage.dart';
import 'utils/theme.dart';
import 'providers/time_entry_provider.dart';
import 'screens/home_screen.dart';
import 'screens/add_entry_screen.dart';
import 'screens/project_management_screen.dart';
import 'screens/task_management_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => TimeEntryProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Time Tracker',
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
        routes: {
          AddEntryScreen.routeName: (ctx) => const AddEntryScreen(),
          ProjectManagementScreen.routeName: (ctx) => ProjectManagementScreen(),
          TaskManagementScreen.routeName: (ctx) => TaskManagementScreen(),
        },
      ),
    );
  }
}
