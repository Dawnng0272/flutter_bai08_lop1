import 'package:flutter/material.dart';
import 'screen_todo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // final screenTodo = ScreenTodo();
  // await screenTodo.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // nền trắng toàn app
      ),
      home: ScreenTodo(),
    );
  }
}