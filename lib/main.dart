import 'package:flutter/material.dart';
import 'animated_ballon.dart';

void main() {
  runApp(const BalloonApp());
}

class BalloonApp extends StatelessWidget {
  const BalloonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Animated Balloon',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const BalloonHomePage(),
    );
  }
}

class BalloonHomePage extends StatelessWidget {
  const BalloonHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Balloon")),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: const <Widget>[
                AnimatedBalloonWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
