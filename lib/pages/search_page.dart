//search_page.dart
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _products = []; // Stores search results
  bool _isLoading = false;
  String _sortOption = 'A-Z'; // Default sorting option

  // Function to fetch products from Open Food Facts API
  Future<void> _searchProducts(String query) async {
    if (query.isEmpty) return;
    setState(() {
      _isLoading = true;
    });

    // API URL for searching products
    final url = Uri.parse(
        'https://world.openfoodfacts.org/cgi/search.pl?search_terms=$query&search_simple=1&action=process&json=1'); //Flutter.dev. (2025)

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _products = data['products'] ?? []; // Extract product list from response
          _applySorting(); // Apply sorting after fetching data
          _isLoading = false;
        });
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      print('Error: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Function to apply sorting to search results
  void _applySorting() {
    setState(() {
      if (_sortOption == 'A-Z') {
        _products.sort((a, b) => (a['product_name'] ?? '').compareTo(b['product_name'] ?? ''));
      } else if (_sortOption == 'Z-A') {
        _products.sort((a, b) => (b['product_name'] ?? '').compareTo(a['product_name'] ?? ''));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      labelText: 'Search',
                      suffixIcon: IconButton(
                        icon: Icon(Icons.search),
                        onPressed: () => _searchProducts(_searchController.text),
                      ),
                    ),
                    onSubmitted: (query) => _searchProducts(query),
                  ),
                ),
                SizedBox(width: 10),
                DropdownButton<String>(
                  value: _sortOption,
                  items: ['A-Z', 'Z-A', 'Newest']
                      .map((sort) => DropdownMenuItem(value: sort, child: Text(sort)))
                      .toList(),
                  onChanged: (newSort) {
                    setState(() {
                      _sortOption = newSort!;
                      _applySorting();
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: _products.length,
                    itemBuilder: (context, index) {
                      final product = _products[index];
                      return ListTile(
                        leading: product['image_url'] != null
                            ? Image.network(
                                product['image_url'],
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              )
                            : Icon(Icons.fastfood),
                        title: Text(product['product_name'] ?? 'No Name'),
                        subtitle: Text(product['brands'] ?? 'Unknown Brand'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailsPage(product: product),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// Details page to show more information about the selected product
class ProductDetailsPage extends StatelessWidget {
  final dynamic product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product['product_name'] ?? 'Product Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (product['image_url'] != null)
              Image.network(product['image_url']),
            SizedBox(height: 10),
            Text('Brand: ${product['brands'] ?? 'Unknown'}',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text('Ingredients: ${product['ingredients_text'] ?? 'Not Available'}'),
            SizedBox(height: 5),
            Text('Sugar: ${product['nutriments']?['sugars_100g'] ?? 'N/A'}g per 100g'),
          ],
        ),
      ),
    );
  }
}


/*
Flutter.dev. (2025). parse method - Uri class - dart:core library - Dart API. [online] Available at: https://api.flutter.dev/flutter/dart-core/Uri/parse.html [Accessed 3 Apr. 2025].



*/