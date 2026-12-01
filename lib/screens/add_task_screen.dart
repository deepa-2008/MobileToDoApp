import 'package:flutter/material.dart';
import '../models/todo.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController titleController = TextEditingController();
  final List<String> categories = ['Work', 'Personal', 'Study'];
  String? selectedCategory;

  void saveTask() {
    if (titleController.text.trim().isEmpty) {
      showError('Please enter a task title');
      return;
    }
    if (selectedCategory == null) {
      showError('Please select a category');
      return;
    }
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch,
      title: titleController.text.trim(),
      category: selectedCategory!,
    );
    Navigator.pop(context, todo);
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Task title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              hint: const Text('Select category'),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: categories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveTask,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
