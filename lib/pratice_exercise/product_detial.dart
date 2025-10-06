import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FocusShoesImage(),
    ),
  );
}

class FocusShoesImage extends StatelessWidget {
  const FocusShoesImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.redAccent,
        leading: Icon(Icons.chevron_left,size: 35),
        title: Text('Product Details Design'),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children:[ 
                ClipRect(
                  child: Image.network(
                    "https://i.ytimg.com/vi/f64GdOxJjPE/maxresdefault.jpg",
                    width: double.infinity,
                    height: 320,
                    fit: BoxFit.cover,
                  ),
                ),
                _builSalePosition()
              ]
            ),
            _builModel(),
            SizedBox(height: 10),
            _builDescriotion(),
            SizedBox(height: 30),
            _builPay()
          ],
        ),
      ),
    );
  }
}

Positioned _builSalePosition(){
  return Positioned(
    top: 30,
    left: 30,
    child: Container(
      width: 80,
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0x00000000).withOpacity(0.48),
            offset: Offset(0, 4),
            blurRadius: 9,
            spreadRadius: -1,
          )
        ]
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 10.0, right: 10, top: 5, bottom: 5),
          child: Text(
            'S A L E',
            style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ),
  );
}

Widget _builModel(){
  return Padding(
    padding: const EdgeInsets.only(left: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10.0, top: 5.0),
          child: Text(
            'Modern Armchair',
            style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold)
          ),
        ),
        Text(
          'Home & Decor',
          style: TextStyle(color: Colors.blueGrey[300], fontSize: 17),
        )
      ],
    ),
  );
}

Widget _builDescriotion(){
  return Padding(
    padding: EdgeInsets.only(left: 10, right: 10),
    child: Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 53, 69, 77),
        borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Description:',
            style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Text.rich(
              textAlign: TextAlign.justify,
              TextSpan(
                children: [
                  TextSpan(text: 'This chair combines a minimalist design with exceptional comfort.',
                  style: TextStyle(fontSize: 18, color: const Color.fromARGB(255, 214, 231, 240)),
                  ),
                  TextSpan(text: ' Perfect for any modern living space.',
                  style: TextStyle(fontSize: 18, color: const Color.fromARGB(255, 4, 245, 132), fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
                  )
                ]
              )
            ),
          ),
          SizedBox(height: 30),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: 'In Stock: ', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                TextSpan(text: '5 items lest', style: TextStyle(fontSize: 16, color: Colors.white38))
              ]
            )
          )
        ],
      ),
    ), 
  );
}

Widget _builPay(){
  return Padding(
    padding: EdgeInsets.only(left: 20),
    child: Text(
      'Price: \$249.99',
      style: TextStyle(fontSize: 25, color: Color(0xFF7FE6B7), fontWeight: FontWeight.w800),
    ), 
  );
}
