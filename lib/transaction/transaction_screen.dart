import 'package:finance_app/transaction/transaction_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEFF5),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text(
          'Transactions'
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(0),
        child: Container(
          child: Column(
            children: [
              TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'Proper SF Hotel San Francisco',
                amount: '\$55.00',
                amtDate: 'Mar30',
              ),
              TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'The Grind Cafe San Francisco',
                amount: '\$26.39',
                amtDate: 'Mar30',
              ),
              TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'Payment Received - Mark Cuban',
                amount: '\$14.99',
                amtDate: 'Mar29',
              ),TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'Prime Video *MW30c9AK',
                amount: '\$14.99',
                amtDate: 'Mar29',
              ),TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'Chez Maman West CA',
                amount: '\$72.00',
                amtDate: 'Mar29',
              ),TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'Netflix.com CA',
                amount: '\$7.99',
                amtDate: 'Mar29',
              ),TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'Payment Received - instamobile',
                amount: '\$99.00',
                amtDate: 'Mar29',
              ),TransactionCard(
                icon: Icon(Icons.store_mall_directory_rounded),
                title: 'Bank of America Credit Card Bill',
                amount: '\$1771.23',
                amtDate: 'Mar23',
              ),


            ],
          ),
        ),
      ),
    );
  }
}
