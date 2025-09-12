import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rebuy_app/controllers/listing_controller.dart';
import 'package:rebuy_app/views/home_view.dart'; // Import the ListingController

class MyListingsScreen extends StatelessWidget {
  final listingCtrl = Get.put(ListingController()); // Initialize the controller

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("My Listings", style: TextStyle(color: Colors.black)),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          },
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  itemCount: listingCtrl.listings.length,
                  separatorBuilder: (_, __) => SizedBox(height: 15),
                  itemBuilder: (context, index) {
                    final listing = listingCtrl.listings[index];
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
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.horizontal(
                              left: Radius.circular(16),
                            ),
                            child: Image.network(
                              listing['image']!,
                              height: 100,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  listing['title']!,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text("Views: ${listing['views']}"),
                                Text("Price: ${listing['price']}"),
                                Text("Date: ${listing['date']}"),
                                if (listing['status'] == 'sold')
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.check_circle,
                                        color: Colors.green,
                                      ),
                                      Text(
                                        "Sold",
                                        style: TextStyle(color: Colors.green),
                                      ),
                                    ],
                                  )
                                else if (listing['status'] == 'hidden')
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.visibility_off,
                                        color: Colors.grey,
                                      ),
                                      Text(
                                        "Hidden",
                                        style: TextStyle(color: Colors.grey),
                                      ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
