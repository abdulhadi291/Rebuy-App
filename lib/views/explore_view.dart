// views/explore_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rebuy_app/views/chat_view.dart';
import 'package:rebuy_app/views/favourite_view.dart';
import 'package:rebuy_app/views/home_view.dart';
import '../controllers/explore_controller.dart';

class ExploreScreen extends StatelessWidget {
  final exploreCtrl = Get.put(ExploreController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Explore',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          Icon(Icons.menu, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search for books, guitar and more...",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 15),

            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: exploreCtrl.categories.length,
                separatorBuilder: (_, __) => SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final isSelected =
                      exploreCtrl.selectedCategory.value == index;
                  return GestureDetector(
                    onTap: () {
                      exploreCtrl.selectedCategory.value = index;
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.teal[700] : Colors.grey[300],
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Center(
                        child: Text(
                          exploreCtrl.categories[index],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Obx(
                () => ListView.separated(
                  itemCount: exploreCtrl.exploreItems.length,
                  separatorBuilder: (_, __) => SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    final item = exploreCtrl.exploreItems[index];
                    return Container(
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
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                            child: Image.asset(
                              item['image'] as String,
                              width: double.infinity,
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] as String,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 12,
                                      backgroundImage: AssetImage(
                                        'assets/user.jpg',
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Text(item['author'] as String),
                                    Spacer(),
                                    Icon(
                                      Icons.favorite,
                                      color: Colors.redAccent,
                                      size: 18,
                                    ),
                                    SizedBox(width: 5),
                                    Text(item['likes'].toString()),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  item['price'] as String,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _customBottomBar(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          exploreCtrl.selectedIndex.value = 2;
        },
        backgroundColor: Colors.white,
        elevation: 4,
        child: Icon(Icons.camera_alt, color: Colors.black),
      ),
    );
  }

  Widget _customBottomBar() {
    return Obx(() {
      final selectedIndex = exploreCtrl.selectedIndex.value;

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

        exploreCtrl.selectedIndex.value = index;

        switch (index) {
          case 0:
            Get.offAll(() => HomeScreen());
            break;
          case 1:
            Get.offAll(() => ExploreScreen());
            break;
          case 2:
            Get.offAll(() => FavoritesScreen());
            break;
          case 3:
            Get.offAll(() => ChatScreen());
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
