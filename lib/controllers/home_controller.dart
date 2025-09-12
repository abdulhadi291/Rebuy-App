import 'package:get/get.dart';

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  var newArrivals = [
    {
      "title": "Batman Toy",
      "subtitle": "2025 | FunSkool",
      "price": " 1899 PKR",
      "image": "assets/batman.jpg",
    },
    {
      "title": "You Are You",
      "subtitle": "2020 | H&C",
      "price": " 499 PKR",
      "image": "assets/book.jpg",
    },
    {
      "title": "Superman Watch",
      "subtitle": "2025 | Invicta",
      "price": "  1299 PKR",
      "image": "assets/watch.jpg",
    },
    {
      "title": "Leather Wallet",
      "subtitle": "2018 | JJ",
      "price": "999 PKR ",
      "image": "assets/wallet.jpg",
    },
  ];

  var recentlyViewed = [
    {
      "title": "Tablet",
      "subtitle": "2023 | Lenovo",
      "price": "32,999 PKR",
      "image": "assets/tablet.jpg",
    },
    {
      "title": "Book: Mindset",
      "subtitle": "2019 | Carol Dweck",
      "price": " 799 PKR",
      "image": "assets/book2.jpg",
    },
  ];

  var mostPopular = [
    {
      "title": "Leather Bag",
      "subtitle": "2024 | Louis Vitton",
      "price": "12,999 PKR",
      "image": "assets/bag.jpg",
    },
    {
      "title": "Leather Bag",
      "subtitle": "2021 | Zara",
      "price": "2,999 PKR",
      "image": "assets/bag2.jpg",
    },
    {
      "title": "Hair Brush",
      "subtitle": "2022 | Brushing Co.",
      "price": " 1799 PKR",
      "image": "assets/brush.jpg",
    },
    {
      "title": "Hair Brush",
      "subtitle": "2023 | Brushing Co.",
      "price": " 1299 PKR",
      "image": "assets/brush2.webp",
    },
  ];
}
