import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/todo_provider.dart';

class EditTodoScreen extends StatefulWidget {
  const EditTodoScreen({super.key});

  @override
  State<EditTodoScreen> createState() => _EditTodoScreenState();
}

class _EditTodoScreenState extends State<EditTodoScreen> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    // Initialize controllers empty; we'll populate them when provider notifies
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();

    // Defer loading the todo until after the first frame so context is available safely
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = Provider.of<TodoProvider>(context, listen: false);
      //Get the Todo state by id
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var state = Provider.of<TodoProvider>(context);
    // Sync controller text with provider values when they change (avoid unnecessary assignments)
    if (_titleController.text != state.title) {
      _titleController.text = state.title;
      // Move cursor to the end after programmatic change
      _titleController.selection = TextSelection.fromPosition(TextPosition(offset: _titleController.text.length));
    }
    if (_descriptionController.text != state.description) {
      _descriptionController.text = state.description;
      _descriptionController.selection = TextSelection.fromPosition(TextPosition(offset: _descriptionController.text.length));
    }

    return Scaffold(
      appBar: AppBar(
        title: state.id.isEmpty ? const Text('New Todo') : const Text('Edit Todo'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: state.validateTodo()
                ? () {
                    if (state.id.isEmpty) {
                      // Save Todo
                      Navigator.pop(context);
                    } else {
                      // Update Todo
                      Navigator.pop(context);
                    }
                  }
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: state.id.isNotEmpty
                ? () {
                    // Delete Todo
                    Navigator.pop(context);
                  }
                : null,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Todo Title',
                  prefixIcon: Icon(Icons.title),
                ),
                controller: _titleController,
                keyboardType: TextInputType.text,
                onChanged: (value) => state.setTitle(value),
              ),
              const SizedBox(height: 10),
              TextField(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Todo Description',
                  prefixIcon: Icon(Icons.description),
                ),
                controller: _descriptionController,
                keyboardType: TextInputType.multiline,
                minLines: 1,
                maxLines: 6,
                onChanged: (value) => state.setDescription(value),
              ),
              const SizedBox(height: 20),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Switch(
                      value: state.isCompleted,
                      // The onChanged must use the state provider
                      onChanged: (value) => state.setIsCompleted(value),
                    ),
                    const Text('Completed'), // Label for the switch
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
