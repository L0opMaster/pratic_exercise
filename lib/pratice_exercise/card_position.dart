// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MaterialApp(
//     home: ProfileCardPage(),
//     debugShowCheckedModeBanner: false,
//   ));
// }

// class ProfileCardPage extends StatelessWidget {
//   const ProfileCardPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF455A64),
//       appBar: AppBar(
//         backgroundColor: Colors.red,
//         centerTitle: true,
//         leading: const Icon(Icons.arrow_back, color: Colors.black),
//         title: const Text(
//           'Profile Card Design',
//           style: TextStyle(color: Colors.black),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Card(
//           color: const Color(0xFF37474F),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           elevation: 8,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Stack with banner and positioned profile picture
//                 Stack(
//                   clipBehavior: Clip.none,
//                   children: [
//                     // Banner image
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(12),
//                       child: Image.network(
//                         'https://images8.alphacoders.com/994/thumb-1920-994023.png',
//                         height: 220,
//                         width: double.infinity,
//                         fit: BoxFit.cover,
//                         errorBuilder: (context, error, stackTrace) {
//                           return Container(
//                             height: 120,
//                             color: Colors.black26,
//                             child: const Center(
//                               child: Icon(Icons.broken_image, color: Colors.white54),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
        
//                     // Positioned profile picture
//                     Positioned(
//                       bottom: -40,
//                       left: 0,
//                       right: 0,
//                       child: Center(
//                         child: Container(
//                           padding: const EdgeInsets.all(4),
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             border: Border.all(width: 4, color: Color.fromARGB(255, 7, 156, 231)),
//                           ),
//                           child: const CircleAvatar(
//                             radius: 40,
//                             backgroundImage: NetworkImage(
//                               'https://i.pinimg.com/736x/37/34/94/3734949ef3a2572d1ee0c6005b304f35.jpg',
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
        
//                 const SizedBox(height: 48), // Space below the overlapped avatar
        
//                 // Name
//                 const Text(
//                   'Flutter Developer',
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
        
//                 const SizedBox(height: 16),
        
//                 // Stats Row
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: const [
//                     ProfileStat(number: '1,258', label: 'Posts'),
//                     ProfileStat(number: '15.8K', label: 'Followers'),
//                     ProfileStat(number: '789', label: 'Following'),
//                   ],
//                 ),
        
//                 const SizedBox(height: 16),
        
//                 // Bio
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 8.0),
//                   child: Text.rich(
//                     TextSpan(
//                       text: 'Bio: ',
//                       style: TextStyle(color: Colors.white),
//                       children: [
//                         TextSpan(text: 'Crafting beautiful apps with '),
//                         TextSpan(
//                           text: 'Flutter',
//                           style: TextStyle(color: Colors.blueAccent),
//                         ),
//                         TextSpan(
//                           text: '. Helping students learn layout design.',
//                         ),
//                       ],
//                     ),
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: Colors.white70,
//                     ),
//                   ),
//                 ),
        
//                 const SizedBox(height: 16),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class ProfileStat extends StatelessWidget {
//   final String number;
//   final String label;

//   const ProfileStat({
//     super.key,
//     required this.number,
//     required this.label,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           number,
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: 18,
//             color: Colors.white,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             color: Colors.white54,
//             fontSize: 14,
//           ),
//         ),
//       ],
//     );
//   }
// }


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
      backgroundColor: Color(0xFF455A64),
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(Icons.chevron_left, size: 35, color: Colors.white70),
        backgroundColor: Colors.redAccent,
        title: Text('Profile Card Design'),
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Card(
          color: const Color.fromARGB(255, 38, 47, 51),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipRRect(
                    child: Image.network(
                    'https://images8.alphacoders.com/994/thumb-1920-994023.png',
                    width: double.infinity,
                    fit: BoxFit.cover,
                    height: 220,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 220,
                          color: Colors.black26,
                          child: const Center(
                            child: Icon(Icons.broken_image, color: Colors.white54),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: -40,
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(width: 4, color: const Color.fromARGB(255, 38, 47, 51)),
                        ),
                        child: const CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(
                            'https://i.pinimg.com/736x/37/34/94/3734949ef3a2572d1ee0c6005b304f35.jpg',
                          ),
                        ),
                      ),
                    )  
                  )
                ],
              ),
              SizedBox(height: 56),
              const Text(
                'Flutter Developer',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                width: 400,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Text('1,258', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),),
                        Text('Posts', style: TextStyle(color: Colors.blueGrey),),
                      ],
                    ),
                    Column(
                      children: [
                        Text('15.8K', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        Text('Followers', style: TextStyle(color: Colors.blueGrey)),
                      ],
                    ),
                    Column(
                      children: [
                        Text('789', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        Text('Followings', style: TextStyle(color: Colors.blueGrey)),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
                child: Text.rich(
                  textAlign: TextAlign.justify,
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'They\'re two sides of the same coin... To',
                        style: TextStyle(color: Colors.blueGrey, fontSize: 16)
                      ),
                      TextSpan(
                        text: ' protect',
                        style: TextStyle(color: const Color.fromARGB(255, 2, 171, 255), fontSize: 16, fontWeight: FontWeight.bold)
                      ),
                      TextSpan(
                        text: ' something... another must be ',
                        style: TextStyle(color: Colors.blueGrey, fontSize: 16)
                      ),
                      TextSpan(
                        text: ' sacrificed',
                        style: TextStyle(color: const Color.fromARGB(255, 2, 171, 255), fontSize: 16, fontWeight: FontWeight.bold)
                      ),
                      TextSpan(
                        text: '.',
                        style: TextStyle(color: Colors.blueGrey, fontSize: 16)
                      ),
                    ] 
                  )
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}