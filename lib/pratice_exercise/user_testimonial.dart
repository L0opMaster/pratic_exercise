import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: UserTestimonial(),
    )
  );
}

class UserTestimonial extends StatelessWidget {
  const UserTestimonial({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, size: 40, color: Colors.black,),
          onPressed: (){
            Navigator.pop(context);
          },
        ),
        title: Text(
          'User Testimonial',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(
            left: 10,
            right: 10
          ),
          child: Card(
            color: Color(0xFF6c5ce7),
            child: Padding(
              padding: const EdgeInsets.only(left:35.0, right: 35, top: 20, bottom: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '"  This is the best app I have ever ',
                    style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic, color: Colors.white70),
                  ),
                  Text(
                    'used. It\'s intuitive, beautiful, and',
                    style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic, color: Colors.white70),
                  ),
                  Text(
                    'has save me so much time. A',
                    style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic, color: Colors.white70),
                  ),
                  SizedBox(height: 10),
                  Text(
                    ' must-have!  " ',
                    style: TextStyle(fontSize: 20, fontStyle: FontStyle.italic, color: Colors.white70),
                  ),
                  SizedBox(
                    height: 30
                  ),
                  _buildUserProfile()
                ],
              ),
            ),
          ), 
        ),
      ),
    );
  }
}

Widget _buildUserProfile(){
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          color: Colors.white
        ),
        child: Icon(Icons.person, color: Colors.black45)
      ),
      SizedBox(width: 20),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sothy Vatanak',
            style: TextStyle(fontSize: 17, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          Text(
            'Verified Customer',
            style: TextStyle(fontSize: 15, color: Colors.white60),
          )
        ],
      )
    ],
  );
}
// Widget _buildUserProfile() {
//   return Row(
//     mainAxisSize: MainAxisSize.min, // This allows centering inside Column
//     children: [
//       Container(
//         width: 50,
//         height: 50,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(13),
//           color: Colors.white,
//         ),
//         child: Icon(Icons.person, color: Colors.black45),
//       ),
//       SizedBox(width: 20),
//       Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Sothy Vatanak',
//             style: TextStyle(
//               fontSize: 17,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Text(
//             'Verified Customer',
//             style: TextStyle(
//               fontSize: 15,
//               color: Colors.white60,
//             ),
//           ),
//         ],
//       ),
//     ],
//   );
// }
