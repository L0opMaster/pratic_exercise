import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: WeatherReport(),
    )
  );
}

class WeatherReport extends StatelessWidget {
  const WeatherReport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF487eb0),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xFF40739e),
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 35, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Weather Report',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.w600,
            color: Colors.black87
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(left: 10, right: 10),
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15)
            ),
            color: Color(0xFF4a86cf),
            child: Padding(
              padding: EdgeInsets.only(
                left: 30,
                right: 30,
                top: 30,
                bottom: 30
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildWeather(),
                  SizedBox(height: 40),
                  _buildListWeather()
                ],
              ), 
            )
          ),
        ),
      ),
    );
  }
}

Widget _buildWeather(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '☀️',
            style: TextStyle(fontSize: 55),
          ),
          SizedBox(
            width: 20,
          ),
          Column(
            children: [
              Text(
                'Sunny',
                style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold),
              ),
              Text(
                'Phnom Penh',
                style: TextStyle(fontSize: 17, color: Colors.white70),
              )
            ],
          )
        ],
      ),
      Row(
        children: [
          Text(
            '32°',
            style: TextStyle(fontSize: 55, color: const Color.fromARGB(216, 255, 255, 255)),
          )
        ],
      )
    ],
  );
}

Widget _buildListWeather(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Now',
            style: TextStyle(color: Colors.white54, fontSize: 17),
          ),
          SizedBox(height: 12),
          Text(
            '☀️',
            style: TextStyle(fontSize: 25),
          ),
          SizedBox(height: 12),
          Text(
            '32°',
            style: TextStyle(color: const Color.fromARGB(216, 255, 255, 255), fontWeight: FontWeight.bold, fontSize: 20),
          )
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '10AM',
            style: TextStyle(color: Colors.white54, fontSize: 17),
          ),
          SizedBox(height: 12),
          Text(
            '☀️',
            style: TextStyle(fontSize: 25),
          ),
          SizedBox(height: 12),
          Text(
            '33°',
            style: TextStyle(color: const Color.fromARGB(216, 255, 255, 255), fontWeight: FontWeight.bold, fontSize: 20),
          )
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '11AM',
            style: TextStyle(color: Colors.white54, fontSize: 17),
          ),
          SizedBox(height: 12),
          Text(
            ' 🌤️',
            style: TextStyle(fontSize: 25),
          ),
          SizedBox(height: 12),
          Text(
            '34°',
            style: TextStyle(color: const Color.fromARGB(216, 255, 255, 255), fontWeight: FontWeight.bold, fontSize: 20),
          )
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            '12PM',
            style: TextStyle(color: Colors.white54, fontSize: 17),
          ),
          SizedBox(height: 12),
          Text(
            ' ☁️',
            style: TextStyle(fontSize: 25),
          ),
          SizedBox(height: 12),
          Text(
            '33°',
            style: TextStyle(color: const Color.fromARGB(216, 255, 255, 255), fontWeight: FontWeight.bold, fontSize: 20),
          )
        ],
      ),
    ],
  );
}