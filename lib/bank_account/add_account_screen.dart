import 'package:flutter/material.dart';

class LinkNewAccountScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text('Link New Account'),
      ),
      body: GridView.count(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        padding: EdgeInsets.all(11.0),
        children: [
          AccountItem(
            logo: AssetImage('assets/images/chasebank.jpg'),
            title: 'Chase Bank',
          ),
          AccountItem(
            logo: AssetImage('assets/images/fidelity.png'),
            title: 'Fidelity NetBenefits',
          ),
          AccountItem(
            logo: AssetImage('assets/images/wellfargo.png'),
            title: 'Wells Fargo Bank',
          ),
          AccountItem(
            logo: AssetImage('assets/images/vanguard.png'),
            title: 'Vanguard',
          ),
          AccountItem(
            logo: AssetImage('assets/images/fidelity.png'),
            title: 'Fidelity',
          ),
          AccountItem(
            logo: AssetImage('assets/images/capitalone.jpg'),
            title: 'Capital One',
          ),
          AccountItem(
            logo: AssetImage('assets/images/allyfinance.png'),
            title: 'Ally Financial',
          ),
          AccountItem(
            logo: AssetImage('assets/images/wealthfront.png'),
            title: 'Wealthfront',
          ),
          AccountItem(
            logo: AssetImage('assets/images/robinhood.png'),
            title: 'Robinhood',
          ),
          AccountItem(
            logo: AssetImage('assets/images/urbanrealstate.jpeg'),
            title: 'Real Estate',
          ),
          AccountItem(
            logo: AssetImage('assets/images/charlesschwab.png'),
            title: 'Charles Schwab',
          ),
          AccountItem(
            logo: AssetImage('assets/images/bankofamerica.png'),
            title: 'Bank of America',
          ),
          AccountItem(
            logo: AssetImage('assets/images/coinbase.webp'),
            title: 'Coinbase',
          ),
        ],
      ),
    );
  }
}

class AccountItem extends StatelessWidget {
  final AssetImage logo;
  final String title;

  const AccountItem({required this.logo, required this.title});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.grey,
      borderRadius: BorderRadius.circular(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: logo,
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(fontSize: 12.0),
            textAlign: TextAlign.center,
          ),
          SizedBox()
        ],
      ),
      onTap: (){

      },
    );
  }
}