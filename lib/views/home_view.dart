import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rebuy_app/views/account_view.dart';
import 'package:rebuy_app/views/explore_view.dart';
import 'package:rebuy_app/views/favourite_view.dart';
import 'package:rebuy_app/views/listing_view.dart';
import 'package:rebuy_app/views/message_view.dart';
import '../controllers/home_controller.dart';

class HomeScreen extends StatelessWidget {
  final homeCtrl = Get.put(HomeController());

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Home", style: TextStyle(color: Colors.black)),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.black),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ListView(
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage("assets/pfp.jpg"),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hey Hadi",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Welcome back!",
                        style: TextStyle(fontSize: 14, color: Colors.redAccent),
                      ),
                    ],
                  ),
                  Spacer(),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search for books, guitar and more...",
                    suffixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.grey[200],
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 0,
                      horizontal: 20,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Text(
                    'New Arrivals',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  Spacer(),
                  Text(
                    "View more",
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              _itemList(homeCtrl.newArrivals),
              const SizedBox(height: 30),
              Row(
                children: [
                  Text(
                    'Recently Viewed ',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  Spacer(),
                  Text(
                    "View more",
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              _itemList(homeCtrl.recentlyViewed),
              const SizedBox(height: 35),
              Row(
                children: [
                  Text(
                    'Most Popular ',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  Spacer(),
                  Text(
                    "View more",
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              _itemList(homeCtrl.mostPopular),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _customBottomBar(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          homeCtrl.selectedIndex.value = 2;
        },
        backgroundColor: Colors.white,
        elevation: 4,
        child: Icon(Icons.camera_alt, color: Colors.black),
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.teal),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage("assets/pfp.jpg"),
                ),
                SizedBox(height: 10),
                Text(
                  'ReBuy',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.account_circle),
            title: Text('My Account'),
            onTap: () {
              Get.offAll(() => AccountScreen());
            },
          ),
          ListTile(
            leading: Icon(Icons.shopping_bag),
            title: Text('My Listings'),
            onTap: () {
              Get.offAll(() => MyListingsScreen());
            },
          ),

          ListTile(
            leading: Icon(Icons.favorite),
            title: Text('Liked Items'),
            onTap: () {
              Get.offAll(() => FavouriteScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget _customBottomBar() {
    return Obx(() {
      final selectedIndex = homeCtrl.selectedIndex.value;

      return BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Colors.grey[850],
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navItem(
                icon: Icons.home,
                index: 0,
                selectedIndex: selectedIndex,
              ),
              _navItem(
                icon: Icons.explore,
                index: 1,
                selectedIndex: selectedIndex,
              ),
              const SizedBox(width: 40),
              _navItem(
                icon: Icons.favorite_border,
                index: 2,
                selectedIndex: selectedIndex,
              ),
              _navItem(
                icon: Icons.chat_bubble_outline,
                index: 3,
                selectedIndex: selectedIndex,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _navItem({
    required IconData icon,
    required int index,
    required int selectedIndex,
  }) {
    final isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: () {
        if (index == selectedIndex) return;

        homeCtrl.selectedIndex.value = index;

        switch (index) {
          case 0:
            Get.offAll(() => HomeScreen());
            break;
          case 1:
            Get.offAll(() => ExploreScreen());
            break;
          case 2:
            Get.offAll(() => FavouriteScreen());
            break;
          case 3:
            Get.offAll(() => MessagesScreen());
            break;
        }
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: isSelected
            ? BoxDecoration(color: Colors.teal[700], shape: BoxShape.circle)
            : null,
        child: Icon(icon, color: isSelected ? Colors.white : Colors.grey[400]),
      ),
    );
  }
}

Widget _itemList(List<Map<String, String>> items) {
  return SizedBox(
    height: 210,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: items.length,
      separatorBuilder: (_, __) => SizedBox(width: 15),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          width: 160,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  item['image']!,
                  height: 110,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title']!,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['subtitle']!,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          item['price']!,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.favorite_border, size: 18),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}
