import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statemngnt_riverpod/riverpod_api/views/post_home.dart';
import 'package:statemngnt_riverpod/riverpod_example1/screens/home_screen.dart';
import 'package:statemngnt_riverpod/riverpod_fakestore/views/store_home.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: StoreHome(),
      //PostHome(),
      //HomeScreen(),
    );
  }
}
