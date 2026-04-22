import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  final data;
  const Details({super.key, this.data});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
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
      endDrawer: Drawer(),
      appBar: AppBar(
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.shop_2_outlined, color: Colors.brown),
            SizedBox(width: 5),
            Text(
              "ecommerce",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text("shop", style: TextStyle(color: Colors.yellow)),
          ],
        ),
        backgroundColor: Colors.grey,
      ),
      body: ListView(
        children: [
          Image.asset(widget.data["image"], height: 350),
          SizedBox(height: 10),
          Container(
            child: Text(
              widget.data["title"],
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Container(
            child: Text(widget.data["subtitle"], textAlign: TextAlign.center),
          ),
          Container(
            child: Text(
              widget.data["price"],
              style: TextStyle(color: Colors.green),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "color:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(width: 20),
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.orange),
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              SizedBox(width: 5),
              Text(
                "gray",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              SizedBox(width: 20),
              Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              SizedBox(width: 5),
              Text(
                "black",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            textAlign: TextAlign.center,
            "size:           34, 35, 36, 37, 39",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 60),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: MaterialButton(
                onPressed: () {},
                child: Text(
                  "add to card",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
