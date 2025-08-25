import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/navigationbar.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        spacing: 10,
        children: [
          Stack(
            children: [
              Image.asset(
                "assets/images/maps.png",
                width: 500,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 110,
                left: 60,
                child: Image.asset(
                  "assets/images/Vector 2.png",
                  width: 320,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 430,
                left: 50,
                child: Icon(
                  Icons.delivery_dining,
                  color: Color(0XFFC67C4E),
                  size: 50,
                ),
              ),
              Positioned(
                top: 80,
                left: 240,
                child: Icon(
                  Icons.location_on,
                  color: Color(0XFFC67C4E),
                  size: 50,
                ),
              ),
              Positioned(
                top: 80,
                left: 50,
                child: InkWell(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => NavBar()),
                      (route) => false,
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Center(child: Icon(Icons.arrow_back_ios, size: 35)),
                  ),
                ),
              ),
              Positioned(
                top: 80,
                left: 400,
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Center(child: Icon(Icons.my_location, size: 35)),
                ),
              ),
            ],
          ),
          Text(
            "10 minutes left",
            style: TextStyle(
              fontFamily: "Sora",
              fontWeight: FontWeight.w600,
              fontSize: 30,
            ),
          ),
          RichText(
            text: TextSpan(
              text: "Delivery to ",
              style: TextStyle(
                fontFamily: "Sora",
                fontSize: 20,
                color: Colors.grey,
              ),
              children: [
                TextSpan(
                  text: "Jl. Kpg Sutoyo",
                  style: TextStyle(
                    fontFamily: "Sora",
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Image.asset("assets/images/Frame 3194.png"),
          Container(
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.white)],
            ),
            child: Row(
              spacing: 20,
              children: [
                Icon(Icons.delivery_dining, color: Color(0XFFC67C4E), size: 50),
                Column(
                  children: [
                    Text(
                      "We deliver your goods to you in ",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 20,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "the shortes possible time.",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 20,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              spacing: 20,
              children: [
                Image.asset(
                  "assets/images/Group 3147.png",
                  width: 80,
                  fit: BoxFit.cover,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Johan Hawn",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 25,
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Personal Courier",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 20,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 60),
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Center(
                    child: Icon(Icons.phone, color: Colors.grey, size: 30),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
