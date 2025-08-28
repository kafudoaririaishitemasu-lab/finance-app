import 'package:finance_app/more/more_page.dart';
import 'package:finance_app/portfolio/portfolio_screen.dart';
import 'package:finance_app/home/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../bank_account/bank_account_screen.dart';
import '../expense/expense _screen.dart';

class BottomNavigation extends StatefulWidget {
  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _current = 0;
  final List<Widget> tabs = [
    // Home Icon's Pag
    HomePage(),
    ExpensesScreen(),
    PortfolioScreen(),
    BankAccount(),
    MorePage(),
    ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: tabs[_current],
      bottomNavigationBar: _bottomNavigationBuilder(),
    );
  }

  //SearchBox Builder Method
  Widget searchBox() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: TextField(
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.all(0),
          prefixIcon: Icon(
            Icons.search,
            color: Color(0xFF3A3A3A),
            size: 20,
          ),
          prefixIconConstraints: BoxConstraints(maxHeight: 20, minWidth: 25),
          border: InputBorder.none,
          hintText: 'Search here..',
          hintStyle: TextStyle(color: Color(0xFF717171)),
        ),
      ),
    );
  }

  // BottomNavigationBar Builder Method
  BottomNavigationBar _bottomNavigationBuilder() {
    return BottomNavigationBar(
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.black,
      selectedFontSize: 11,
      currentIndex: _current,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.pie_chart_outline),
          label: 'Expenses',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.attach_money_sharp),
          label: 'Portfolio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.list_alt),
          label: 'Bank Accounts',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.more_horiz),
          label: 'more',
        ),
      ],
      onTap: (index) {
        setState(() {
          _current = index;
        });
      },
    );
  }
}
