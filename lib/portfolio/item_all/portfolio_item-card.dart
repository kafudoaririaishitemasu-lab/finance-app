import 'package:finance_app/portfolio/selected_stock_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class StockItem extends StatelessWidget {
  final Image image;
  final String name;
  final String ticker;
  final double percentage;

  StockItem({
    required this.image,
    required this.name,
    required this.ticker,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
        ),
        surfaceTintColor: Colors.white,
        foregroundColor: Colors.grey,
      ),
      child: Padding(
        padding: EdgeInsets.only(top: 8.0,bottom: 8,left: 0,right: 0),
        child: Row(
          children: [
            image,
            SizedBox(width: 16),
            // Expanded(
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    ticker,
                    style: TextStyle(
                      fontSize: 12.0,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.green[100],
              ),
              child: Text(
                '${percentage.toStringAsFixed(2)}%',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.green[800],
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // ),
          ],
        ),
      ),
      onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => StockPage(
          name,4.6,995,123.55,7.90,21.89,2.12,309,23.45
        )));
      },
    );
  }
}