import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart'; // Подключаем правильный провайдер

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Контроллер для ввода текста в диалоге
    final textController = TextEditingController();

    // Функция: Показать окно добавления
    void showAddDialog() {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Новая задача'),
          content: TextField(
            controller: textController,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Что нужно сделать?'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Отмена'),
            ),
            ElevatedButton(
              onPressed: () {
                if (textController.text.isNotEmpty) {
                  // Вызываем метод addTask из TodoProvider
                  Provider.of<TodoProvider>(context, listen: false)
                      .addTask(textController.text);
                  Navigator.of(ctx).pop();
                }
              },
              child: const Text('Добавить'),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Список дел ✅'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.grey[100],
      // Кнопка "+" внизу экрана
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Consumer<TodoProvider>(
        builder: (ctx, todoData, child) {
          // Если задач нет
          if (todoData.tasks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.checklist, size: 100, color: Colors.grey[300]),
                  const Text('Задач пока нет. Добавь первую!'),
                ],
              ),
            );
          }
          
          // Список задач
          return ListView.builder(
            itemCount: todoData.tasks.length,
            itemBuilder: (ctx, index) {
              final task = todoData.tasks[index];
              
              // Dismissible позволяет смахивать задачи влево для удаления
              return Dismissible(
                key: ValueKey(task.id),
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                direction: DismissDirection.endToStart,
                onDismissed: (direction) {
                  // Удаляем задачу через провайдер
                  Provider.of<TodoProvider>(context, listen: false).deleteTask(task.id);
                },
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: CheckboxListTile(
                    title: Text(
                      task.title,
                      style: TextStyle(
                        // Если выполнено - зачеркиваем текст
                        decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                        color: task.isCompleted ? Colors.grey : Colors.black,
                      ),
                    ),
                    value: task.isCompleted,
                    activeColor: Colors.indigo,
                    onChanged: (newValue) {
                      // Меняем статус задачи
                      Provider.of<TodoProvider>(context, listen: false).toggleTask(task.id);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}