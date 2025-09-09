import 'package:get/get.dart';

class ExploreController extends GetxController {
  var selectedIndex = 1.obs;

  var selectedCategory = 0.obs;

  List<String> categories = ['Books', 'Games', 'Music', 'Comics'];

  var exploreItems = [
    {
      'image': 'assets/guitar.jpg',
      'title': 'Cordoba Mini Guitar',
      'author': 'DJ Hanger',
      'price': '₹ 25,000',
      'likes': 1,
    },
    {
      'image': 'assets/book.jpg',
      'title': 'The Flutter Bible',
      'author': 'Jane Doe',
      'price': '₹ 1,500',
      'likes': 8,
    },
  ].obs;
}
