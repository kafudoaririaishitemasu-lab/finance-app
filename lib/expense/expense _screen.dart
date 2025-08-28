import 'dart:math';

import 'package:finance_app/expense/expense_item_card.dart';
import 'package:flutter/material.dart';

import 'all_categories_expense.dart';

class ExpensesScreen extends StatefulWidget {
  @override
  _ExpensesScreenState createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEFF5),
      appBar: AppBar(
        centerTitle: true,
        title: Text('Expenses'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                color: Colors.white,
                child: Column(
                  children: [
                    Container(
                      height: 400,
                      width: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: PieChart(
                        data: [
                          {
                            'label': 'Rent',
                            'value': 25,
                            'color': Colors.pinkAccent
                          },
                          {
                            'label': 'Restaurants',
                            'value': 19,
                            'color': Colors.lightBlue
                          },
                          {
                            'label': 'Drinks',
                            'value': 30,
                            'color': Colors.lightGreen
                          },
                          {'label': 'Uber', 'value': 10, 'color': Colors.amber},
                          {
                            'label': 'Groceries',
                            'value': 18,
                            'color': Colors.orange
                          },
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _LegendItem(label: 'Rent', color: Colors.pinkAccent),
                          _LegendItem(
                              label: 'Restaurants', color: Colors.lightBlue),
                          _LegendItem(
                              label: 'Drinks', color: Colors.lightGreen),
                          _LegendItem(label: 'Uber', color: Colors.amber),
                          _LegendItem(label: 'Groceries', color: Colors.orange),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.only(top: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 18.0),
                      child: Text(
                        'Top Spending Categories',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    ExpenseCard(
                      image: AssetImage('assets/images/homeutilities.webp'),
                      title: '\$3296,98 spent',
                      subtitle: 'HOME & UTILITIES',
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 3),
                    ExpenseCard(
                      image: AssetImage('assets/images/lifestyle.jpeg'),
                      title: '\$3296,98 spent',
                      subtitle: 'TRAVEL',
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 3),
                    ExpenseCard(
                      image: AssetImage('assets/images/uber.jpg'),
                      title: '\$3296,98 spent',
                      subtitle: 'RIDE SHARING',
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 3),
                    ExpenseCard(
                      image: AssetImage('assets/images/groceries.webp'),
                      title: '\$3296,98 spent',
                      subtitle: 'GROCERIES',
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 3),
                    ExpenseCard(
                      image: AssetImage('assets/images/drink.jpg'),
                      title: '\$3296,98 spent',
                      subtitle: 'DRINKS',
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 3),
                    ExpenseCard(
                      image: AssetImage('assets/images/rent.png'),
                      title: '\$3296,98 spent',
                      subtitle: 'RENT',
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(height: 3),
                    Container(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                          surfaceTintColor: Colors.white,
                          foregroundColor: Colors.grey,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 15.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                'View all Categories',
                                style: TextStyle(
                                  color: Colors.black54,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                color: Colors.black54,
                              ),
                            ],
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => AllCategoriesExpense()));
                        },
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PieChart extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  PieChart({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 200,
      child: CustomPaint(
        size: Size(200, 200),
        painter: PieChartPainter(data: data),
      ),
    );
  }
}

class PieChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;

  PieChartPainter({required this.data});

  @override
  void paint(Canvas canvas, Size size) {
    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 2;

    double startAngle = 0;
    double sweepAngle;

    for (var item in data) {
      sweepAngle = (item['value'] / 100) * 360;

      Paint paint = Paint()
        ..color = item['color']
        ..style = PaintingStyle.fill;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle * (pi / 180),
        sweepAngle * (pi / 180),
        true,
        paint,
      );

      startAngle += sweepAngle;
    }

    // Draw center circle
    Paint centerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius / 4, centerPaint);

    // Draw labels
    startAngle = 0;
    for (var item in data) {
      sweepAngle = (item['value'] / 100) * 360;

      // Calculate label position
      double angle = startAngle + sweepAngle / 2;
      double x = center.dx + (radius * 0.75 * cos(angle * (pi / 180)));
      double y = center.dy + (radius * 0.75 * sin(angle * (pi / 180)));

      // Draw label text
      TextPainter textPainter = TextPainter(
        text: TextSpan(
          text: '${item['value']}% \n ${item['label']}',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas,
          Offset(x - textPainter.width / 2, y - textPainter.height / 2));

      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class _LegendItem extends StatelessWidget {
  final String label;
  final Color color;

  _LegendItem({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            color: color,
          ),
        ),
        SizedBox(width: 8),
        Text(label),
      ],
    );
  }
}

class _SpendingCategory extends StatelessWidget {
  final IconData icon;
  final String label;
  final String amount;

  _SpendingCategory({
    required this.icon,
    required this.label,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: Text('\$$amount spent'),
    );
  }
}
