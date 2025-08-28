import 'package:flutter/material.dart';

class NewsScreen extends StatefulWidget {
  @override
  _NewsScreenState createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('News'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 6.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStoryItem(
                  title: 'Why the worst may already be over for the global economy',
                  source: 'Bloomberg',
                  timeAgo: '9 hours ago',
                ),
                _buildStoryItem(
                  title: 'Boeing ended the week worth \$25 billion less than it started',
                  source: 'Quartz',
                  timeAgo: 'one day ago',
                ),
                _buildStoryItem(
                  title: 'Better economic data needed before Wall Street can rise back to all-time hi...',
                  source: 'CNBC',
                  timeAgo: '3 days ago',
                ),
                _buildStoryItem(
                  title: 'Apple Watch detects irregular heart beat in large U.S. study',
                  source: 'Reuters',
                  timeAgo: '3 days ago',
                ),
                _buildStoryItem(
                  title: 'Trump urges General Motors to reopen Ohio plant in tweet',
                  source: 'Reuters',
                  timeAgo: '12 days ago',
                ),
                _buildStoryItem(
                  title: 'Why the worst may already be over for the global economy',
                  source: 'Bloomberg',
                  timeAgo: '9 hours ago',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildStoryItem({
    required String title,
    required String source,
    required String timeAgo,
  }) {
    return Card(
      color: Colors.white,
      surfaceTintColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '$source · $timeAgo',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

