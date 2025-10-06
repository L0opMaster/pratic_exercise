import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: ProfileCard(),
    )
  );
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFF44236),
        leading: Icon(
          Icons.chevron_left,
          size: 40,
          color: const Color.fromARGB(132, 17, 17, 17),
        ),
        centerTitle: true,
        title: Text(
          'Profile Card esign',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),  
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(left: 20, right: 20),
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Image.network(
                      'https://wallpaperbat.com/img/8618744-uchiha-clan-symbol-wallpaper.jpg',
                    ),
                    _buildOverlayImage()
                  ],
                ),
                _buildVerticalText(),
                _buildtitle(),
                _buildSocial()
              ],
            ),
          ), 
        ),
      ),
    );
  }
}
Positioned _buildOverlayImage() {
  return Positioned(
    left: 14,
    bottom: 5,
    child: Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          fit: BoxFit.cover,
          image: NetworkImage(
            'https://static.wikia.nocookie.net/fourworldseries/images/a/a1/Itachi_Uchiha.png/revision/latest/scale-to-width-down/1000?cb=20170606095251',  
          )
        )
      ),
    ),
  );
}

Widget _buildVerticalText(){
  return Container(
    width: double.infinity,
    padding: EdgeInsets.only(left: 14, right: 14, top: 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Itachi Uchiha',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
        ),
        SizedBox(
          height: 5,
        ),
        Text(
          '@itachi_uchiha'
        )
      ],
    ),
  );
}

Widget _buildtitle(){
  return Padding(
    padding: const EdgeInsets.only(left: 16, right: 16, top: 12),
    child: Column(
      children: [
        Text.rich(
          textAlign: TextAlign.justify,
          TextSpan(
            children: [
              TextSpan(
                text: 'Being the best ist\'t all it\'s made out to be. When you have power you',
                style: TextStyle(
                  fontSize: 15
                )
              ),
              TextSpan(
                text: ' become arogant and isolated ',
                style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue
                )
              ),
              TextSpan(
                text: 'No matter how coveted and though-after you were in n the begining',
                style: TextStyle(
                  fontSize: 15
                )
              )
            ]
          )
        )
      ],
    ),
  );
}

Widget _buildSocial(){
  return Padding(
    padding: const EdgeInsets.only(left: 14, right: 14, top: 10, bottom: 14),
    child: Row(
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '20124 ',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)
              ),
              TextSpan(
                text: ' Following',
                style: TextStyle(color: const Color.fromARGB(111, 0, 0, 0))
              )
            ]
          )
        ),
        SizedBox(
          width: 20,
        ),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '12 ',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700) 
              ),
              TextSpan(
                text: 'Followers',
                style: TextStyle(color: const Color.fromARGB(111, 0, 0, 0))
              )
            ]
          ),
        )
      ],
    ),
  );
}
// Positioned _buildOverlayImage(){
//   return Positioned(
//     left: 10,
//     bottom: 10,
//     child: Image.network(
//       'https://static.wikia.nocookie.net/fourworldseries/images/a/a1/Itachi_Uchiha.png/revision/latest/scale-to-width-down/1000?cb=20170606095251',
//       width: 80,
//       height: 80,
//     ),
//   );
// }