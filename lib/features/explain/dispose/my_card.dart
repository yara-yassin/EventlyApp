import 'package:flutter/material.dart';

class MyCard extends StatefulWidget {
  const MyCard({super.key});

  @override
  State<MyCard> createState() => MyCardState();
}

class MyCardState extends State<MyCard> {
  @override
  void initState() {
    super.initState();
    print('1- initState');
  }

  @override
  void deactivate() {
    super.deactivate();
    print('2- deactivate');
  }

  @override
  void activate() {
    super.activate();
    print('3- activate');
  }

  @override
  void dispose() {
    print('4- dispose');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('5- build');

    return const Card(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Text('My Card', style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
