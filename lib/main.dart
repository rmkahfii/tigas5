import 'package:flutter/material.dart';
import 'data.dart';
import 'product_list_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Produk Samsung',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Produk Samsung')),
      body: ListView.builder(
        itemCount: samsungCategories.length,
        itemBuilder: (context, index) {
          final category = samsungCategories[index];
          return ListTile(
            leading: const Icon(Icons.category),
            title: Text(category['category']),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductListPage(
                    categoryTitle: category['category'],
                    products: category['products'],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
