import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/navigationbar.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(color: Colors.black),
          Image.asset("assets/images/coffe_resized_750.png"),
          Positioned(
            top: 650,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Text(
                  "Coffee so good",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontFamily: "Sora",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "your taste buds",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontFamily: "Sora",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "will love it.",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontFamily: "Sora",
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 40),
                Text(
                  "The best grain, the finest roast, the",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 20,
                    fontFamily: "Sora",
                  ),
                ),
                Text(
                  "powerful flavor.",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 20,
                    fontFamily: "Sora",
                  ),
                ),
                SizedBox(height: 30),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => NavBar()),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadiusDirectional.circular(12),
                    ),
                    child: Row(
                      spacing: 15,
                      children: [
                        Image.asset("assets/images/logo googleg 48dp.png"),
                        Text(
                          "Continue with Google",
                          style: TextStyle(
                            fontSize: 25,
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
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
