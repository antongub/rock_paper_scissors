import 'package:flutter/cupertino.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/assetConfig.dart';

class Hand extends StatefulWidget {
  @override
  _HandState createState() => _HandState();
}

class _HandState extends State<Hand> {
  String currentImage = basicConfig['rock'];

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Image.asset(currentImage),
      iconSize: 100,
      onPressed: changeCurrentImage,
    );
  }

  changeCurrentImage() {
    setState(() {
      currentImage = getRandomImage();
    });
  }

  String getRandomImage() {
    Random random = new Random();
    int randomNumber = random.nextInt(basicConfig.length);
    return basicConfig.values.elementAt(randomNumber);
  }
}
