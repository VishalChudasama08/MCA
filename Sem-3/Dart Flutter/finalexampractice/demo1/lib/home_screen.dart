
import 'dart:convert';
import 'package:demo1/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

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
                onPressed: () {},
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
                  crossAxisCount: 2,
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
                            width: double.infinity,
                          ),
                        ),
                        Text(p['name']),
                        Text("₹${p['price']}"),
                        Text("Stock: ${p['stock']}"),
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
