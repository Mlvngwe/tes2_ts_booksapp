// Switching Themes using InheritedWidget
import 'package:flutter/material.dart';
import 'booklisting.dart';

// void main() => runApp(const BooksApp());

class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RootWidget(
      child: BooksAppScreen(
        child: BooksListing(),
      ),
    );
  }
}

class RootWidget extends StatefulWidget {
  final Widget child;

  // SOLUSI: Menggunakan super.key
  const RootWidget({super.key, required this.child});

  static RootWidgetState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<MyInheritedWidget>()!.data;
  }

  @override
  State<StatefulWidget> createState() => RootWidgetState();
}

class RootWidgetState extends State<RootWidget> {
  MyThemes _currentTheme = MyThemes.light;
  MyThemes get currentTheme => _currentTheme;

  void switchTheme() {
    setState(() {
      _currentTheme =
          _currentTheme == MyThemes.light ? MyThemes.dark : MyThemes.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MyInheritedWidget(
      data: this,
      child: widget.child,
    );
  }
}

class MyInheritedWidget extends InheritedWidget {
  final RootWidgetState data;

  // SOLUSI: Menggunakan super.key dan super.child
  const MyInheritedWidget({
    super.key,
    required super.child,
    required this.data,
  });

  @override
  bool updateShouldNotify(InheritedWidget oldWidget) {
    return true;
  }
}

class BooksAppScreen extends StatelessWidget {
  final Widget child;

  // SOLUSI: Menggunakan super.key
  const BooksAppScreen({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Mengambil tema berdasarkan state di RootWidget
      theme: RootWidget.of(context).currentTheme == MyThemes.light
          ? themeData[0]
          : themeData[1],
      home: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.home),
          title: const Text("Books Listing"),
          actions: [
            IconButton(
              icon: const Icon(Icons.all_inclusive),
              onPressed: () => RootWidget.of(context).switchTheme(),
            )
          ],
        ),
        body: child,
      ),
    );
  }
}

enum MyThemes { light, dark }

final List<ThemeData> themeData = [
  // TEMA 0: LIGHT MODE (Biru)
  ThemeData(
    brightness: Brightness.light, // Ubah ke Light agar kontras
    primaryColor: Colors.blue,
    colorScheme: ColorScheme.fromSwatch(
      brightness: Brightness.light,
      primarySwatch: Colors.blue,
    ).copyWith(
      secondary: Colors.lightBlueAccent,
    ),
    appBarTheme: const AppBarTheme(backgroundColor: Colors.blue),
  ),

  // TEMA 1: DARK MODE (Oranye)
  ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.orange,
    colorScheme: ColorScheme.fromSwatch(
      brightness: Brightness.dark,
      primarySwatch: Colors.orange,
    ).copyWith(
      secondary: Colors.yellowAccent,
    ),
    appBarTheme: const AppBarTheme(backgroundColor: Colors.orangeAccent),
  ),
];