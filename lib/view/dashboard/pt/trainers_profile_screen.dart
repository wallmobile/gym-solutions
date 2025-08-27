import 'package:flutter/material.dart';

class TrainerProfilePage extends StatelessWidget {
  const TrainerProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Trainer Profile'),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(Icons.messenger), onPressed: () {}),
          IconButton(icon: Icon(Icons.call), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Image and Details
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://www.shutterstock.com/shutterstock/photos/2370221449/display_1500/stock-photo-portrait-of-cheerful-dietitian-in-lab-coat-pointing-at-fresh-fruits-and-vegetables-on-table-2370221449.jpg'), // Replace with actual image
            ),
            SizedBox(height: 10),
            Text(
              'Anjali Singh',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('NFS certified Nutrition and Fitness Consultant'),
            SizedBox(height: 10),

            // Tags/Skills
            Wrap(
              spacing: 8.0,
              children: [
                _buildTag('Weight Training'),
                _buildTag('Yoga'),
                _buildTag('Personal Training/Nutrition'),
                _buildTag('Pilates'),
                _buildTag('Nutrition'),
              ],
            ),
            SizedBox(height: 16),

            // Ratings and Experience
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: List.generate(5, (index) {
                    return Icon(
                      Icons.star,
                      color: index < 4 ? Colors.amber : Colors.grey,
                    );
                  }),
                ),
                SizedBox(width: 10),
                Text(
                  'Total Experience: 10 years',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
            SizedBox(height: 16),

            // Browse Membership Plans & Book Appointment Buttons
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius:BorderRadius.zero)
              ),
              onPressed: () {},
              child: Text('Browse Membership Plans',style: TextStyle(color: Colors.lightBlueAccent)),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius:BorderRadius.zero),
                backgroundColor: Colors.black, // Set black background
              ),
              onPressed: () {},
              child: Text('Book an Appointment',style: TextStyle(color: Colors.white),),
            ),
            SizedBox(height: 20),

            // Certificates and Awards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Certificates & Awards',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('See all'),
                ),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCertificateIcon('https://example.com/cert1.png'),
                  _buildCertificateIcon('https://example.com/cert2.png'),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Community & Transformations Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(

                  style:
                  ElevatedButton.styleFrom(
                      backgroundColor:Color(0xFF1c95ec),
                      shape:
                      RoundedRectangleBorder(borderRadius:BorderRadius.circular(30))
                  ),
                  onPressed: () {},
                  child: Text('Community',style:TextStyle(color:Colors.white),),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Color(0xFFf4f9fe)
                    ,
                    shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(30)),
                  ),
                  onPressed: () {},
                  child: Text('Transformations',style:TextStyle(color:Colors.grey)),
                ),
              ],
            ),
            SizedBox(height: 20),

            // Post Section
            _buildPost(
              'Anjali Singh',
              'https://hips.hearstapps.com/hmg-prod/images/heart-healthy-food-1580231690.jpg?crop=0.668xw:1.00xh;0.0849xw,0&resize=640:*', // Replace with actual image
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Ut sit amet dapibus dui.',
              '07 July 2023',
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0, // Set the current tab to "Home"
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Helper Widget to build tags
  Widget _buildTag(String text) {
    return Chip(
      label: Text(text),
      backgroundColor: Colors.blue.shade100,
    );
  }

  // Helper Widget to build Certificate Icons
  Widget _buildCertificateIcon(String imageUrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Card(
            shape: RoundedRectangleBorder(borderRadius:BorderRadius.zero),
            child:
            Text('SBS Academy Personal Trainer',style: TextStyle(color: Colors.black,),),
          ),

          SizedBox(height: 5),
          Text('Certificate'),
        ],
      ),
    );
  }

  // Helper Widget to build posts
  Widget _buildPost(String author, String imageUrl, String description, String date) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage('https://www.shutterstock.com/shutterstock/photos/2370221449/display_1500/stock-photo-portrait-of-cheerful-dietitian-in-lab-coat-pointing-at-fresh-fruits-and-vegetables-on-table-2370221449.jpg'), // Replace with actual image
            ),
            title: Text(author),
          ),
          Image.network(imageUrl), // Post image
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(description),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(date, style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),
    );
  }
}
