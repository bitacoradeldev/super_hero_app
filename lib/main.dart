import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Añade esta importación
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:super_hero_app/screens/search_screen.dart';

void main() async {
  // Inicializa los bindings de Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Opcional: Configura la orientación
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(
        375,
        667,
      ), // Tamaño de diseño base: iphone SE 3rd gen
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Super Hero App',
          home: child,
        );
      },
      child: const SearchScreen(),
    );
  }
}
