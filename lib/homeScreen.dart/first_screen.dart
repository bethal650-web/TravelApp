import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sample_project/auth/login_screen.dart';
import 'package:flutter_sample_project/homeScreen.dart/second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

FirebaseAuth auth = FirebaseAuth.instance;

class _FirstScreenState extends State<FirstScreen> {
  void logout() async {
    try {
      await auth.signOut();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  int selectedIndex = 0;
  final List<String> categories = [
    "All",
    "Beach",
    "Island",
    "City",
    "Countries",
    "places",
    "Historic places",
  ];
  List<Map<String, String>> destinations = [
    {
      "image": "assets/image1.jpg",
      "location": "Indonesia",
      "title": "Bali Paradise Escape",
      "rating": "4.8",
    },
    {
      "image": "assets/image2.jpg",
      "location": "Switzerland",
      "title": "Swiss Mountain View",
      "rating": "4.9",
    },
    {
      "image": "assets/image3.jpg",
      "location": "Turkey",
      "title": "Istanbul Adventure",
      "rating": "4.7",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 221, 221, 226),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.travel_explore_outlined,
                      color: const Color.fromARGB(255, 5, 2, 81),
                      size: 45,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'hello,Traveller',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text(
                          'Where to next?',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: const Color.fromARGB(255, 9, 5, 85),
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        logout();
                      },
                      icon: Icon(
                        Icons.logout_outlined,
                        color: const Color.fromARGB(255, 1, 11, 19),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,

                    fillColor: Colors.grey[200],

                    hintText: "Search destinations,countries...",
                    suffixIcon: Container(
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 14, 12, 116),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.tune_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),

                    prefixIcon: Icon(Icons.search),

                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 5),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color.fromARGB(255, 8, 5, 72)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 15),
                Container(
                  height: 130,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 12, 5, 69),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'TRIP COUNTDOWN',
                          style: TextStyle(color: Colors.blueAccent),
                        ),
                        Text(
                          'The Trip Countdown is \nMy Favorite Part ✨',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                        Text(
                          'Watch the countdown →',
                          style: TextStyle(color: Colors.blueAccent),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      'Popular Destinations',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See all >',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: destinations.length,

                    itemBuilder: (context, index) {
                      return Container(
                        width: 180,
                        margin: const EdgeInsets.only(right: 12),
                        child: Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: AssetImage(
                                    destinations[index]["image"]!,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [Colors.transparent, Colors.black54],
                                ),
                              ),
                            ),

                            Positioned(
                              top: 12,
                              right: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white70,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 13,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(destinations[index]["rating"]!),
                                  ],
                                ),
                              ),
                            ),

                            Positioned(
                              bottom: 40,
                              left: 12,
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.location_on,
                                    color: Colors.white,
                                    size: 13,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    destinations[index]["location"]!,
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ],
                              ),
                            ),

                            Positioned(
                              bottom: 12,
                              left: 12,
                              child: Text(
                                destinations[index]["title"]!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 13),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      'All Packages',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        '6 trips',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SecondScreen()),
                    );
                  },
                  child: customCard(
                    image: 'assets/image4.jpg',
                    title: 'Bali Paradise Escape',
                    subtitle: 'Indonesia',
                    price: '\$99000',
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: customCard(
                    image: 'assets/image1.jpg',
                    title: 'Nathia Gali',
                    subtitle: 'Pakistan',
                    price: '\$7000',
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: customCard(
                    image: 'assets/image2.jpg',
                    title: 'Effile Tower',
                    subtitle: 'Farance',
                    price: '\$60000',
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: customCard(
                    image: 'assets/image3.jpg',
                    title: 'pyramid',
                    subtitle: 'Agypt',
                    price: '\$33000',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget customCard({
    required String image,
    required String title,
    required String subtitle,
    required String price,
  }) {
    return Card(
      color: const Color.fromARGB(255, 238, 233, 233),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Image.asset(image, width: 40, height: 40, fit: BoxFit.cover),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Text(price),
      ),
    );
  }
}
