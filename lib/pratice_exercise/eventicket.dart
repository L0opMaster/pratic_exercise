import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: EvenTicket(),
    )
  );
}

class EvenTicket extends StatelessWidget {
  const EvenTicket({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(52, 73, 94, 1.0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF44236),
        title: Row(
          children: [
            Icon(Icons.chevron_left, size: 30),
            // SizedBox(width: 40),
            Center(
              child: Text(
                'Event Ticket esign',
                style: TextStyle(fontSize: 25, color: Colors.white),
              ),
            )
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Container(
            // width: 100,
            // height: 50,
            decoration: BoxDecoration(
              color:  Color.fromRGBO(236, 240, 241, 1.0),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              )
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildtitle(),
                _buildQr()
              ],
            ),
          ), 
        ),
      ),
    );
  }
}

Widget _buildtitle(){
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: const EdgeInsets.only(top:30.0, bottom: 30.0, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FLUTTER DEV MEETUP',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            SizedBox(height: 15),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Hosted by',
                  ),
                  TextSpan(
                    text: ' Coffee & Code',
                    style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0),fontSize: 13, fontWeight: FontWeight.bold)
                  )
                ]
              ) 
            ),
            SizedBox(height: 15),
            _builddate(),
          ],
        ),
      ),
    ],
  );
}

Widget _builddate(){
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('📅  Sept 28, 2025'),
      SizedBox(height: 10),
      Text('📍  124  Flutter Land'),
    ],
  );
}

Widget _buildQr(){
  return Padding(
    padding: const EdgeInsets.only(top:20.0, bottom: 30.0, right: 20),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      // mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          'Sep',
          style: TextStyle(fontSize: 15),
        ),
        Text('28',style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
        Image.network(
          'https://upload.wikimedia.org/wikipedia/commons/thumb/d/d0/QR_code_for_mobile_English_Wikipedia.svg/1024px-QR_code_for_mobile_English_Wikipedia.svg.png',
          width: 90,
          height: 90,  
        )
      ],
    ),
  );
}