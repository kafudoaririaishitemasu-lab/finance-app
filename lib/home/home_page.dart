import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'home_item_card.dart';
import 'package:charts_flutter/flutter.dart' as charts;

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<charts.Series<ChartData, String>> _seriesData = [];
  String _selectedDuration = "1W";

  @override
  void initState() {
    super.initState();
    _generateData(_selectedDuration);
  }

  void _generateData(String duration) {
    List<ChartData> data = [];
    if(duration == "1W"){
      data = [
        ChartData('Monday', 10),
        ChartData('Tuesday', 30),
        ChartData('Wednesday', 40),
        ChartData('Friday', 42),
        ChartData('Saturday', 45),
        ChartData('Sunday', 20),
      ];
    }
    else if (duration == "1M") {
      data = [
        ChartData("Week1", 10),
        ChartData("Week2", 20),
        ChartData("Week3", 31),
        ChartData("Week4", 12),

      ];
    }
    else if (duration == "3M") {
      data = [
        ChartData("Jan", 10),
        ChartData("Feb", 20),
        ChartData("Mar", 15),
      ];
    } else if (duration == "6M") {
      data = [
        ChartData("Jan", 5),
        ChartData("Feb", 15),
        ChartData("Mar", 10),
        ChartData("Apr", 25),
        ChartData("May", 18),
        ChartData("Jun", 22),
      ];
    }
    else if (duration == "1Y") {
      data = [
        ChartData("Jan", 5),
        ChartData("Feb", 15),
        ChartData("Mar", 10),
        ChartData("Apr", 25),
        ChartData("May", 18),
        ChartData("Jun", 22),
        ChartData("July", 32),
        ChartData("Aug", 37),
        ChartData("Sep", 39),
        ChartData("Nov", 40),
        ChartData("Dec", 47),
      ];
    }

    _seriesData = [
      charts.Series<ChartData, String>(
        id: "Sales",
        colorFn: (_, __) => charts.MaterialPalette.blue.shadeDefault,
        domainFn: (ChartData chartData, _) => chartData.month,
        measureFn: (ChartData chartData, _) => chartData.sales,
        data: data,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEFF5),
      appBar: AppBar(
        centerTitle: true,
        title: Text('Home'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Container(
                      height: 400,
                      child: charts.BarChart(
                        _seriesData,
                        animate: true,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedDuration = "1W";
                                _generateData(_selectedDuration);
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
                              foregroundColor: Colors.lightBlue,
                              minimumSize: Size(0, 30),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedDuration = "1M";
                                _generateData(_selectedDuration);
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
                              foregroundColor: Colors.lightBlue,
                              minimumSize: Size(0, 30),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedDuration = "3M";
                                _generateData(_selectedDuration);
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
                              foregroundColor: Colors.lightBlue,
                              minimumSize: Size(0, 30),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedDuration = "6M";
                                _generateData(_selectedDuration);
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
                              foregroundColor: Colors.lightBlue,
                              minimumSize: Size(0, 30),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _selectedDuration = "1Y";
                                _generateData(_selectedDuration);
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
                              foregroundColor: Colors.lightBlue,
                              minimumSize: Size(0, 30),
                            ),
                          ),
                        ],
                      ),
                    ),

                  ],
                ),
                height: 500,
                width: 400,
              ),
            ),
            // Cash section
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.only(top: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.0),
                      child: Text(
                        'Cash',
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    HomeCard(
                      image: AssetImage('assets/images/wealthfront.png'),
                      subtitle: 'WEALTHFRONT',
                      title: 'Personal Savings',
                      amount: '\$9,2875',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/bankofamerica.png'),
                      title: 'BofA Checkings',
                      subtitle: 'BANK OF AMERICA',
                      amount: '\$12,030',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/robinhood.png'),
                      title: 'Robinhood Cash',
                      subtitle: 'ROBINHOOD',
                      amount: '\$7,123',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/coinbase.webp'),
                      title: 'Coinbase USD',
                      subtitle: 'COINBASE PRO',
                      amount: '\$15,712',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/bankofamerica.png'),
                      title: 'BofA Checkings',
                      subtitle: 'BANK OF AMERICA',
                      amount: '\$12,030',
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.only(top: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.0),
                      child: Text(
                        'Investments',
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    HomeCard(
                      image: AssetImage('assets/images/wealthfront.png'),
                      subtitle: 'WEALTHFRONT',
                      title: 'Personal Investments',
                      amount: '\$9,2875',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/robinhood.png'),
                      title: 'Robinhood Personal',
                      subtitle: 'ROBINHOOD',
                      amount: '\$7,123',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/coinbase.webp'),
                      title: 'Personal crypto',
                      subtitle: 'Coinbase USD',
                      amount: '\$15,712',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/fidelity.png'),
                      title: '401(K)',
                      subtitle: 'FIDELITY',
                      amount: '\$12,030',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/charlesschwab.png'),
                      title: '231 Brokerage',
                      subtitle: 'Charles Schwab',
                      amount: '\$12,030',
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16.0,bottom: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.only(top: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.0),
                      child: Text(
                        'Liabilities',
                        style: TextStyle(
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    HomeCard(
                      image: AssetImage('assets/images/bankofamerica.png'),
                      title: 'Travel Credit card',
                      subtitle: 'BANK OF AMERICA',
                      amount: '\$12,030',
                    ),
                    SizedBox(height: 3),
                    HomeCard(
                      image: AssetImage('assets/images/americanexpress.webp'),
                      title: 'American Express Basic',
                      subtitle: 'ROBINHOOD',
                      amount: '\$7,123',
                    ),
                    SizedBox(height: 3),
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

class ChartData {
  final String month;
  final int sales;

  ChartData(this.month, this.sales);
}