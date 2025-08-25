import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/payment_screen.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  bool isFavPressed = false;
  List<String> productSize = ["S", "M", "L"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 40),
        title: Text(
          "Detail",
          style: TextStyle(
            fontFamily: "Sora",
            fontWeight: FontWeight.w600,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 40),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios, size: 40),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isFavPressed = !isFavPressed;
              });
            },
            icon: Icon(
              Icons.favorite_border_rounded,
              size: 40,
              color: isFavPressed ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Column(
                  spacing: 16,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      "assets/images/Rectangle 1706.png",
                      width: 500,
                      height: 300,
                      fit: BoxFit.fill,
                    ),
                    Text(
                      "Cappucino",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontWeight: FontWeight.w600,
                        fontSize: 30,
                      ),
                    ),
                    Row(
                      spacing: 20,
                      children: [
                        Column(
                          spacing: 16,
                          children: [
                            Text(
                              "with Chocolate",
                              style: TextStyle(
                                fontFamily: "Sora",
                                color: Colors.grey,
                                fontSize: 20,
                              ),
                            ),
                            Row(
                              spacing: 15,
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Color(0XFFFBBE21),
                                  size: 30,
                                ),
                                RichText(
                                  text: TextSpan(
                                    text: "4.8 ",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 25,
                                      fontFamily: "Sora",
                                      fontWeight: FontWeight.w600,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: "(230)",
                                        style: TextStyle(
                                          color: Colors.grey,
                                          fontSize: 18,
                                          fontFamily: "Sora",
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 120),
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Color(0xffFFF0F0),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Image.asset(
                            "assets/images/bean.png",
                            width: 40,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Color(0xffFFF0F0),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Image.asset(
                            "assets/images/milk.png",
                            width: 40,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    Text(
                      "Description",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontWeight: FontWeight.w600,
                        fontSize: 30,
                      ),
                    ),
                    RichText(
                      text: TextSpan(
                        text:
                            "A cappuccino is an approximately 150 ml (5 oz) beverage, with 25 ml of espresso coffee and 85ml of fresh milk the fo.. ",
                        style: TextStyle(
                          fontFamily: "Sora",
                          fontSize: 20,
                          color: Colors.grey,
                        ),
                        children: [
                          TextSpan(
                            text: "Read More",
                            style: TextStyle(
                              fontFamily: "Sora",
                              fontSize: 20,
                              color: Color(0xffC67C4E),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "Size",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontWeight: FontWeight.w600,
                        fontSize: 30,
                      ),
                    ),
                    SizedBox(
                      height: 70,
                      child: ListView.builder(
                        itemCount: 3,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 60,
                            ),
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: index == 1
                                      ? Colors.orange.withValues(alpha: 0.3)
                                      : Colors.white,
                                ),
                              ],
                            ),
                            child: Text(
                              productSize[index],
                              style: TextStyle(
                                fontFamily: "Sora",
                                fontSize: 25,
                                color: Colors.black,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.only(left: 20, top: 20, bottom: 20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.white)],
            ),
            child: Row(
              spacing: 90,
              children: [
                Column(
                  children: [
                    Text(
                      "Price",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 25,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      "\$ 4.53",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontWeight: FontWeight.w600,
                        fontSize: 25,
                        color: Color(0XFFC67C4E),
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PaymentScreen()),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 90, vertical: 20),
                    decoration: BoxDecoration(
                      color: Color(0xffC67C4E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Buy Now",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontWeight: FontWeight.w600,
                        fontSize: 25,
                        color: Colors.white,
                      ),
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
