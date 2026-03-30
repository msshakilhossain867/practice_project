import 'package:flutter/material.dart';

class CustomStatefulTabBar extends StatefulWidget {
  const CustomStatefulTabBar({super.key});

  @override
  State<CustomStatefulTabBar> createState() => _CustomStatefulTabBarState();
}

// ১. SingleTickerProviderStateMixin যোগ করতে হবে এনিমেশনের জন্য
class _CustomStatefulTabBarState extends State<CustomStatefulTabBar> 
    with SingleTickerProviderStateMixin {
  
  // ২. ট্যাব কন্ট্রোলার ডিক্লেয়ার করা
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // ৩. initState-এ কন্ট্রোলার শুরু করা (Native onCreate-এর মতো)
    _tabController = TabController(length: 3, vsync: this);

    // ৪. ট্যাব চেঞ্জ হলে যদি কিছু করতে চান (Listener)
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        print("ট্যাব চেঞ্জ হচ্ছে: ${_tabController.index}");
      }
    });
  }

  @override
  void dispose() {
    // ৫. মেমোরি খালি করা (Native onDestroy-এর মতো)
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stateful Custom Tab"),
        backgroundColor: Colors.indigo,
        
        // ৬. AppBar-এর নিচে কাস্টম ট্যাব বার
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.indigo.shade300,
              borderRadius: BorderRadius.circular(25),
            ),
            child: TabBar(
              controller: _tabController, // কন্ট্রোলার সেট করা
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.white, // সিলেক্টেড ব্যাকগ্রাউন্ড
              ),
              labelColor: Colors.indigo, // সিলেক্টেড টেক্সট কালার
              unselectedLabelColor: Colors.white, // আন-সিলেক্টেড কালার
              labelStyle: const TextStyle(fontWeight: FontWeight.bold),
              tabs: const [
                Tab(text: "Chats"),
                Tab(text: "Status"),
                Tab(text: "Calls"),
              ],
            ),
          ),
        ),
      ),

      // ৭. বডিতে TabBarView
      body: TabBarView(
        controller: _tabController, // একই কন্ট্রোলার এখানেও দিতে হবে
        children: const [
          Center(child: Text("Chat List Here", style: TextStyle(fontSize: 20))),
          Center(child: Text("Status Updates", style: TextStyle(fontSize: 20))),
          Center(child: Text("Call Logs", style: TextStyle(fontSize: 20))),
        ],
      ),
      
      // ৮. কাস্টম বাটন দিয়ে ট্যাব চেঞ্জ করা (Stateful-এর সুবিধা)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _tabController.animateTo(2); // সরাসরি ৩ নম্বর (index 2) ট্যাবে নিয়ে যাবে
        },
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }
}