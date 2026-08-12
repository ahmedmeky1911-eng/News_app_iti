import 'package:flutter/material.dart';

import '../Models/news_model.dart';
import '../Widget/search_item.dart';

class SearchResultScreen extends StatelessWidget {
   SearchResultScreen({
    super.key,
    required this.searchText,
  });

  final String searchText;

  final List<NewsModel> data = [
    NewsModel(
      image: 'assets/images/Rectangle 3.png',
      name: 'Rana Mohy',
      title:
          'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      date: 'May 12, 2023',
      desc: '',
    ),
    NewsModel(
      image: 'assets/images/Rectangle 2.png',
      name: 'Rana Mohy',
      title:
          'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      date: 'May 7, 2023',
      desc: '',
    ),
    NewsModel(
      image: 'assets/images/Rectangle 3 (2).png',
      name: 'Rana Mohy',
      title:
          'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      date: 'May 12, 2023',
      desc: '',
    ),
    NewsModel(
      image: 'assets/images/Rectangle 3 (1).png',
      name: 'Rana Mohy',
      title:
          'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
      date: 'May 12, 2023',
      desc: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 18,
          ),
        ),

        title: const Text(
          'Search Results',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView.builder(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),

        itemCount: data.length,

        itemBuilder: (context, index) {
          return SearchItem(
            newsModel: data[index],
          );
        },
      ),
    );
  }
}