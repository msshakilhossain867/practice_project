import 'package:flutter/material.dart';

class FoodOrderPage extends StatefulWidget {
  const FoodOrderPage({super.key});

  @override
  State<FoodOrderPage> createState() => _FoodOrderPageState();
}

class _FoodOrderPageState extends State<FoodOrderPage> {
  // ১. ফরমের জন্য কি (Key) এবং কন্ট্রোলার
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // ২. স্ক্রিন সাইজ বের করা (MediaQuery)
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Express"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            // ৩. খাবারের ইমেজ (স্ক্রিনের ৩০% হাইট)
            Container(
              height: screenHeight * 0.3,
              width: screenWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: AssetImage('asset/profile.jpeg'), // তোমার ইমেজের পাথ
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ৪. পাশাপাশি দুটি বক্স (MediaQuery দিয়ে সমান সাইজ)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: (screenWidth * 0.5) - 25, // স্ক্রিনের অর্ধেকের চেয়ে একটু কম
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(child: Text("Price: \$15", style: TextStyle(fontWeight: FontWeight.bold))),
                ),
                Container(
                  width: (screenWidth * 0.5) - 25,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(child: Text("Rating: 4.8⭐", style: TextStyle(fontWeight: FontWeight.bold))),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // ৫. অর্ডার ফর্ম
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _addressController,
                    validator: (value) {
                      if (value == null || value.isEmpty) return "Address is required";
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Delivery Address",
                      prefixIcon: const Icon(Icons.location_on),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextFormField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number, // শুধু নাম্বার কিবোর্ড
                    validator: (value) {
                      if (value == null || value.isEmpty) return "How many do you want?";
                      return null;
                    },
                    decoration: InputDecoration(
                      labelText: "Quantity",
                      prefixIcon: const Icon(Icons.shopping_basket),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // ৬. কনফার্ম বাটন ও স্ন্যাকবার
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      minimumSize: Size(screenWidth, 50),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).removeCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text("Order Placed Successfully!"),
                            backgroundColor: Colors.green,
                            duration: const Duration(seconds: 1), // তোমার ১ সেকেন্ড ট্রিক
                            behavior: SnackBarBehavior.floating,
                            action: SnackBarAction(
                              label: "Undo",
                              textColor: Colors.white,
                              onPressed: () {},
                            ),
                          ),
                        );
                      }
                    },
                    child: const Text("Confirm Order"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}