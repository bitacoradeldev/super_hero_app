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

class _SearchScreenState extends State<SearchScreen>
    with WidgetsBindingObserver {
  Future<SuperheroResponse?>? _superheroInfo; // Quita 'late' y hazla nullable
  Repository repository = Repository();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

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

    return Expanded(child: bodyList());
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
          return Center(
            child: Expanded(
              child: ListView.builder(
                itemCount: superheroList?.length ?? 0,
                itemBuilder: (context, index) {
                  if (superheroList != null) {
                    return itemSuperhero(superheroList[index]);
                  } else {
                    return Text('Error');
                  }
                },
              ),
            ),
          );
        } else {
          return Center(child: Text('No data found'));
        }
      },
    );
  }

  Padding itemSuperhero(SuperheroDetailResponse item) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Image.network(
            'https://corsproxy.io/?${Uri.encodeComponent(item.url)}',
            headers: {
              'User-Agent':
                  'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
            },
            errorBuilder: (context, error, stackTrace) {
              print('Error cargando imagen: $error');
              return Icon(Icons.person, size: 100.sp);
            },
            height: 100.h,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment(0, -0.5)),
          SizedBox(height: 8),
          Text(item.name),
        ],
      ),
    ),
  );
}
