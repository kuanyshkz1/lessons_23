import 'dart:convert'; // Для JSON
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Библиотека хранения
import '../models/task.dart';

class TodoProvider with ChangeNotifier {
  List<Task> _tasks = [];

  List<Task> get tasks => [..._tasks];

  // КОНСТРУКТОР: Загружаем данные сразу при запуске
  TodoProvider() {
    loadTasks();
  }

  // 1. Загрузка данных из памяти телефона
  Future<void> loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey('userData')) return;

    // Достаем текст JSON
    final String? tasksString = prefs.getString('userData');
    if (tasksString != null) {
      // Превращаем текст обратно в список задач
      final List<dynamic> decodedList = json.decode(tasksString);
      _tasks = decodedList.map((item) => Task.fromMap(item)).toList();
      notifyListeners();
    }
  }

  // 2. Сохранение списка в память телефона
  Future<void> saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    // Превращаем весь список в текст JSON
    final String encodedList = json.encode(
      _tasks.map((task) => task.toMap()).toList(),
    );
    await prefs.setString('userData', encodedList);
  }

  void addTask(String title) {
    final newTask = Task(
      id: DateTime.now().toString(),
      title: title,
    );
    _tasks.add(newTask);
    saveTasks(); // <--- Сохраняем после изменения
    notifyListeners();
  }

  void toggleTask(String id) {
    final taskIndex = _tasks.indexWhere((task) => task.id == id);
    if (taskIndex >= 0) {
      _tasks[taskIndex].isCompleted = !_tasks[taskIndex].isCompleted;
      saveTasks(); // <--- Сохраняем после изменения
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    saveTasks(); // <--- Сохраняем после изменения
    notifyListeners();
  }
}