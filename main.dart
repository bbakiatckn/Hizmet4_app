import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() => runApp(HizmetApp());

class HizmetApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hizmet',
      home: HomePage(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
  }
}
