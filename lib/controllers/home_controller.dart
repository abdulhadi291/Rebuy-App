import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  var newArrivals = [
    {
      "title": "Batman Toy",
      "subtitle": "2025 | FunSkool",
      "price": "₹ 899",
      "image": "assets/batman.jpg",
    },
    {
      "title": "You Are You",
      "subtitle": "2020 | H&C",
      "price": "₹ 499",
      "image": "assets/book.jpg",
    },
    {
      "title": "Superman Watch",
      "subtitle": "2025 | Invicta",
      "price": "₹ 299",
      "image": "assets/watch.jpg",
    },
    {
      "title": "Leather Wallet",
      "subtitle": "2018 | JJ",
      "price": "₹ 199",
      "image": "assets/wallet.jpg",
    },
  ];

  var recentlyViewed = [
    {
      "title": "Tablet",
      "subtitle": "2023 | Lenovo",
      "price": "₹ 12,999",
      "image": "assets/tablet.jpg",
    },
    {
      "title": "Book: Mindset",
      "subtitle": "2019 | Carol Dweck",
      "price": "₹ 299",
      "image": "assets/book2.jpg",
    },
  ];
}
