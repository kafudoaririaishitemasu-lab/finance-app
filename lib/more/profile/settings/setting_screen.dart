import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _allowPushNotifications = true;
  bool _notifyOnTransactions = false;
  bool _breakingNewsNotifications = false;
  bool _netWorthMilestones = false;
  bool _allowLocationAccess = false;
  bool _stocksDropsOf5 = false;
  bool _stocksIncreasesOf5 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Settings'),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Save'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: ListView(
          children: [
            Container(
                color: Color(0xFFD6D6D6),
                height: 40,
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: const Text(
                    'GENERAL SETTINGS',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 16.0),
            SwitchListTile(
              title: const Text('Allow Push Notifications'),
              value: _allowPushNotifications,
              onChanged: (value) {
                setState(() {
                  _allowPushNotifications = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Notify on any transactions'),
              value: _notifyOnTransactions,
              onChanged: (value) {
                setState(() {
                  _notifyOnTransactions = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Breaking news notifications'),
              value: _breakingNewsNotifications,
              onChanged: (value) {
                setState(() {
                  _breakingNewsNotifications = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Net worth milestones'),
              value: _netWorthMilestones,
              onChanged: (value) {
                setState(() {
                  _netWorthMilestones = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Allow Location Access'),
              value: _allowLocationAccess,
              onChanged: (value) {
                setState(() {
                  _allowLocationAccess = value;
                });
              },
            ),
            const SizedBox(height: 16.0),
            Container(
              color: Color(0xFFD6D6D6),
              height: 40,
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: const Text(
                  'STOCK NOTIFICATION',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            SwitchListTile(
              title: const Text('Stocks drops of 5%'),
              value: _stocksDropsOf5,
              onChanged: (value) {
                setState(() {
                  _stocksDropsOf5 = value;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Stocks increases of 5%'),
              value: _stocksIncreasesOf5,
              onChanged: (value) {
                setState(() {
                  _stocksIncreasesOf5 = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}