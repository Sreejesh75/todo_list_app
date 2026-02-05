import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_list_app/data/task_model.dart';
import 'package:todo_list_app/data/task_repository.dart';
import 'package:todo_list_app/logic/task_bloc.dart';
import 'package:todo_list_app/logic/task_event.dart';
import 'package:todo_list_app/presentation/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(TaskPriorityAdapter());
  await Hive.openBox<Task>('tasks');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Instantiate the repository at the top level
    final taskRepository = TaskRepository();

    return RepositoryProvider.value(
      value: taskRepository,
      child: BlocProvider(
        create: (context) =>
            TaskBloc(repository: taskRepository)..add(LoadTasks()),
        child: MaterialApp(
          title: 'ToDo List App',
          debugShowCheckedModeBanner: false,
          theme: _buildTheme(Brightness.light),
          darkTheme: _buildTheme(Brightness.dark),
          themeMode: ThemeMode
              .light, // Forced light mode for "modern white" look as requested, or system.
          home: const HomeScreen(),
        ),
      ),
    );
  }

  ThemeData _buildTheme(Brightness brightness) {
    var baseTheme = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: brightness == Brightness.light
          ? Colors.white
          : const Color(0xFF121212),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF6200EE), // Deep polished purple/indigo
        brightness: brightness,
        primary: const Color(0xFF6200EE),
        surface: brightness == Brightness.light
            ? Colors.white
            : const Color(0xFF1E1E1E),
        onSurface: brightness == Brightness.light
            ? Colors.black87
            : Colors.white70,
      ),
    );

    return baseTheme.copyWith(
      textTheme: GoogleFonts.outfitTextTheme(baseTheme.textTheme),
      appBarTheme: baseTheme.appBarTheme.copyWith(
        backgroundColor: Colors.transparent,
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: brightness == Brightness.light ? Colors.black : Colors.white,
        ),
        iconTheme: IconThemeData(
          color: brightness == Brightness.light
              ? Colors.black54
              : Colors.white54,
        ),
      ),
    );
  }
}
