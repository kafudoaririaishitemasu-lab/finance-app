import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  @override
  _NotificationsScreenState createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Notifications'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          NotificationItem(
            icon: Icons.calendar_today,
            title: 'TRANSACTIONS',
            message: 'You paid \$25 with your BofA credit card for Safeway.',
            time: '12 hours ago',
          ),
          NotificationItem(
            icon: Icons.money,
            title: 'SALARY RECEIVED',
            message: 'You received \$5,002 salary from your employer.',
            time: 'one day ago',
          ),
          NotificationItem(
            icon: Icons.trending_up,
            title: 'PORTFOLIO MILESTONE',
            message: 'Congratulations! Your net worth just surpassed \$10,000!',
            time: 'one day ago',
          ),
          NotificationItem(
            icon: Icons.chat_bubble,
            title: 'DIVIDEND RECEIVED',
            message: 'You received a dividend in the amount of @27.73 (from XLE)',
            time: 'one day ago',
          ),
          NotificationItem(
            icon: Icons.person_add,
            title: 'SHARES BOUGHT',
            message: 'You\'ve just bought 53 shares of \$NFLX for \$4,023',
            time: 'one day ago',
          ),
          NotificationItem(
            icon: Icons.money_off,
            title: 'DEPOSIT',
            message: 'Congratulations! Your net worth just surpassed \$10,000!',
            time: 'one day ago',
          ),
        ],
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String time;

  NotificationItem({
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon),
                SizedBox(width: 16.0),
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.0),
            Text(
              message,
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 4.0),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                time,
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}