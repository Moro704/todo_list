
import 'provider.dart';
import 'screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main(){
  runApp(const MyApp1());
}
class MyApp1 extends StatelessWidget {
  const MyApp1({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (context) =>providere(),),
    ],
    builder: (context, child) => const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: showScreen(),
    ),

    );
  }
}
