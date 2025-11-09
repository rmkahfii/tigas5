import 'package:flutter/material.dart';
import 'detail_page.dart';

class ProductListPage extends StatelessWidget {
  final String categoryTitle;
  final List<Map<String, String>> products;

  const ProductListPage({
    super.key,
    required this.categoryTitle,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categoryTitle)),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.asset(product['image']!, width: 40, height: 40),
            title: Text(product['title']!),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    itemTitle: product['title']!,
                    itemImage: product['image']!,
                    itemDescription: product['description']!,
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
