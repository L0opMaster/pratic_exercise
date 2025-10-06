import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: RecipeCard(),
    )
  );
}

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFfbe9e7), // Updated background color
      appBar: AppBar(
        backgroundColor: Colors.red,
        leading: Icon(
          Icons.chevron_left,
          size: 25,
          color: Colors.white,
        ),
        centerTitle: true,
        title: Text(
          'Recipe Card Design',
          style: TextStyle(
            fontSize: 20,
            color: Colors.white
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(10.0),
        child: Center(
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Image.network(
                      'https://i.pinimg.com/1200x/26/3d/78/263d78a016b94f9b0d047cd6667ebeeb.jpg',
                      width: double.infinity,
                      height: 270,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 200, // Give it a height similar to image
                          color: Colors.grey[300],
                          child: Center(
                            child: Icon(
                              Icons.restaurant_menu,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned(
                      left: 15,
                      bottom: 10,
                      child: Text(
                        'Spicy Kimchi Ramen',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(3, 3),
                              blurRadius: 3,
                              color: const Color.fromARGB(255, 109, 109, 109).withOpacity(0.7),
                            )
                          ]
                        ),
                      )
                    )
                  ],
                ),
                _builtitle(),
                _foldingcontrol()
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _builtitle(){
  return Padding(
    padding: const EdgeInsets.all(15.0),
    child: Column(
      children: [
        Text(
          'This ramen recipe is so quick and easy to prepare thanks to Kikkoman Spicy Chilli Sauce for Kimch.',
          style: TextStyle(
            fontSize: 13,
            color: Colors.black54,
          ),
          textAlign: TextAlign.justify,
        )
      ],
    ),
  );
}

Widget _foldingcontrol(){
  return Padding(
    padding: const EdgeInsets.only(top: 0, left: 15, right: 15, bottom: 20),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Text('Prep Time',style: TextStyle(color: Colors.grey, fontSize: 14)),
            Text('10 min', style: TextStyle(fontWeight: FontWeight.w800))
          ],
        ),
        Column(
          children: [
            Text('Cook Time',style: TextStyle(color: Colors.grey, fontSize: 14)),
            Text('10 min',style: TextStyle(fontWeight: FontWeight.w800))
          ],
        ),
        Column(
          children: [
            Text('Servings',style: TextStyle(color: Colors.grey, fontSize: 14)),
            Text('4',style: TextStyle(fontWeight: FontWeight.w800))
          ],
        ),
      ],
    )
  );
}
