import 'package:material_ui/material_ui.dart';

import 'home_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sélection',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff214bce)),
        scaffoldBackgroundColor: const Color(0xfff4f6fc),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xfff4f6fc),
          centerTitle: false,
          scrolledUnderElevation: 0,
        ),
      ),
      home: const HomePage(),
    );
  }
}
