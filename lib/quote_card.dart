import 'package:flutter/material.dart';
//import 'quote.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key, required this.quote, required this.delete});

  final dynamic quote;
  final Function delete;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              quote.text,
              style: TextStyle(
                fontSize: 18.0,
                color: Color(0xFF9C6B3F),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6.0),
            Text(
              quote.author,
              style: TextStyle(fontSize: 14.0, color: Color(0xFF4A2C24)),
            ),
            SizedBox(height: 8.0),
            TextButton.icon(
              onPressed: () {
                delete();
              },
              label: Text(
                'Delete quote',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              icon: Icon(Icons.delete),
              style: TextButton.styleFrom(
                foregroundColor: Color(0xFF4A2C24),
                overlayColor: Color(0xFF9C6B3F),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
