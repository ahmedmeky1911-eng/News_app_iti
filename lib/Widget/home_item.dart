import 'package:flutter/material.dart';

import '../Models/news_model.dart';
import '../details_Screen/news_detail_page.dart';

class HomeItem extends StatelessWidget {
  const HomeItem({
    super.key,
    required this.newsModel,
  });

  final NewsModel newsModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return NewsDetailPage(
                  newsModel: newsModel,
                );
              },
            ),
          );
        },
        child: Container(
          height: 100,
          padding: const EdgeInsets.only(right: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              // ---------------- IMAGE ----------------
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  newsModel.image,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 10),

              // ---------------- TEXT ----------------
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    // Name
                    Text(
                      newsModel.name,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Title
                    Text(
                      newsModel.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        height: 1.2,
                      ),
                    ),

                    const Spacer(),

                    // Date
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Text(
                        newsModel.date,
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}