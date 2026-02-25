import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() => runApp(MaterialApp(home: QuoteList()));

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  State<QuoteList> createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {
  List<Quote> quotes = [
    Quote('Either you run the day, or the day runs you.', 'author1'),
    Quote('Be yourself; everyone else is already taken.', 'author2'),
    Quote('It is never too late to be what you might have been.', 'author3'),
  ];
  //------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF2EDE6),
      appBar: AppBar(
        title: Text('  Awesome Quotes  '),
        centerTitle: true,
        backgroundColor: Color(0xFFC9B29B),
      ),
      body: Column(
        children: quotes.map((quote) {
          return QuoteCard(
            quote: quote,
            delete: () {
              setState(() {
                quotes.remove(quote);
              });
            },
          );
        }).toList(),
      ),
    );
  }
}

// Extracted widgets
