import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: ProfilePosition(),
    )
  );
}

class ProfilePosition extends StatelessWidget {
  const ProfilePosition({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: (){
            Navigator.pop(context);
          }, 
          icon: Icon(Icons.chevron_left, size: 35, color: Colors.black87)
        ),
        backgroundColor: Colors.grey[600],
        title: Text(
          'Uchiha Clan',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(15.0),
        child: Center(
          child: Card(
            color: const Color.fromARGB(244, 0, 0, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildImageVericell(),
                SizedBox(height: 30)
              ],
            ),
          ),
        ), 
      ),
    );
  }
}

Stack _buildImageVericell(){
  return Stack(
    clipBehavior: Clip.none,
    children: [
      Image.network(
        'https://i.pinimg.com/1200x/e4/b6/1d/e4b61d62b069aafb290cd257ac677c3c.jpg',
        width: double.infinity,
        height: 200,
      ),
      Positioned(
        left: 0,
        right: 0,
        bottom: -60,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(width: 4, color: const Color.fromARGB(255, 38, 47, 51)),
              ),
            child: const CircleAvatar(
              radius: 40,
              // maxRadius: 10,
              backgroundImage: NetworkImage(
                'https://preview.redd.it/anyone-else-think-long-haired-obito-looks-like-he-could-be-v0-0f09q50780ad1.jpg?width=1080&crop=smart&auto=webp&s=6e80df1fd68a0848baed5678338be8df3bac3b98',
              ),
            ),
          ),
        ) 
      )
    ],
  );
}