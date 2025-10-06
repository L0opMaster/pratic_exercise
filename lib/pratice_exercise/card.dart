import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ProfileCardPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class ProfileCardPage extends StatelessWidget {
  const ProfileCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF455A64), // Background blue-grey
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          'Profile Card Design',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Center(
        child: Card(
          color: const Color(0xFF37474F), // Dark card background
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Banner Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    'https://images8.alphacoders.com/994/thumb-1920-994023.png',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 20,
                        color: Colors.black26,
                        child: const Center(
                          child: Icon(Icons.broken_image, color: Colors.white54),
                        ),
                      );
                    },
                  ),
                ),

                // Profile Picture (overlapping)
                Transform.translate(
                  offset: const Offset(0, -40),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: 4, color: Color(0xFF37474F)),
                    ),
                    child: const CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(
                        'https://i.pinimg.com/736x/37/34/94/3734949ef3a2572d1ee0c6005b304f35.jpg',
                      ),
                    ),
                  ),
                ),

                // Space below profile image
                const SizedBox(height: 8),

                // Name
                const Text(
                  'Flutter Developer',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 16),

                // Stats Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    ProfileStat(number: '1,258', label: 'Posts'),
                    ProfileStat(number: '15.8K', label: 'Followers'),
                    ProfileStat(number: '789', label: 'Following'),
                  ],
                ),

                const SizedBox(height: 16),

                // Bio
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text.rich(
                    TextSpan(
                      text: 'Bio: ',
                      style: TextStyle(color: Colors.white),
                      children: [
                        TextSpan(text: 'Crafting beautiful apps with '),
                        TextSpan(
                          text: 'Flutter',
                          style: TextStyle(color: Colors.blueAccent),
                        ),
                        TextSpan(
                          text: '. Helping students learn layout design.',
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileStat extends StatelessWidget {
  final String number;
  final String label;

  const ProfileStat({
    super.key,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}


