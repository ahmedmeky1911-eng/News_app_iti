import 'package:flutter/material.dart';

import '../Models/news_model.dart';
import '../widget/home_item.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<NewsModel> newsList = [
    NewsModel(
      image: 'assets/images/Rectangle 3.png',
      name: 'Rana Mohy',
      title: 'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      date: 'May 12, 2023',
      desc: '',
    ),
    NewsModel(
      image: 'assets/images/Rectangle 2.png',
      name: 'Rana Mohy',
      title: 'CM Announcement: Rajasthan BJP Chief On Delay In Govt Formation',
      date: 'June 10, 2024',
      desc: '',
    ),
    NewsModel(
      image: 'assets/images/Rectangle 3 (2).png',
      name: 'Rana Mohy',
      title: 'New Political News And Latest Updates',
      date: 'June 12, 2024',
      desc: '',
    ),
    NewsModel(
      image: 'assets/images/Rectangle 3 (1).png',
      name: 'Rana Mohy',
      title: 'Latest News And Important Updates',
      date: 'June 14, 2024',
      desc: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 15),
          child: Column(
            children: [
              // ---------------- HEADER ----------------
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.menu),

                    Text(
                      'Breaking News',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    // Search اتشالت
                    SizedBox(width: 24),
                  ],
                ),
              ),

              // ---------------- BREAKING NEWS ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/Rectangle 1.png',
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ---------------- CATEGORIES ----------------
              const SizedBox(height: 15),

              // ---------------- NEWS FOR YOU ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'News For You',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // ---------------- HOME ITEMS ----------------
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    return HomeItem(
                      newsModel: newsList[index],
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