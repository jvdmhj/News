import 'package:flutter/material.dart';
import 'apiservices.dart';
import 'news.dart';
import 'detailspage.dart';
class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final ApiService apiService=ApiService();
  late Future<List<News>> futureNews;
  @override
  void initState() {
    super.initState();
    futureNews=apiService.fetchData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
          future: futureNews,
          builder:(context,snapShot){
            if(snapShot.connectionState == ConnectionState.waiting){
              return Center(
                child: CircularProgressIndicator(),
              );
            }else if(snapShot.hasError){
                return Center(
                  child: Text('${snapShot.error}'),
                );
            }else if(!snapShot.hasData || snapShot.data!.isEmpty){
              return Center(
                child: Text('no news available'),
              );
            }else{
              final newList=snapShot.data!;
              return ListView.builder(
                itemCount: newList.length,
                  itemBuilder: (context,index){
                  final newVariable=newList[index];
                    return ListTile(
                      leading:newVariable.imageUrl.isNotEmpty
                          ? Image.network(newVariable.imageUrl,width: 80,fit: BoxFit.cover,)
                          : const Icon(Icons.image),
                      title: Text(newVariable.title,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700
                      ),
                      ),
                      subtitle: Text(newVariable.description,maxLines: 2,overflow: TextOverflow.ellipsis,),
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(news: newVariable,)));
                      },
                    );
                  });

            }
          }),
    );
  }
}
