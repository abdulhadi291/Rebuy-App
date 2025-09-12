import 'package:get/get.dart';

class ExploreController extends GetxController {
  var selectedIndex = 1.obs;

  var selectedCategory = 0.obs;

  List<String> categories = ['Essentials', 'Games', 'Music', 'Comics'];

  var exploreItems = [
    {
      'image': 'assets/guitar.jpg',
      'title': 'Cordoba Mini Guitar',
      'author': 'DJ Hanger',
      'price': ' 25,000 PKR',
      'likes': 18,
    },
    {
      'image': 'assets/book3.jpg',
      'title': 'The Flutter Bible',
      'author': 'Jane Doe',
      'price': ' 500 PKR',
      'likes': 12,
    },
    {
      'image': 'assets/car.jpg',
      'title': 'Sports Car',
      'author': 'Toy Shop',
      'price': '1,500 PKR',
      'likes': 81,
    },
    {
      'image': 'assets/bike.jpg',
      'title': 'Sports Bike',
      'author': 'Toy Shop',
      'price': ' 1,500 PKR',
      'likes': 118,
    },
    {
      'image': 'assets/belt.jpg',
      'title': 'The Leather Belt',
      'author': 'Leather Co.',
      'price': ' 500 PKR',
      'likes': 8,
    },
  ].obs;
}
