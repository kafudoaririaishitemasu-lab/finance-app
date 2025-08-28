import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class ContactUsScreen extends StatelessWidget {
  final int _phoneNumber = 7463890034;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEFF5),
      appBar: AppBar(
        title: Text('Contact Us'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Our Address',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text('Parsa bazzar Patna - 804453, Bihar',style: TextStyle(fontSize: 15),),
            SizedBox(height: 16),
            Text(
              'E-Mail',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'agfinance2021@gmail.com',
              style: TextStyle(
                  fontSize: 15,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Contact number',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              '7463890034',
              style: TextStyle(
                fontSize: 15,
              ),
            ),
            Expanded(
              child: Container(),
            ),
            FloatingActionButton(
              backgroundColor: Colors.blue,
              onPressed: () {
                _launchDialer();
              },
              child: Icon(Icons.phone,color: Colors.white,),
            ),
          ],
        ),
      ),
    );
  }
  void _launchDialer() async {
    final url = 'tel:$_phoneNumber';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}