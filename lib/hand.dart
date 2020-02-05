import 'package:flutter/cupertino.dart';
import 'dart:math';

import 'package:flutter/material.dart';

class Hand extends StatefulWidget {
  @override
  _HandState createState() => _HandState();
}

class _HandState extends State<Hand> {
  String imageName = "images/paper.png";

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Image.asset(imageName),
      iconSize: 100,
      onPressed: randomImage,
    );
  }

  void randomImage() {
    Random random = new Random();
    int randomNumber = random.nextInt(3);

    if (randomNumber == 0) {
      setState(() {
        this.imageName = "images/paper.png";
      });
    } else if (randomNumber == 1) {
      setState(() {
        this.imageName = "images/rock.png";
      });
    } else {
      setState(() {
        this.imageName = "images/scissors.png";
      });
    }
  }
}
