import 'package:flutter/material.dart';

class Query_Screen extends StatefulWidget {
  const Query_Screen({super.key});

  @override
  State<Query_Screen> createState() => _Query_ScreenState();
}

class _Query_ScreenState extends State<Query_Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Query"),

      ),
    );
  }
}
