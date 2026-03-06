import 'package:flutter/material.dart';
import 'package:my_app/Practice_here.dart'; // 👈 This imports your file

void main() => runApp(const MyApp());


class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home:Practice_here(),
    );
  }
}
