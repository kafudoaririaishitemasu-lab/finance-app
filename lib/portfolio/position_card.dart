import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PositionCard extends StatelessWidget {

  final double sharesValue;
  final double equityRate;
  final double avgCost;
  final double portfolioDiversity;
  final double todayReturnAmt;
  final double todayReturnPercent;
  final double totalReturnAmt;
  final double totalReturnPercent;

  PositionCard({
   required this.sharesValue,
   required this.equityRate,
   required this.avgCost,
   required this.portfolioDiversity,
   required this.todayReturnAmt,
   required this.todayReturnPercent,
   required this.totalReturnAmt,
   required this.totalReturnPercent,
});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('SHARES', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('EQUITY', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${sharesValue}', style: TextStyle(fontSize: 18)),
                Text('\$${equityRate}', style: TextStyle(fontSize: 18)),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('AVG COST', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('PORTFOLIO DIVERSITY',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${avgCost}', style: TextStyle(fontSize: 18)),
                Text('${portfolioDiversity}%', style: TextStyle(fontSize: 18)),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('TODAY\'S RETURN',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text('-\$${todayReturnAmt} (-${todayReturnPercent}%)',
                    style: TextStyle(fontSize: 16, color: Colors.red)),
              ],
            ),
            Container(
              height: 1,
              color: Colors.black26,
              margin: EdgeInsets.only(bottom: 5,top: 5),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('TOTAL RETURN',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Text('+\$${totalReturnAmt} (+${totalReturnPercent}%)',
                    style: TextStyle(fontSize: 16, color: Colors.green)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
