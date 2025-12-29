import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:super_hero_app/data/model/superhero_response.dart';
import 'package:super_hero_app/data/repository.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  late Future <SuperheroResponse?>? _superheroInfo;
  Repository repository = Repository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hero Search')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search hero...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (String text) {
                  setState(() {
                    _superheroInfo = repository.fetchSuperheroInfo(text);
                  });

                },
              ),
            ),
            FutureBuilder(future: _superheroInfo, builder: (context, snapshot){
              if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Text ('Error: ${snapshot.error}');
              }else if (snapshot.hasData) {
                return Text('${snapshot.data?.response}');
              }else {
                Text('No data found');
              }
            }
            ),
          ],
        ),
      ),
    );
  }
}
