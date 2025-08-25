import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/detailsscreen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String appearedValue = "choose your location";
  List<String> categories = ["Cappuccino", "Machiato", "Latte", "Americano"];
  List<String> productsImagesPath = [
    "assets/images/Rectangle 1706.png",
    "assets/images/Rectangle 1707.png",
    "assets/images/Rectangle 1706 (1).png",
    "assets/images/Rectangle 1707 (1).png",
  ];
  List<String> cappuccinoTypes = [
    "with Chocolate",
    "with Espresso",
    "with Milk",
    "with Tea",
  ];
  List<String> cappuccinoPrices = ["\$ 5,54", "\$ 3,49", "\$ 4,63", "\$ 7,21"];
  List<String> cappuccinoEvaluation = ["4.8", "4.8", "4.5", "4.0"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(height: 350, color: Colors.black87),
          Padding(
            padding: const EdgeInsets.only(top: 80, left: 10, right: 10),
            child: Column(
              spacing: 25,
              children: [
                Row(
                  spacing: 100,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Location",
                          style: TextStyle(
                            fontFamily: "Sora",
                            color: Colors.white,
                            fontSize: 25,
                          ),
                        ),
                        DropdownButton(
                          dropdownColor: Colors.white,
                          hint: Text(
                            appearedValue,
                            style: TextStyle(color: Colors.white),
                          ),
                          underline: SizedBox(), // ?!
                          icon: Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.white,
                            size: 30,
                          ),
                          style: TextStyle(
                            fontFamily: "Sora",
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            fontSize: 25,
                          ),
                          //value: appearedValue,
                          items: [
                            DropdownMenuItem(
                              value: "Bilzen, Tanjungbalai",
                              child: Text("Bilzen, Tanjungbalai"),
                            ),
                            DropdownMenuItem(
                              value: "Jakarta",
                              child: Text("Jakarta"),
                            ),
                            DropdownMenuItem(
                              value: "Medan",
                              child: Text("Medan"),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              appearedValue = value ?? appearedValue;
                            });
                          },
                        ),
                      ],
                    ),
                    Image.asset(
                      "assets/images/Image 1.png",
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  child: TextFormField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey.shade800,
                      suffixIcon: Container(
                        padding: EdgeInsets.all(20),
                        margin: EdgeInsets.only(right: 3),
                        decoration: BoxDecoration(
                          color: Color(0XFFC67C4E),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(Icons.tune, color: Colors.white),
                      ),
                      prefixIcon: Padding(
                        padding: EdgeInsetsGeometry.only(left: 30),
                        child: Icon(
                          Icons.search,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                Image.asset(
                  "assets/images/Frame 8.png",
                  width: 450,
                  fit: BoxFit.cover,
                ),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all(
                              index == 0 ? Color(0XFFC67C4E) : Colors.white,
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              fontFamily: "Sora",
                              color: Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 400,
                  child: GridView.builder(
                    itemCount: 4,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 5,
                      crossAxisSpacing: 5,
                      childAspectRatio: 3 / 4.4,
                    ),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailsScreen(),
                            ),
                          );
                        },
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Stack(
                                  children: [
                                    Image.asset(
                                      productsImagesPath[index],
                                      width: 250,
                                      fit: BoxFit.cover,
                                    ),
                                    Positioned(
                                      left: 5,
                                      top: 5,
                                      child: Row(
                                        spacing: 15,
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: Color(0XFFFBBE21),
                                            size: 30,
                                          ),
                                          Text(
                                            cappuccinoEvaluation[index],
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 25,
                                              fontFamily: "Sora",
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "Cappucino",
                                  style: TextStyle(
                                    fontFamily: "Sora",
                                    fontWeight: FontWeight.w600,
                                    fontSize: 25,
                                  ),
                                ),
                                Text(
                                  cappuccinoTypes[index],
                                  style: TextStyle(
                                    fontFamily: "Sora",
                                    fontSize: 20,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      cappuccinoPrices[index],
                                      style: TextStyle(
                                        fontFamily: "Sora",
                                        fontWeight: FontWeight.w600,
                                        fontSize: 25,
                                      ),
                                    ),

                                    Container(
                                      padding: EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: Color(0xFFC67C4E),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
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
