import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MyApp()
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.purple,
          brightness: Brightness.light 
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
            )
          )
        )
      ),
      home: CardPosition(),
    );
  }
}

class CardPosition extends StatelessWidget {
  const CardPosition({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.chevron_left),
        title: Text('dd'),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Card(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  Image.network('https://static.wikia.nocookie.net/tes-mods/images/e/ef/Uchiha_Clan_mod.jpg/revision/latest?cb=20180227135538'),
                  Positioned(
                    left: 20,
                    bottom: 10,
                    child:ClipOval(
                      child: Image.network(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSIY991m1mZuZAfYI7ZxN7Djuk9K1VOyb4hKg&s',
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                    ) 
                  )
                ],
              ),
              Text(
                'Uchiha Clan',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              Text(
                '@uchiha_madara',
                style: TextStyle(
                  color: Colors.grey
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: ''
                    )
                  ]
                )
              )
            ],
          ),
        ),
      ),
    );
  }
}