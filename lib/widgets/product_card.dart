import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product.dart';
import '../screens/product_detail.dart';

class ProductCard extends StatefulWidget {
  final Product product;

  ProductCard({required this.product});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: () {

        Get.to(() => ProductDetailScreen(
          productData: {
            '_id': "123",
            'title': widget.product.name,
            'price': widget.product.price,
            'description': widget.product.specs,
            'image': widget.product.image,
          },
        ));
      },
      child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 8),
            ],
          ),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
          Stack(
          children: [
          ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      child: Image.asset(
        widget.product.image,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    ),
    Positioned(
    right: 10,
    top: 10,
    child: GestureDetector(
    onTap: () {
    setState(() {
    widget.product.isFavorite =
    !widget.product.isFavorite;
    });
    },
    child: CircleAvatar(
    backgroundColor: Colors.white,
    child: Icon(
    widget.product.isFavorite
    ? Icons.favorite
        : Icons.favorite_border,
    color: Colors.red,
    ),
    ),
    ),
    ),
    ],
    ),

    Padding(
    padding: EdgeInsets.all(12),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(
    widget.product.name,
    style: TextStyle(
    fontSize: 18, fontWeight: FontWeight.bold),
    ),
    SizedBox(height: 5),
    Text(widget.product.specs,
    style: TextStyle(color: Colors.grey)),

    SizedBox(height: 10),

    Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
    Text(
    "\$${widget.product.price}",
    style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.deepOrange),
    ),

    Row(
    children: [
    Container(
      padding: EdgeInsets.symmetric(
          horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.deepOrange,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        "${widget.product.points} pts",
        style: TextStyle(color: Colors.white),
      ),
    ),
      SizedBox(width: 8),
      CircleAvatar(
        backgroundColor: Colors.deepOrange,
        child: Icon(Icons.add, color: Colors.white),
      )
    ],
    )
    ],
    )
    ],
    ),
    )
              ],
          ),
      ),
    );
  }
}