// import 'package:flutter/material.dart';
// import 'package:flutter_practic_exercise/pratice_exercise/card.dart';


// void main(List<String> args) {
//   runApp(
//     MaterialApp(
//       debugShowCheckedModeBanner: false, // optional: removes debug banner
//       home: FinancialSummary(),
//     ),
//   );
// }

// class FinancialSummary extends StatelessWidget {
//   const FinancialSummary({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFf5f6fa),
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: const Color(0xFF0abde3),
//         leading: IconButton(
//           icon: const Icon(Icons.chevron_left, size: 35, color: Colors.white),
//           onPressed: () {
//             Navigator.pop(context); 
//           },
//         ),
//         title: const Text(
//           'Financial Summary',
//           style: TextStyle(fontSize: 25, color: Colors.white),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 15),
//         child: Center(
//           child: Card(
//             elevation: 4,
//             shadowColor: const Color.fromARGB(183, 43, 43, 43),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.only(top: 18.0, bottom: 18.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(left: 18, right: 18, bottom: 10),
//                     child: Column(
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             _buildBalance(),
//                             _builLogo(),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                       ],
//                     ),
//                   ),
//                   Divider(thickness: 1, height: 2, color: const Color.fromARGB(167, 158, 158, 158)),
//                   SizedBox(
//                     height: 15
//                   ),
//                   _buildActivity(),
//                   SizedBox(
//                     height: 15
//                   ),
//                   _buildAction()
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _buildBalance() {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: const [
//       Text(
//         'Current Balance',
//         style: TextStyle(
//           fontSize: 18,
//           color: Colors.grey,
//         ),
//       ),
//       SizedBox(height: 10),
//       Text(
//         '\$1,250.75',
//         style: TextStyle(
//           fontSize: 30,
//           fontWeight: FontWeight.w800,
//         ),
//       ),
//     ],
//   );
// }

// ClipOval _builLogo() {
//   return ClipOval(
//     child: Image.network(
//       'https://i.pinimg.com/736x/a0/e7/72/a0e77257ae3d19554ea84eded8e3ded0.jpg',
//       height: 80,
//       width: 80,
//       fit: BoxFit.cover,
//     ),
//   );
// }

// Padding _buildActivity() {
//   return Padding(
//     padding: const EdgeInsets.only(left: 18, right: 18, top: 20, bottom: 20),
//     child: Text(
//       'Recent Activity',
//       style: TextStyle(
//         fontSize: 20,
//         fontWeight: FontWeight.bold
//       ),
//     ),
//   );
// }

// Widget _buildAction(){
//   return Padding(
//     padding: const EdgeInsets.only(left: 40.0, right: 18),
//     child: Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.circle, color: Colors.pink[400], size: 14),
//                 SizedBox(width: 20),
//                 Text(
//                   'Spotify Subscription',
//                   style: TextStyle(fontSize: 18, color: Colors.black54)
//                 )
//               ],
//             ),
//             Row(
//               children: [
//                 Text(
//                   '-\$ 9.99',
//                   style: TextStyle(fontSize: 18,color: Colors.pink[300], fontWeight: FontWeight.bold)
//                 )
//               ],
//             )
//           ],
//         ),
//         SizedBox(height: 35),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.circle, color: Colors.green[300], size: 14),
//                 SizedBox(width: 20),
//                 Text(
//                   'Client Payment',
//                   style: TextStyle(fontSize: 18, color: Colors.black54)
//                 )
//               ],
//             ),
//             Row(
//               children: [
//                 Text(
//                   '-\$ 300.000',
//                   style: TextStyle(fontSize: 18,color: Colors.green[300], fontWeight: FontWeight.bold)
//                 )
//               ],
//             )
//           ],
//         ),
//       ],
//     ),
//   );
// }


import 'package:flutter/material.dart';
import 'package:flutter_practic_exercise/pratice_exercise/card.dart'; // Adjust path if needed

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FinancialSummary(),
  ));
}

class FinancialSummary extends StatelessWidget {
  const FinancialSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf5f6fa),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFF0abde3),
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 35, color: Colors.white),
          onPressed: () {
            // Navigate to ProfileCardPage from card.dart
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileCardPage()),
            );
          },
        ),
        title: const Text(
          'Financial Summary',
          style: TextStyle(fontSize: 25, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Center(
          child: Card(
            elevation: 4,
            shadowColor: const Color.fromARGB(183, 43, 43, 43),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 18.0, bottom: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(left: 18, right: 18, bottom: 10),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildBalance(),
                            _buildLogo(),
                          ],
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                  const Divider(
                      thickness: 1,
                      height: 2,
                      color: Color.fromARGB(167, 158, 158, 158)),
                  const SizedBox(height: 15),
                  _buildActivity(),
                  const SizedBox(height: 15),
                  _buildAction(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildBalance() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
      Text(
        'Current Balance',
        style: TextStyle(fontSize: 18, color: Colors.grey),
      ),
      SizedBox(height: 10),
      Text(
        '\$1,250.75',
        style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
      ),
    ],
  );
}

ClipOval _buildLogo() {
  return ClipOval(
    child: Image.network(
      'https://i.pinimg.com/736x/a0/e7/72/a0e77257ae3d19554ea84eded8e3ded0.jpg',
      height: 80,
      width: 80,
      fit: BoxFit.cover,
    ),
  );
}

Padding _buildActivity() {
  return const Padding(
    padding: EdgeInsets.only(left: 18, right: 18, top: 20, bottom: 20),
    child: Text(
      'Recent Activity',
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
  );
}

Widget _buildAction() {
  return Padding(
    padding: const EdgeInsets.only(left: 40.0, right: 18),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.circle, color: Colors.pink[400], size: 14),
                const SizedBox(width: 20),
                const Text('Spotify Subscription',
                    style: TextStyle(fontSize: 18, color: Colors.black54)),
              ],
            ),
            Text('-\$9.99',
                style: TextStyle(
                    fontSize: 18,
                    color: Colors.pink[300],
                    fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 35),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.circle, color: Colors.green[300], size: 14),
                const SizedBox(width: 20),
                const Text('Client Payment',
                    style: TextStyle(fontSize: 18, color: Colors.black54)),
              ],
            ),
            Text('-\$300.00',
                style: TextStyle(
                    fontSize: 18,
                    color: Colors.green[300],
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    ),
  );
}
