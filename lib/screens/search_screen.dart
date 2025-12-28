import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Búsqueda de Héroes')),
      body: const SafeArea(
        child: Column(
          children: [
            TextField(decoration: InputDecoration(hintText: 'Buscar héroe...')),
          ],
        ),
      ),
    );
  }
}
