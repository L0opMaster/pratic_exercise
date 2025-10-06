import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: ProductDesign(),
    ),
  );
}

class ProductDesign extends StatelessWidget {
  const ProductDesign({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF44236),
        title: Row(
          children: [
            Icon(Icons.chevron_left, size: 30),
            SizedBox(width: 30),
            Text(
              'Product Display Design',
            )
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          'https://avol.sg/cdn/shop/products/IMG_8704_539ce790-5997-4b5a-8cec-a4a2879ae0c3.jpg?v=1618842127',
                          fit: BoxFit.cover,
                          width: 100,
                          height: 120,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded( // 👈 This allows text to take remaining space
                        child: _buildbrandname(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildbrandname() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start, // ⬅️ Align all content to the right
    children: [
      Text(
        'Itachi Uchiha [ Transparent / Metallic ]',
        style: TextStyle(fontSize: 18),
        overflow: TextOverflow.visible,
        maxLines: 2,
        softWrap: true,
        // textAlign: TextAlign.center, // ⬅️ Align text within its line
      ),
      SizedBox(height: 5),
      Text(
        'Resin + PU',
        style: TextStyle(fontSize: 12, color: Color.fromARGB(110, 5, 5, 5)),
      ),
      SizedBox(height: 15),
      Row(
        children: [
          Icon(Icons.star, color: Colors.amber, size: 18),
          Icon(Icons.star, color: Colors.amber, size: 18),
          Icon(Icons.star, color: Colors.amber, size: 18),
          Icon(Icons.star, color: Colors.amber, size: 18),
          Icon(Icons.star, color: Colors.amber, size: 18),
        ],
      ),
      SizedBox(height: 20),
      Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '1200\$',
            style: TextStyle(decoration: TextDecoration.lineThrough),
          ),
          SizedBox(width: 10),
          Text(
            '699.99\$',
            style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontSize: 17),
          ),

        ],
      )
    ],
  );
}
