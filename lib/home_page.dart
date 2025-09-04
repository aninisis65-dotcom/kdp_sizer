import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  final List<String> sizes = [
    "5 x 8 inch",
    "6 x 9 inch",
    "7 x 10 inch",
    "8 x 10 inch",
    "8.5 x 11 inch"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("KDP Book Sizes"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        itemCount: sizes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: ListTile(
              title: Text(
                sizes[index],
                style: TextStyle(fontSize: 18),
              ),
              trailing: Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailPage(size: sizes[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
