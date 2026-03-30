import 'package:flutter/material.dart';

class BkashHome extends StatelessWidget {
    Color bkashPink = Color(0xFFE2136E);
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bkashPink,
        title: Image.asset('asset/bkas.png', height: 40), // লোগো থাকলে
        actions: [
          IconButton(icon: Icon(Icons.notifications_none), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // ১. ইউজার ব্যালেন্স সেকশন
          Container(
            padding: EdgeInsets.all(16),
            color: bkashPink,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: bkashPink),
                ),
                SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("মোঃ ইউজার", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: BkashBalanceButton()
                    ),
                  ],
                )
              ],
            ),
          ),

          // ২. মেইন মেনু গ্রিড (GridView.builder)
          Expanded(
            child: GridView.count(
              crossAxisCount: 4, // এক সারিতে ৪টি আইটেম
              padding: EdgeInsets.all(10),
              children: [
                _buildMenuItem(Icons.send, "সেন্ড মানি"),
                _buildMenuItem(Icons.phone_android, "মোবাইল রিচার্জ"),
                _buildMenuItem(Icons.account_balance_wallet, "ক্যাশ আউট"),
                _buildMenuItem(Icons.shopping_bag, "পেমেন্ট"),
                _buildMenuItem(Icons.add_card, "অ্যাড মানি"),
                _buildMenuItem(Icons.receipt_long, "পে বিল"),
                _buildMenuItem(Icons.card_giftcard, "সেভিংস"),
                _buildMenuItem(Icons.volunteer_activism, "লোন"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // মেনু আইটেম বানানোর হেল্পার ফাংশন
  Widget _buildMenuItem(IconData icon, String title) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: bkashPink, size: 30),
        SizedBox(height: 5),
        Text(title, style: TextStyle(fontSize: 11), textAlign: TextAlign.center),
      ],
    );
  }
}




class BkashBalanceButton extends StatefulWidget {
  @override
  _BkashBalanceButtonState createState() => _BkashBalanceButtonState();
}

class _BkashBalanceButtonState extends State<BkashBalanceButton> {
  bool _isTapped = false; // ব্যালেন্স কি দেখা যাচ্ছে?
  double _buttonWidth = 160.0; // বাটনের ডিফল্ট সাইজ

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isTapped = true; // ট্যাপ করলে অ্যানিমেশন শুরু হবে
        });

        // ৩ সেকেন্ড পর আবার আগের অবস্থায় ফিরে যাবে
        Future.delayed(Duration(seconds: 3), () {
          if (mounted) {
            setState(() {
              _isTapped = false;
            });
          }
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            // ১. ব্যালেন্স টেক্সট (এটি নিচে লুকানো থাকে)
            Padding(
              padding: const EdgeInsets.only(left: 30),
              child: Text(
                "৳ ২৫,৫০০.৫০",
                style: TextStyle(
                  color: Color(0xFFE2136E),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),

            // ২. অ্যানিমেটেড কভার (যা বাম থেকে ডানে সরবে)
            AnimatedContainer(
              duration: Duration(milliseconds: 500),
              curve: Curves.fastOutSlowIn,
              width: _isTapped ? 25 : _buttonWidth, // ট্যাপ করলে ছোট হয়ে যাবে
              height: 25,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  // বিকাশের সেই ছোট আইকন
                  Icon(Icons.monetization_on, color: Color(0xFFE2136E), size: 20),
                  SizedBox(width: 8),
                  // "ব্যালেন্স দেখুন" লেখাটা যদি ট্যাপ না করা হয় তবেই দেখাবে
                  if (!_isTapped)
                    Text(
                      "ব্যালেন্স দেখুন",
                      style: TextStyle(color: Color(0xFFE2136E), fontSize: 13),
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
