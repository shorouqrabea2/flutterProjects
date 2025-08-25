import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/deliveryscreen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int quantity = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order",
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
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    spacing: 80,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 70,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0XFFC67C4E),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "Deliver",
                          style: TextStyle(
                            fontFamily: "Sora",
                            fontWeight: FontWeight.w600,
                            fontSize: 25,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Text(
                        "Pick Up",
                        style: TextStyle(fontFamily: "Sora", fontSize: 25),
                      ),
                    ],
                  ),
                ),
                Text(
                  "Delivery Address",
                  style: TextStyle(
                    fontFamily: "Sora",
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                ),
                Text(
                  "Jl. Kpg Sutoyo",
                  style: TextStyle(
                    fontFamily: "Sora",
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                ),
                Text(
                  "Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.",
                  style: TextStyle(
                    fontFamily: "Sora",
                    fontSize: 20,
                    color: Colors.grey,
                  ),
                ),
                Row(
                  spacing: 30,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(color: Colors.white, blurRadius: 5),
                        ],
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Row(
                        spacing: 10,
                        children: [
                          Icon(Icons.edit, color: Colors.grey),
                          Text(
                            "Edit Address",
                            style: TextStyle(fontFamily: "Sora", fontSize: 25),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(color: Colors.white, blurRadius: 5),
                        ],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: Row(
                        spacing: 10,
                        children: [
                          Icon(Icons.note, color: Colors.grey),
                          Text(
                            "Add Note",
                            style: TextStyle(fontFamily: "Sora", fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Divider(),
                Row(
                  spacing: 20,
                  children: [
                    Image.asset(
                      "assets/images/Frame 3174.png",
                      width: 100,
                      fit: BoxFit.cover,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Cappucino",
                          style: TextStyle(
                            fontFamily: "Sora",
                            fontWeight: FontWeight.w600,
                            fontSize: 30,
                          ),
                        ),
                        Text(
                          "with Chocolate",
                          style: TextStyle(
                            fontFamily: "Sora",
                            fontSize: 25,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          if (quantity > 0) {
                            quantity--;
                          }
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Center(child: Icon(Icons.remove)),
                      ),
                    ),
                    Text(
                      "$quantity",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontWeight: FontWeight.w600,
                        fontSize: 25,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        setState(() {
                          quantity++;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Center(child: Icon(Icons.add)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Divider(thickness: 10, color: Colors.grey.shade200),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.only(left: 40, top: 20, bottom: 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey),
                    boxShadow: [BoxShadow(color: Colors.white, blurRadius: 5)],
                  ),
                  child: Row(
                    spacing: 20,
                    children: [
                      Icon(Icons.discount, color: Color(0xffC67C4E), size: 30),
                      Text(
                        "1 Discount is applied",
                        style: TextStyle(
                          fontFamily: "Sora",
                          fontWeight: FontWeight.w600,
                          fontSize: 25,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "Payment Summary",
                  style: TextStyle(
                    fontFamily: "Sora",
                    fontWeight: FontWeight.w600,
                    fontSize: 30,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Text(
                      "Price",
                      style: TextStyle(fontFamily: "Sora", fontSize: 25),
                    ),

                    Text(
                      "\$ 4.53",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Delivery Fee",
                      style: TextStyle(fontFamily: "Sora", fontSize: 25),
                    ),
                    SizedBox(width: 150),
                    Text(
                      "\$ 2.0 ",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    Text(
                      "\$ 1.0",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total Payment",
                      style: TextStyle(fontFamily: "Sora", fontSize: 25),
                    ),
                    Text(
                      "\$ 5.53",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.white)],
            ),
            child: Column(
              spacing: 15,
              children: [
                Row(
                  spacing: 20,
                  children: [
                    Icon(Icons.money, color: Color(0XFFC67C4E)),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0XFFC67C4E),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Cash",
                        style: TextStyle(
                          fontFamily: "Sora",
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Text(
                      "\$ 5.53",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontSize: 25,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 180),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Icon(Icons.more_horiz, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => DeliveryScreen()),
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 210,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xffC67C4E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Order",
                      style: TextStyle(
                        fontFamily: "Sora",
                        fontWeight: FontWeight.w600,
                        fontSize: 22,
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
