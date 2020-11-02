import 'package:flutter/cupertino.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/assetConfig.dart';
import 'package:shake_event/shake_event.dart';

class Hand extends StatefulWidget {
  @override
  _HandState createState() => _HandState();
}

class _HandState extends State<Hand> with ShakeHandler {
  String currentImage = basicConfig['rock'];
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    startListeningShake(15);

    return Container(
      child: IconButton(
        icon: Image.asset(currentImage),
        iconSize: 100,
        onPressed: randomizeImage,
      ),
    );
  }

  @override
  shakeEventListener() {
    print("shakeEvent");
    handleShake();
    return super.shakeEventListener();
  }

  @override
  void dispose() {
    resetShakeListeners();
    super.dispose();
  }

  void randomizeImage() {
    String randomImage;

    // If the same Image is picked by the randomizer, choose another one
    do {
      randomImage = getRandomImage();
    } while (this.currentImage == randomImage);

    setState(() {
      this.currentImage = randomImage;
    });
  }

  String getRandomImage() {
    Random random = new Random();
    int randomNumber = random.nextInt(basicConfig.length);
    return basicConfig.values.elementAt(randomNumber);
  }

  void handleShake() {
    counter++;

    print("Shake $counter");
    if (counter >= 3) {
      // resetShakeListeners(); //TODO: do i need that?
      randomizeImage();
      counter = 0;
    }
  }
}
