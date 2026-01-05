import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todos_flutter/ui/providers/todo_list_provider.dart';
import 'package:todos_flutter/ui/providers/todo_provider.dart';
import 'package:todos_flutter/ui/screens/edit_todo_screen.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  @override
  void initState() {
    super.initState();
    //Load the list of TODOs from the provider when the widget is mounted
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //Load Todo list
    });
  }

  @override
  Widget build(BuildContext context) {
    var listState = Provider.of<TodoListProvider>(context);
    var todoState = Provider.of<TodoProvider>(context);
    //print('List ids: ' + listState.todoList.map((e) => e.id.toString()).join(', '));



    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO List'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      // The empty case is already handled above, so here we can safely render the list view
      body: Center(
        child: ListView.builder (
          itemCount: 0, // Change to list items count
          itemBuilder: (context, index) {
              return ListTile(
                leading: Icon(
                  Icons.check_box_outline_blank,
                ),
                title: Text(
                  '', // Change to todo title
                  style: const TextStyle(fontSize: 18),
                ),
                subtitle: Text(
                  '', // Change to todo description
                  style: const TextStyle(fontSize: 14),
                ),
                onTap: () {
                  todoState.clear();
                  // Populate the TodoProvider with the tapped todo and open the edit screen
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const EditTodoScreen()),
                  );
                },
              );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          newTodo(todoState, context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void newTodo(TodoProvider todoState, BuildContext context) {
    todoState.clear();
    todoState.setId('');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditTodoScreen()),
    );
  }
}
