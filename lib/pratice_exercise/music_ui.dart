import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: MusicUI(),
    )
  );
}

class MusicUI extends StatelessWidget {
  const MusicUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromARGB(255, 18, 18, 18),
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,
        leading: Icon(Icons.chevron_left, size: 35),
        title: Text('Music Player UI', style: TextStyle(fontSize: 25),)
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 10, right: 10),
        child: Center(
          child: Card(
            color: Color.fromARGB(255, 53, 53, 53),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 0, 0, 0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.0),
                          child: Image.network(
                            'https://i1.sndcdn.com/artworks-f27kvmh13yqzlt6D-fYLmmA-t500x500.jpg',
                            width: double.infinity,
                            height: 350,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: double.infinity,
                                height: 350,
                                color: Colors.black26,
                              );
                            },
                          ),
                        ),
                        Positioned(
                          left: 110,
                          top: 110,
                          child: Icon(Icons.music_note, color: const Color.fromARGB(255, 255, 255, 255), size: 120,)
                          
                        ),
                        Positioned(
                          left: 135,
                          top: 130,
                          child: Icon(Icons.play_circle, size: 80, color: const Color.fromARGB(115, 231, 230, 230),) 
                        )
                      ],
                    ),
                  ),
                  SizedBox(height: 20,),
                  Text(
                    'Zankyou Sanka',
                    style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.w700),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: 'by', style: TextStyle(color: const Color.fromARGB(255, 121, 116, 116))),
                        TextSpan(text: '  LiSA', style: TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.bold))
                      ] 
                    )
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
