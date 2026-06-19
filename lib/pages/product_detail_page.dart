import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductDetailPage extends StatelessWidget {
  // Product object received from Home Page
  final Product product;

  const ProductDetailPage({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Page background color
      backgroundColor: const Color(0xFFF8F5F2),

      // Top App Bar
      appBar: AppBar(
        title: const Text('Product Details'),
        centerTitle: true,
      ),

      // Allows page to scroll when content is large
      body: SingleChildScrollView(

        child: Padding(

          // Space around entire page content
          padding: const EdgeInsets.all(20),

          child: Column(

            // Align everything to the left
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // ==========================
              // PRODUCT IMAGE SECTION
              // ==========================
              Container(
                height: 260,
                width: double.infinity,

                decoration: BoxDecoration(

                  // Rounded corners
                  borderRadius: BorderRadius.circular(20),

                  // Shadow behind image
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 12,
                      offset: Offset(0, 5),
                      color: Colors.black12,
                    ),
                  ],
                ),

                // Clip image to match rounded corners
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),

                  child: Image.asset(
                    product.image,

                    // Fill entire container
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Space after image
              const SizedBox(height: 20),

              // ==========================
              // PRODUCT TITLE
              // ==========================
              Text(
                product.title,

                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // ==========================
              // PRODUCT DESCRIPTION
              // ==========================
              Text(
                product.description,

                style: const TextStyle(
                  fontSize: 16,

                  // Line spacing
                  height: 1.5,

                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 20),

              // ==========================
              // PRODUCT PRICE
              // ==========================
              Text(
                '\$${product.price}',

                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),

              const SizedBox(height: 30),

              
            ],
          ),
        ),
      ),
    );
  }
}