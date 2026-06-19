import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar.dart';
import '../widgets/category_tabs.dart';

class LaptopScreen extends StatefulWidget {
  const LaptopScreen({super.key});

  @override
  State<LaptopScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<LaptopScreen> {
  String selectedCategory = "laptop";

  final List<Product> products = [
    Product(
      name: "MacBook Pro M2",
      image: "assets/images/photo_2026-05-12_00-57-49.jpg",
      specs: "16GB RAM • 512GB SSD • 14-inch",
      price: 1200,
      points: 250,
    ),
    Product(
      name: "ASUS ROG Strix",
      image: "assets/images/photo_2026-05-12_00-57-49.jpg",
      specs: "16GB RAM • 1TB SSD • RTX 4060",
      price: 1400,
      points: 300,
    ),
    Product(
      name: "lenovo3",
      image: "assets/images/photo_2026-05-12_00-57-49.jpg",
      specs: "16GB RAM • 1TB SSD • RTX 4060",
      price: 1400,
      points: 300,
    ),
    Product(
      name: "lenovo2",
      image: "assets/images/photo_2026-05-12_00-57-49.jpg",
      specs: "16GB RAM • 1TB SSD • RTX 4060",
      price: 1400,
      points: 300,
    ),
    Product(
      name: "lenovo1",
      image: "assets/images/photo_2026-05-12_00-57-49.jpg",
      specs: "16GB RAM • 1TB SSD • RTX 4060",
      price: 1400,
      points: 300,
    ),
    Product(
      name: "lenovo4",
      image: "assets/images/photo_2026-05-12_00-57-49.jpg",
      specs: "16GB RAM • 1TB SSD • RTX 4060",
      price: 1400,
      points: 300,
    ),
    Product(
      name: "lenovo5",
      image: "assets/images/photo_2026-05-12_00-57-49.jpg",
      specs: "16GB RAM • 1TB SSD • RTX 4060",
      price: 1400,
      points: 300,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Laptops",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            CategoryTabs(
              selected: selectedCategory,
              onSelect: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
            ),

            CustomSearchBar(),

            Expanded(
              child: Container(
                width: double.infinity,
                child: selectedCategory == "laptop"
                    ? ListView.builder(
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(
                      product: products[index],
                    );
                  },
                )
                    : Center(
                  child: Text(
                    "لا توجد منتجات حالياً",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}