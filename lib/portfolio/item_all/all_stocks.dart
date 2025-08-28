import 'package:finance_app/portfolio/item_all/portfolio_item-card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class AllStocks extends StatefulWidget {
  const AllStocks({super.key});

  @override
  State<AllStocks> createState() => _AllStocksState();
}

class _AllStocksState extends State<AllStocks> {

  late List<_ChartData> chartData;
  String _selectedDuration = "1W";


  @override
  void initState() {
    super.initState();
    _generateChart(_selectedDuration);
  }

  void _generateChart(String duration){
    if(duration == '1W'){
      chartData = [
        _ChartData(1, 6),
        _ChartData(2, 2),
        _ChartData(3, 6),
        _ChartData(4, 13),
        _ChartData(5, 8),
        _ChartData(6, 9),
        _ChartData(7, 6),
      ];
    }
    else if(duration == '1M'){
      chartData = [
        _ChartData(1, 15),
        _ChartData(2, 25),
        _ChartData(3, 20),
        _ChartData(5, 30),
        _ChartData(6, 33),
        _ChartData(7, 35),
        _ChartData(8, 37),
        _ChartData(9, 31),
        _ChartData(10, 29),
        _ChartData(11, 31),
        _ChartData(12, 36),
        _ChartData(13, 39),
        _ChartData(14, 41),
        _ChartData(15, 45),
        _ChartData(15, 43),
        _ChartData(16, 40),
        _ChartData(17, 45),
        _ChartData(18, 67),
        _ChartData(19, 54),
        _ChartData(20, 58),
        _ChartData(21, 59),
        _ChartData(22, 61),
        _ChartData(23, 76),
        _ChartData(24, 78),
        _ChartData(25, 45),
        _ChartData(26, 34),
        _ChartData(27, 20),
        _ChartData(28, 12),
        _ChartData(29, 46),
        _ChartData(30, 78),
        _ChartData(31, 90),
      ];
    } else if (duration == '3M') {
      chartData = [
        _ChartData(1, 15),
        _ChartData(2, 25),
        _ChartData(3, 20),
        _ChartData(5, 30),
        _ChartData(6, 33),
        _ChartData(7, 35),
        _ChartData(8, 29),
        _ChartData(9, 21),
        _ChartData(10, 15),
        _ChartData(11, 21),
        _ChartData(12, 26),
      ];
    } else if (duration == '6M') {
      chartData = [
        _ChartData(1, 15),
        _ChartData(2, 25),
        _ChartData(3, 20),
        _ChartData(5, 30),
        _ChartData(6, 33),
        _ChartData(7, 35),
        _ChartData(8, 37),
        _ChartData(9, 31),
        _ChartData(10, 29),
        _ChartData(11, 31),
        _ChartData(12, 36),
        _ChartData(13, 39),
        _ChartData(14, 41),
        _ChartData(15, 45),
        _ChartData(15, 43),
        _ChartData(16, 40),
        _ChartData(17, 45),
        _ChartData(18, 67),
        _ChartData(19, 54),
        _ChartData(20, 58),
        _ChartData(21, 59),
        _ChartData(22, 61),
        _ChartData(23, 76),
        _ChartData(24, 78),
      ];
    }
    else if (duration == '1Y') {
      chartData = [
        _ChartData(1, 40),
        _ChartData(2, 67),
        _ChartData(3, 79),
        _ChartData(5, 89),
        _ChartData(6, 56),
        _ChartData(7, 23),
        _ChartData(8, 86),
        _ChartData(9, 81),
        _ChartData(10, 90),
        _ChartData(11, 31),
        _ChartData(12, 57),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text(
            'Your Stocks',
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 400,
              child: SfCartesianChart(
                title: ChartTitle(text: '\$10,263'),
                primaryXAxis: CategoryAxis(
                  majorGridLines: MajorGridLines(width: 0),
                ),
                primaryYAxis: NumericAxis(
                  majorGridLines: MajorGridLines(width: 0),
                ),
                series: <ChartSeries<_ChartData, String>>[
                  LineSeries<_ChartData, String>(
                    dataSource: chartData,
                    xValueMapper: (_ChartData data, _) => data.x.toString(),
                    yValueMapper: (_ChartData data, _) => data.y,
                    color: Colors.orange,
                    width: 2,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedDuration = "1W";
                        _generateChart(_selectedDuration);
                      });
                    },
                    child: Text(
                      "1W",
                      style: TextStyle(
                        color: Colors.black87,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      shadowColor: Colors.grey,
                      surfaceTintColor: Colors.white,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orangeAccent,
                      minimumSize: Size(0, 30),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedDuration = "1M";
                        _generateChart(_selectedDuration);
                      });
                    },
                    child: Text(
                      "1M",
                      style: TextStyle(
                        color: Colors.black87,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      shadowColor: Colors.grey,
                      surfaceTintColor: Colors.white,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orangeAccent,
                      minimumSize: Size(0, 30),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedDuration = "3M";
                        _generateChart(_selectedDuration);
                      });
                    },
                    child: Text(
                      "3M",
                      style: TextStyle(
                        color: Colors.black87,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      shadowColor: Colors.grey,
                      surfaceTintColor: Colors.white,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orangeAccent,
                      minimumSize: Size(0, 30),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedDuration = "6M";
                        _generateChart(_selectedDuration);
                      });
                    },
                    child: Text(
                      "6M",
                      style: TextStyle(
                        color: Colors.black87,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      shadowColor: Colors.grey,
                      surfaceTintColor: Colors.white,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orangeAccent,
                      minimumSize: Size(0, 30),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedDuration = "1Y";
                        _generateChart(_selectedDuration);
                      });
                    },
                    child: Text(
                      "1Y",
                      style: TextStyle(
                        color: Colors.black87,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      shadowColor: Colors.grey,
                      surfaceTintColor: Colors.white,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orangeAccent,
                      minimumSize: Size(0, 30),
                    ),
                  ),
                ],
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
                      name: 'Facebook',
                      ticker: 'GOOG',
                      percentage: 2.4,
                    ),
                    SizedBox(height: 10,),
                    StockItem(
                      image: Image.asset('assets/images/amazon.png',width: 40),
                      name: 'Facebook',
                      ticker: 'AMZN',
                      percentage: 2.4,
                    ),
                    SizedBox(height: 10,),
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

class _ChartData {
  _ChartData(this.x, this.y);
  final int x;
  final double y;
}
