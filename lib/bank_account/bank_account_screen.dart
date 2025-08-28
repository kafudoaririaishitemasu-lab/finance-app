import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'add_account_screen.dart';
import 'bank_account_card.dart';
import '../home/home_item_card.dart';

class BankAccount extends StatefulWidget {

  @override
  State<BankAccount> createState() => _BankAccountState();
}

class _BankAccountState extends State<BankAccount> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text(
          'Bank Accounts'
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.only(top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BankCard(
                            image: AssetImage('assets/images/wealthfront.png'),
                            subtitle: 'WEALTHFRONT',
                            title: 'Personal Investment',
                            amount: '\$9,2875',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/robinhood.png'),
                            title: 'Robinhood Personal',
                            subtitle: 'ROBINHOOD',
                            amount: '\$7,123',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/coinbase.webp'),
                            title: 'Personal Crypto',
                            subtitle: 'COINBASE PRO',
                            amount: '\$15,712',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/fidelity.png'),
                            title: '401(K)',
                            subtitle: 'FIDELITY',
                            amount: '\$12,030',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/charlesschwab.png'),
                            title: '231 Brokerage',
                            subtitle: 'Charles Schwab',
                            amount: '\$12,030',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/bankofamerica.png'),
                            title: 'Travel Credit Card',
                            subtitle: 'BANK OF AMERICA',
                            amount: '\$12,030',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/americanexpress.webp'),
                            title: 'American Express Basic',
                            subtitle: 'ROBINHOOD',
                            amount: '\$7,123',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/americanexpress.webp'),
                            title: 'American Express Basic',
                            subtitle: 'ROBINHOOD',
                            amount: '\$7,123',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/americanexpress.webp'),
                            title: 'American Express Basic',
                            subtitle: 'ROBINHOOD',
                            amount: '\$7,123',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/americanexpress.webp'),
                            title: 'American Express Basic',
                            subtitle: 'ROBINHOOD',
                            amount: '\$7,123',
                          ),
                          SizedBox(height: 10),
                          BankCard(
                            image: AssetImage('assets/images/americanexpress.webp'),
                            title: 'American Express Basic',
                            subtitle: 'ROBINHOOD',
                            amount: '\$7,123',
                          ),
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                ],
              ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 0,bottom: 30,right: 20),
            child: Align(
              alignment: Alignment.bottomRight,
              child: ElevatedButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => LinkNewAccountScreen()));
                },
                child: Text(
                  '+',
                  style: TextStyle(
                    fontSize: 40,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  surfaceTintColor: Colors.white,
                  foregroundColor: Colors.white,
                  shadowColor: Colors.black,
                  minimumSize: Size(50,50),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
