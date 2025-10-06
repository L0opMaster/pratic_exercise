import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: TravelPost(),
    )
  );
}

class TravelPost extends StatelessWidget {
  const TravelPost({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(197, 190, 189, 189),
      appBar: AppBar(
        backgroundColor: Color(0xFFF44236),
        title: Row(
          children: [
            Icon(Icons.chevron_left, size: 30, opticalSize: 2, color: Colors.white,),
            SizedBox(width: 40),
            Text(
              style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
              'Travel Post Design',
            )
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Card(
            elevation: 10,
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Image.network('https://image.animationdigitalnetwork.com/license/naruto/tv2/web/eps344_1920x1080.jpg'),
                    _textoverlay(),
                  ],
                ),
                _buildprofile(),
                _builddescribtion()
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Positioned _textoverlay(){
  return Positioned(
    left: 10,
    bottom: 10,
    child: Column(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'The Great Ninja War\n',
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.w900,
                  color: const Color.fromARGB(255, 255, 255, 255),
                )
              ),
              TextSpan(
                text: 'The Ghost of Uchiha',
                style: TextStyle(
                  fontSize: 15, 
                  color: const Color.fromARGB(255, 255, 0, 21),
                  fontWeight: FontWeight.w400,
                  shadows: [
                    Shadow(
                        offset: Offset(1.0, 1.0),  // How far the shadow is shifted
                        blurRadius: 2.0,           // How soft the shadow is
                        color: const Color.fromARGB(255, 15, 15, 15),       // Shadow color
                    ),
                  ],
                )
            )
            ]
          ),
        )
      ],
    ) 
  );
}

Widget _buildprofile(){
    return Padding(
        padding: EdgeInsets.all(30),
        child: Row(
            children: [
                ClipOval(
                    child: Image.network(
                        'https://static.wikia.nocookie.net/fourworldseries/images/a/a1/Itachi_Uchiha.png/revision/latest/scale-to-width-down/1000?cb=20170606095251',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                    ),
                ),
                SizedBox(width: 20),
                _buildtitle()
            ],
        ),
    );
}

Widget _buildtitle(){
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Text(
                'Itach Uchiha',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            Text(
                'Posted 2 hours ago',
                style: TextStyle(color: const Color.fromARGB(68, 0, 0, 0), fontSize: 12),    
            )
        ],
    );
}

Widget _builddescribtion(){
    return Padding(
        padding: EdgeInsets.only(left: 12, right: 12, bottom: 20),
        child: Text.rich(
            textAlign: TextAlign.justify,
            TextSpan(
                children: [
                    TextSpan(
                        text: 'The Fourth Great Shinobi War in Naruto united all ninja villages to fight against ',
                        style: TextStyle(fontSize: 14)
                    ),
                    TextSpan(
                        text: 'Madara, Obito, and the Ten Tails',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, fontStyle: FontStyle.italic)
                    ),
                    TextSpan(
                        text: ', aiming to stop the Infinite Tsukuyomi and save the world.',
                        style: TextStyle(fontSize: 14)
                    ),
                ]
            )
        ),
    );
}