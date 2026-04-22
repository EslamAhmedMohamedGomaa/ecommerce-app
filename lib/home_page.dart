import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:studying/details.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Map<String, dynamic>> category = [
    {"iconname": Icons.laptop, "text": "Laptop"},
    {"iconname": Icons.phone, "text": "Phone"},
    {"iconname": Icons.bike_scooter, "text": "Bike"},
    {"iconname": Icons.car_crash, "text": "Car"},
    {"iconname": Icons.radio, "text": "Radio"},
    {"iconname": Icons.airplane_ticket, "text": "Airpods"},
    {"iconname": Icons.gavel, "text": "Glasses"},
  ];
  List items = [
    {
      "image": "images/airpods.png",
      "title": "airpods",
      "subtitle": "it is excpensive",
      "price": "250\$",
    },
    {
      "image": "images/radio.png",
      "title": "radio",
      "subtitle": "it is working",
      "price": "500\$",
    },
    {
      "image": "images/camera.png",
      "title": "camera",
      "subtitle": "it is working",
      "price": "500\$",
    },
    {
      "image": "images/microphone.png",
      "title": "microphone",
      "subtitle": "it is working",
      "price": "500\$",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 40),
            label: "*",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined, size: 40),
            label: "*",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined, size: 40),
            label: "*",
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            /// 🔍 Search Bar
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: "Search",
                      prefixIcon: const Icon(Icons.search, color: Colors.blue),
                      fillColor: Colors.grey[200],
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.menu_open, size: 30),
              ],
            ),

            const SizedBox(height: 20),

            /// 📂 Categories
            const Text(
              "Categories",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 120,
              child: ListView.builder(
                itemCount: category.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, i) {
                  return Container(
                    margin: const EdgeInsets.only(right: 10),
                    child: Column(
                      children: [
                        Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(
                            category[i]["iconname"],
                            color: Colors.blue,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          category[i]["text"],
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Best Selling",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            GridView.builder(
              itemCount: items.length,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisExtent: 230,
                crossAxisCount: 2,
              ),
              itemBuilder: (context, i) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext) {
                          return Details(data: items[i]);
                        },
                      ),
                    );
                  },
                  child: Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.all(20),
                          width: 300,
                          color: Colors.grey,
                          child: Image.asset(
                            items[i]['image'],
                            height: 100,
                            fit: BoxFit.fill,
                          ),
                        ),
                        Text(
                          items[i]["title"],
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          items[i]["subtitle"],
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        Text(
                          items[i]["price"],
                          style: TextStyle(color: Colors.green, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
