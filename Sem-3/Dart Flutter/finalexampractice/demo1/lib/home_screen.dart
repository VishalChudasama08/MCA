
import 'dart:convert';
import 'package:demo1/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'add_product.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    productController();
  }

  void login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  Future<void> productController() async {
    try {
      final response = await http.get(
        Uri.parse("http://localhost:8080/api/products"),
        headers: {"Content-Type": "application/json"},
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        setState(() {
          products = data['data'];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? "Server error")),
        );
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      debugPrint(e.toString());
    }
  }

  void addProduct(){
    Navigator.push(context, MaterialPageRoute(builder: (context) => AddProduct()));
  }

  Future<void> editProduct(int id) async {
    try {
      final response = await http.get(
        Uri.parse("http://localhost:8080/api/products/$id"),
        headers: {"Content-Type": "application/json"},
      );

      final data = jsonDecode(response.body);
      if (!mounted) return;

      if (response.statusCode == 200 && data['success'] == true) {
        final product = data['data'];

        final nameController = TextEditingController(
          text: product['name']?.toString() ?? '',
        );
        final descController = TextEditingController(
          text: product['description']?.toString() ?? '',
        );
        final priceController = TextEditingController(
          text: product['price']?.toString() ?? '',
        );
        final categoryController = TextEditingController(
          text: product['category']?.toString() ?? '',
        );
        final imageUrlController = TextEditingController(
          text: product['imageUrl']?.toString() ?? '',
        );
        final stockController = TextEditingController(
          text: product['stock']?.toString() ?? '',
        );

        await showDialog(
          context: context,
          builder: (dialogContext) {
            bool isSaving = false;

            return StatefulBuilder(
              builder: (dialogContext, setDialogState) {
                return AlertDialog(
                  title: Text("Edit Product #$id"),
                  content: SizedBox(
                    width: 400,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(
                            controller: nameController,
                            decoration: const InputDecoration(labelText: "Name"),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: descController,
                            maxLines: 2,
                            decoration: const InputDecoration(labelText: "Description"),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: priceController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: const InputDecoration(labelText: "Price"),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: categoryController,
                            decoration: const InputDecoration(labelText: "Category"),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: imageUrlController,
                            decoration: const InputDecoration(labelText: "Image URL"),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: stockController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: "Stock"),
                          ),
                        ],
                      ),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: isSaving ? null : () => Navigator.pop(dialogContext),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: isSaving
                          ? null
                          : () async {
                              final name = nameController.text.trim();
                              final description = descController.text.trim();
                              final price = double.tryParse(priceController.text.trim());
                              final category = categoryController.text.trim();
                              final imageUrl = imageUrlController.text.trim();
                              final stock = int.tryParse(stockController.text.trim());

                              if (name.isEmpty ||
                                  description.isEmpty ||
                                  category.isEmpty ||
                                  imageUrl.isEmpty ||
                                  price == null ||
                                  price <= 0 ||
                                  stock == null ||
                                  stock < 0) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please enter valid values (all fields required, price > 0, stock >= 0)",
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }

                              setDialogState(() {
                                isSaving = true;
                              });

                              final updated = await updateProduct(id, {
                                "name": name,
                                "description": description,
                                "price": price,
                                "category": category,
                                "imageUrl": imageUrl,
                                "stock": stock,
                              });

                              if (!dialogContext.mounted) return;
                              if (updated) {
                                Navigator.pop(dialogContext);
                              } else {
                                setDialogState(() {
                                  isSaving = false;
                                });
                              }
                            },
                      child: isSaving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text("Save"),
                    ),
                  ],
                );
              },
            );
          },
        );

        nameController.dispose();
        descController.dispose();
        priceController.dispose();
        categoryController.dispose();
        imageUrlController.dispose();
        stockController.dispose();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? "Failed to fetch product"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      debugPrint(e.toString());
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error loading product: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<bool> updateProduct(int id, Map<String, dynamic> body) async {
    try {
      final response = await http.put(
        Uri.parse("http://localhost:8080/api/products/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body);
      if (!mounted) return false;

      if (response.statusCode == 200 && data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? "Product updated successfully"),
            backgroundColor: Colors.green,
          ),
        );
        await productController();
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? "Failed to update product"),
            backgroundColor: Colors.red,
          ),
        );
        return false;
      }
    } catch (e) {
      debugPrint(e.toString());
      if (!mounted) return false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error updating product: $e"),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
  }

  void confirmDeleteProduct(int id, String name) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Delete Product"),
          content: Text("Do you want to delete \"$name\"?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text("No"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                deleteProduct(id);
              },
              child: const Text("Yes", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  Future<void> deleteProduct(int id) async {
    try {
      final response = await http.delete(
        Uri.parse("http://localhost:8080/api/products/$id"),
        headers: {"Content-Type": "application/json"},
      );

      final data = jsonDecode(response.body);
      if (!mounted) return;

      if (response.statusCode == 200 && data['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? "Product deleted successfully"),
            backgroundColor: Colors.green,
          ),
        );
        await productController();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message'] ?? "Failed to delete product"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      debugPrint(e.toString());
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error deleting product: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Product's Management"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: login,
            icon: const Icon(Icons.login_rounded),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 15),

            SizedBox(
              width: 200,
              child: ElevatedButton(
                onPressed: addProduct,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                child: const Text("Add Product"),
              ),
            ),

            const SizedBox(height: 15),

            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else if (products.isEmpty)
              const Center(child: Text("No products found"))
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(12),

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),

                itemCount: products.length,

                itemBuilder: (context, index) {
                  final p = products[index];

                  return Card(
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            p['imageUrl'],
                            fit: BoxFit.cover,
                          ),
                        ),
                        Text(p['name']),
                        Text("\$${p['price']}"),
                        Text("Stock: ${p['stock']}"),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () {
                                editProduct(int.parse(p['id'].toString()));
                              },
                              icon: const Icon(Icons.edit, color: Colors.blue),
                            ),
                            IconButton(
                              onPressed: () {
                                confirmDeleteProduct(
                                  int.parse(p['id'].toString()),
                                  p['name']?.toString() ?? 'this product',
                                );
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}


