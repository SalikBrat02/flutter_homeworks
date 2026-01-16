import 'package:flutter/material.dart';
import 'package:flutter_application_1/productCard.dart';

class ProductApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Товары'),
          backgroundColor: Colors.amber,
          centerTitle: true,
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                  child: ProductCard(
                    image: 'images/coolshoes.jpeg',
                    title: 'Nike Air Mac',
                    price: '\$120',
                    category: 'Shoes',
                    rating: 5,
                   ), ),
                   SizedBox(width: 12),
                   Expanded(
                    child: ProductCard(
                      image: 'images/bag.jpeg',
                      title: 'Leather Bag',
                      price: '\$85',
                      category: 'Bags',
                      rating: 5,

                    ),
                   ),

                   
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
              Expanded(
                child: ProductCard(
                  image: 'images/headphones.jpeg',
                  title: 'Headphones',
                  price: '\$210',
                  sale: true,
                  category: 'Headphones',
                  rating: 4,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: ProductCard(
                  image: 'images/watches.jpeg',
                  title: 'Smart Watch',
                  price: '\$150',
                  category: 'Smart Watches',
                  rating: 4,
                ),
              ),
              ],
              ),
            ],
          ),
          ),
      ),
    );
  }
}