import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Подключаем наш новый провайдер задач
import 'providers/todo_provider.dart'; 
import './screens/home_screen.dart';

void main() {
  // Эта строка нужна, чтобы корректно работало сохранение данных (Shared Preferences)
  WidgetsFlutterBinding.ensureInitialized(); 
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // 1. САМОЕ ВАЖНОЕ: Запускаем TodoProvider, а не TenderProvider
      create: (ctx) => TodoProvider(),
      child: MaterialApp(
        title: 'Список Дел',
        debugShowCheckedModeBanner: false, // Убираем надпись DEBUG
        theme: ThemeData(
          // 2. Ставим цвет Indigo, чтобы совпадало с кнопками внутри
          primarySwatch: Colors.indigo,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}