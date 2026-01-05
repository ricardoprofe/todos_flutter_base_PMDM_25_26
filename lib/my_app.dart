import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todos_flutter/ui/providers/todo_list_provider.dart';
import 'package:todos_flutter/ui/providers/todo_provider.dart';
import 'package:todos_flutter/ui/screens/todo_list_screen.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => TodoProvider()),
        ChangeNotifierProvider(create: (context) => TodoListProvider()),
      ],
      child: MaterialApp(
        title: 'TODOS App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        ),
        home: TodoListScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
