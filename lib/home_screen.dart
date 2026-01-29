import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final products = List.generate(20, (i) => "Products $i").toList();

  @override
  Widget build(BuildContext context) {
    final List<Widget> productItems = products.map((p) {
      return ListTile(
        leading: Icon(Icons.check),
        title: Text("$p"),
        subtitle: Text("10 USD"),
      );
    }).toList();

    return Scaffold(
      // List View
      // body: ListView(children: productItems),

      // Grid View
      body: GridView.count(crossAxisCount: 2, children: productItems),
    );
  }
}
