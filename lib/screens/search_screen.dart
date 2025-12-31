import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:super_hero_app/data/model/superhero_detail_response.dart';
import 'package:super_hero_app/data/model/superhero_response.dart';
import 'package:super_hero_app/data/repository.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Future<SuperheroResponse?>? _superheroInfo; // Quita 'late' y hazla nullable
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
                  if (text.isEmpty) {
                    setState(() {
                      _superheroInfo =
                          null; // Limpiar cuando el campo está vacío
                    });
                  } else {
                    setState(() {
                      _superheroInfo = repository.fetchSuperheroInfo(text);
                    });
                  }
                },
              ),
            ),
            // Widget para mostrar el estado
            _buildContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    // Si no hay búsqueda todavía
    if (_superheroInfo == null) {
      return Expanded(
        child: Center(
          child: Text(
            'Type a hero name to search',
            style: TextStyle(fontSize: 16.sp),
          ),
        ),
      );
    }

    return Expanded(
      child: bodyList(),
    );
  }

  FutureBuilder<SuperheroResponse?> bodyList() {
    return FutureBuilder(
      future: _superheroInfo,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (snapshot.hasData) {
          var superheroList = snapshot.data?.result;
          return Center(child: Expanded(
            child: ListView.builder(itemCount: superheroList?.length ?? 0, itemBuilder: (context, index){
              if (superheroList != null) {
                return itemSuperhero(superheroList[index]);
              } else {
                return Text('Error');
              }
            }),
          )
          );
        } else {
          return Center(child: Text('No data found'));
        }
      },
    );
  }

  Column itemSuperhero(SuperheroDetailResponse item) => Column(

  );
}
