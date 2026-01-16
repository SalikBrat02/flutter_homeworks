import 'package:flutter/material.dart';
import 'constants.dart';


class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final String price;
  final bool sale;
  final String category;
  final int rating;

  ProductCard({
    required this.image,
    required this.title,
    required this.price,
    this.sale = false,
    required this.category,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(paddingSize),
      decoration: BoxDecoration(
        color:  Colors.white,
        borderRadius: BorderRadius.circular(cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  image,
                  height: imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 70,
                    color: Colors.red,
                    child: Center(child: Text('Ошибка'),),
                  ),
                ),
              ),
              if(sale)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('SALE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.visible,
                  softWrap: true,
                ),
              ),
              Spacer(),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 14,
                    color: priceColor,
                    fontWeight: FontWeight.bold,
                  ),

                ),
              
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color:  Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(8),
            ),
          child: Text(
            category,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),  
          ),

          SizedBox(height: 5),
          Row(
            children: List.generate(5, 
            (index) => Icon(
              index < rating ? Icons.star : Icons.star_border,
              size: 16,
              color: Colors.orange,
            ),
            ),
          ),

          SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(onPressed: () {}, child: Text('В избрaнное')),
          ),

          SizedBox(height: 7),
          Align(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                onPressed: () {},
                child: Text('Pusrchase'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}