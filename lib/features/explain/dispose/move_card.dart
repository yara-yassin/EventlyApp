import 'package:flutter/material.dart';

import 'my_card.dart';

class DeactivateExample extends StatefulWidget {
  const DeactivateExample({super.key});

  @override
  State<DeactivateExample> createState() => _DeactivateExampleState();
}

class _DeactivateExampleState extends State<DeactivateExample> {
  final GlobalKey<MyCardState> cardKey = GlobalKey<MyCardState>();

  bool moveCard = false;
  bool showCard = true;

  void move() {
    setState(() {
      moveCard = !moveCard;
    });
  }

  void remove() {
    setState(() {
      showCard = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deactivate & Activate')),
      body: SafeArea(
        child: Column(
          spacing: 10,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                ElevatedButton(
                  onPressed: showCard ? move : null,
                  child: const Text('Move Card'),
                ),
                ElevatedButton(
                  onPressed: showCard ? remove : null,
                  child: const Text('Remove Card'),
                ),
              ],
            ),

            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.blue.shade100,
                      child: showCard && !moveCard
                          ? MyCard(key: cardKey)
                          : const Center(
                              child: Text(
                                'Empty',
                                style: TextStyle(
                                  color: Colors.pink,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                    ),
                  ),

                  Expanded(
                    child: Container(
                      color: Colors.green.shade100,
                      child: showCard && moveCard
                          ? MyCard(key: cardKey)
                          : const Center(
                              child: Text(
                                'Empty',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),

            if (!showCard)
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    showCard = true;
                    moveCard = false;
                  });
                },
                child: const Text('Create New Card'),
              ),
          ],
        ),
      ),
    );
  }
}
