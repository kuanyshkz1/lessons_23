import 'package:flutter/material.dart';
import '../models/task.dart'; // Подключаем нашу модель Задачи

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle; // Функция при нажатии (галочка)
  final VoidCallback onDelete; // Функция при удалении

  const TaskCard({
    super.key, 
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3, // Тень как у тендеров
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onToggle, // При нажатии на карточку меняем статус
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              // 1. Красивая галочка слева
              Container(
                decoration: BoxDecoration(
                  color: task.isCompleted ? Colors.green : Colors.white,
                  border: Border.all(
                    color: task.isCompleted ? Colors.green : Colors.grey,
                    width: 2,
                  ),
                  shape: BoxShape.circle,
                ),
                width: 24,
                height: 24,
                child: task.isCompleted
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
              
              const SizedBox(width: 16),

              // 2. Текст задачи
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        // Зачеркивание, если готово
                        decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                        color: task.isCompleted ? Colors.grey : Colors.black87,
                      ),
                    ),
                    // Можно добавить дату создания, если захочешь
                    // Text('Создано сегодня', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),

              // 3. Кнопка удаления (мусорка)
              IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}