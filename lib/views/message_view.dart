import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rebuy_app/controllers/message_controller.dart';
import 'package:rebuy_app/views/explore_view.dart';
import 'package:rebuy_app/views/favourite_view.dart';
import 'package:rebuy_app/views/home_view.dart';
import '../controllers/home_controller.dart';

class MessagesScreen extends StatelessWidget {
  final messagesCtrl = Get.put(MessagesController());

  final homeCtrl = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Messages", style: TextStyle(color: Colors.black)),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _searchBar(),
              const SizedBox(height: 20),
              _messageList(),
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

  Widget _searchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search in messages",
        suffixIcon: Icon(Icons.search),
        filled: true,
        fillColor: Colors.grey[200],
        contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _messageList() {
    return Expanded(
      child: Obx(() {
        // Use Obx to observe changes in messages
        return ListView.builder(
          itemCount: messagesCtrl.messages.length,
          itemBuilder: (context, index) {
            final message = messagesCtrl.messages[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(message['avatar']!),
              ),
              title: Text("${message['user']}"),
              subtitle: Text(message['message']!),
              trailing: Text(message['time']!),
              onTap: () {
                // Handle message tap
              },
            );
          },
        );
      }),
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
