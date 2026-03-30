import 'package:flutter/material.dart';

class StylishBottomNav extends StatefulWidget {
  const StylishBottomNav({super.key});

  @override
  State<StylishBottomNav> createState() => _StylishBottomNavState();
}

class _StylishBottomNavState extends State<StylishBottomNav> {
  int _selectedIndex = 0;

  // আপনার পেজগুলো এখানে থাকবে
  final List<Widget> _pages = [
    const Center(child: Text("Home Screen")),
    const Center(child: Text("Inbox Screen")),
    const Center(child: Text("Profile Screen")),
    const Center(child: Text("Settings Screen")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ১. বডিতে IndexedStack ব্যবহার করা ভালো যাতে পেজ সুইচ করলে ডাটা না হারায়
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      // ২. স্টাইলিশ করার জন্য আমরা নিচে একটু প্যাডিং দিয়ে Floating লুক দেব
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 20), // দুই পাশে আর নিচে গ্যাপ
        child: Container(
          decoration: BoxDecoration(
            // ৩. সুন্দর শ্যাডো (Shadow)
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            // ৪. কোনাগুলো গোল (Rounded Corners)
            borderRadius: BorderRadius.circular(30),
            child: NavigationBarTheme(
              data: NavigationBarThemeData(
                indicatorColor: Colors.blue.shade100, // সিলেক্ট করলে যে গোল্লা আসে
                labelTextStyle: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blue);
                  }
                  return const TextStyle(fontSize: 12, color: Colors.grey);
                }),
                iconTheme: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const IconThemeData(size: 28, color: Colors.blue);
                  }
                  return const IconThemeData(size: 24, color: Colors.grey);
                }),
              ),
              child: NavigationBar(
                height: 70, // বার এর উচ্চতা একটু কমিয়ে স্মার্ট করা
                backgroundColor: Colors.white, // ব্যাকগ্রাউন্ড সাদা রাখলে শ্যাডো ফুটে ওঠে
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                // ৫. লেখা কখন দেখাবে সেটার কন্ট্রোল
                labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.chat_bubble_outline),
                    selectedIcon: Icon(Icons.chat_bubble_rounded),
                    label: 'Chat',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person_rounded),
                    label: 'Profile',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.settings_outlined),
                    selectedIcon: Icon(Icons.settings_rounded),
                    label: 'Settings',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}