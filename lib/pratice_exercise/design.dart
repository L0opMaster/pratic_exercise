import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: ProfileCard(),
    debugShowCheckedModeBanner: false,
  ));
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Updated Scaffold background
      appBar: AppBar(
        backgroundColor: Colors.red, // Updated AppBar color
        title: Row(
          children: const [
            Icon(Icons.chevron_left, size: 40),
            SizedBox(width: 70),
            Text(
              'Profile Card Design',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Card(
            clipBehavior: Clip.antiAlias,
            elevation: 10,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    // Banner Image with fallback
                    Image.network(
                      'https://www.krones.com/media/images/KHB_Product_Family_20230102_1240x826px.jpg',
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.broken_image, color: Colors.grey, size: 50),
                          ),
                        );
                      },
                    ),
                    // Profile Avatar Overlay
                    _buildOverlayImage(),
                  ],
                ),
                _buildVerticalText(),
                _buildBio(),
                _buildFollowStats(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Overlay Avatar with fallback icon
  Positioned _buildOverlayImage() {
    return Positioned(
      bottom: 9,
      left: 14,
      child: ClipOval(
        child: Image.network(
          'https://www.khmerbeverages.com/wp-content/uploads/2021/01/Hea-Petter.png',
          width: 80,
          height: 80,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: 80,
              height: 80,
              color: Colors.grey[300],
              child: const Icon(Icons.person, color: Colors.grey, size: 40),
            );
          },
        ),
      ),
    );
  }

  // Name and Handle
  Widget _buildVerticalText() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Hea Petter',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(
            '@ariacruz_designs',
            style: TextStyle(color: Colors.grey), // Handle color
          ),
        ],
      ),
    );
  }

  // Bio Section with hashtag in blue
  Widget _buildBio() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: Column(
        children: const [
          Text.rich(
            textAlign: TextAlign.justify,
            TextSpan(
              children: [
                TextSpan(
                  text: 'Passionate about crafting beautiful and functional UI designs. Always striving for ',
                ),
                TextSpan(
                  text: '#PixelPerfect',
                  style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                ),
                TextSpan(
                  text: ' experiences with a user-first mindset.',
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // Follow Stats
  Widget _buildFollowStats() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text.rich(
            TextSpan(
              children: const [
                TextSpan(
                  text: '20113  ',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                TextSpan(
                  text: 'Following',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 30),
          Text.rich(
            TextSpan(
              children: const [
                TextSpan(
                  text: '30500  ',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                TextSpan(
                  text: 'Followers',
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
