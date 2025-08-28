import 'dart:math';
import 'package:flutter/material.dart';
import 'item_all/all_crypto.dart';
import 'item_all/all_stocks.dart';
import 'item_all/portfolio_item-card.dart';
class PortfolioScreen extends StatefulWidget {
  @override
  _PortfolioScreenState createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEFF5),
      appBar: AppBar(
        centerTitle: true,
        title: Text('Portfolio'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              // Pie Chart
              Padding(
                padding: const EdgeInsets.all(0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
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
                            {'label': 'Stocks', 'value': 25, 'color': Colors.orange},
                            {'label': 'Bonds', 'value': 19, 'color': Colors.lightGreen},
                            {'label': 'Real state', 'value': 30, 'color': Color(0xFFFFC107)},
                            {'label': 'Cash', 'value': 10, 'color': Colors.lightBlue},
                            {'label': 'Crypto', 'value': 10, 'color': Color(0xFFCE93D8)},
                            {'label': 'Gold', 'value': 18, 'color': Color(0xFFFF7053)},
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _LegendItem(label: 'Stocks', color: Colors.orange),
                            _LegendItem(label: 'Bonds', color: Colors.lightGreen),
                            _LegendItem(label: 'Real state', color: Color(0xFFFFC107)),
                            _LegendItem(label: 'Cash', color: Colors.lightBlue),
                            _LegendItem(label: 'Crypto', color: Color(0xFFCE93D8)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Stock List
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.all(5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Stocks',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      StockItem(
                        image: Image.asset('assets/images/twitter.webp',width: 40),
                        name: 'Twitter',
                        ticker: 'TWTR',
                        percentage: 0.25,
                      ),
                      SizedBox(height: 10,),
                      StockItem(
                        image: Image.asset('assets/images/facebook.webp',width: 40),
                        name: 'Facebook',
                        ticker: 'FB',
                        percentage: 2.4,
                      ),
                      SizedBox(height: 10,),
                      StockItem(
                        image: Image.asset('assets/images/netflix.png',width: 40),
                        name: 'Netflix',
                        ticker: 'NFLX',
                        percentage: 1.43,
                      ),
                      SizedBox(height: 10,),
                      StockItem(
                        image: Image.asset('assets/images/google.png',width: 40),
                        name: 'Google',
                        ticker: 'GOOG',
                        percentage: 2.4,
                      ),
                      SizedBox(height: 10,),
                      StockItem(
                        image: Image.asset('assets/images/amazon.png',width: 40),
                        name: 'Amazon',
                        ticker: 'AMZN',
                        percentage: 2.4,
                      ),
                      SizedBox(height: 10,),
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
                              vertical: 12.0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  'View all Stocks',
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
                            Navigator.push(context, MaterialPageRoute(builder: (context) => AllStocks()));
                          },
                        ),
                      ),
                      SizedBox(height: 12,),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.all(5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Cryptocurrencies',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      StockItem(
                        image: Image.asset('assets/images/bitcoin.png',width: 40),
                        name: 'Bitcoin',
                        ticker: 'BTC',
                        percentage: 5.25,
                      ),
                      SizedBox(height: 10,),
                      StockItem(
                        image: Image.asset('assets/images/ethereum.png',width: 40),
                        name: 'Ethereum',
                        ticker: 'BTC',
                        percentage: 2.65,
                      ),
                      SizedBox(height: 10,),
                      StockItem(
                        image: Image.asset('assets/images/litecoin.png',width: 45),
                        name: 'Litecoin',
                        ticker: 'BTC',
                        percentage: 7.95,
                      ),
                      SizedBox(height: 10,),
                      StockItem(
                        image: Image.asset('assets/images/bitcoincash.png',width: 40),
                        name: 'Bitcoin Cash',
                        ticker: 'BTC',
                        percentage: 8.43,
                      ),
                      SizedBox(height: 10,),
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
                              vertical: 12.0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  'View all Crypto',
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
                            Navigator.push(context, MaterialPageRoute(builder: (context) => AllCrypto()));
                          },
                        ),
                      ),
                      SizedBox(height: 12,),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 6.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10,left: 5),
                          child: Text(
                            'Top Stories',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        _buildStoryItem(
                          title: 'Why the worst may already be over for the global economy',
                          source: 'Bloomberg',
                          timeAgo: '9 hours ago',
                        ),
                        _buildStoryItem(
                          title: 'Boeing ended the week worth \$25 billion less than it started',
                          source: 'Quartz',
                          timeAgo: 'one day ago',
                        ),
                        _buildStoryItem(
                          title: 'Better economic data needed before Wall Street can rise back to all-time hi...',
                          source: 'CNBC',
                          timeAgo: '3 days ago',
                        ),
                        _buildStoryItem(
                          title: 'Apple Watch detects irregular heart beat in large U.S. study',
                          source: 'Reuters',
                          timeAgo: '3 days ago',
                        ),
                        _buildStoryItem(
                          title: 'Trump urges General Motors to reopen Ohio plant in tweet',
                          source: 'Reuters',
                          timeAgo: '12 days ago',
                        ),
                        _buildStoryItem(
                          title: 'Why the worst may already be over for the global economy',
                          source: 'Bloomberg',
                          timeAgo: '9 hours ago',
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildStoryItem({
    required String title,
    required String source,
    required String timeAgo,
  }) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '$source · $timeAgo',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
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

    canvas.drawCircle(center, radius / 3, centerPaint);

    // Draw labels
    startAngle = 0;
    for (var item in data) {
      sweepAngle = (item['value'] / 100) * 360;

      // Calculate label position
      double angle = startAngle + sweepAngle / 1.6;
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
      textPainter.paint(canvas, Offset(x - textPainter.width / 2, y - textPainter.height / 2));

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


