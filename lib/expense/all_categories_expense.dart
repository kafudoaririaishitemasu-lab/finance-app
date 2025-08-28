import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'expense_item_card.dart';

class AllCategoriesExpense extends StatelessWidget {
  const AllCategoriesExpense({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
      ),
      body: Padding(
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
                  'All Spending Categories',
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
              // SizedBox(height: 3),
              // Container(
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: Colors.white,
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.zero,
              //       ),
              //       surfaceTintColor: Colors.white,
              //       foregroundColor: Colors.grey,
              //     ),
              //     child: Padding(
              //       padding: const EdgeInsets.symmetric(
              //         vertical: 15.0,
              //       ),
              //       child: Row(
              //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //         children: <Widget>[
              //           Text(
              //             'View all Categories',
              //             style: TextStyle(
              //               color: Colors.black54,
              //             ),
              //           ),
              //           Icon(
              //             Icons.arrow_forward_ios_rounded,
              //             color: Colors.black54,
              //           ),
              //         ],
              //       ),
              //     ),
              //     onPressed: () {
              //       Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //               builder: (context) => TransactionScreen()));
              //     },
              //   ),
              // ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
