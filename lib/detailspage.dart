
import 'package:flutter/material.dart';
import 'package:News/news.dart';
class DetailsPage extends StatelessWidget {
final News news;
  const DetailsPage({super.key,required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
      body: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.only(top: 40,right: 20,left: 20),
            child: Column(
              children: [
                news.imageUrl.isNotEmpty
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.network(news.imageUrl,
                  fit: BoxFit.cover,
                  ),
                )
                    : const Icon(Icons.image),
                Padding(
                  padding: EdgeInsets.only(top: 20,bottom: 20),
                  child: Text(news.title,
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700
                    ),
                  ),
                ),
                Text(news.description,
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400
                  ),
                )
              ],
            ),
          ),

      )
    );
  }
}
