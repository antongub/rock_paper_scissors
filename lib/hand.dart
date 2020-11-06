import 'package:flutter/cupertino.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/assetConfig.dart';
import 'package:shake_event/shake_event.dart';

class Hand extends StatefulWidget {
  @override
  _HandState createState() => _HandState();
}

class _HandState extends State<Hand>
    with TickerProviderStateMixin, ShakeHandler {
  String currentImage = basicConfig['rock'];
  int counter = 0;

  AnimationController _shakeController;
  AnimationController _finalShakeController;
  Animation _growAnimation;
  Animation _moveAnimation;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..addListener(() {
        setState(() {});
      });

    _finalShakeController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..addListener(() {
        setState(() {});
      });

    _moveAnimation = TweenSequence([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 20.0), weight: 1),
      TweenSequenceItem(
          tween: Tween<double>(begin: 20.0, end: -20.0), weight: 1),
      TweenSequenceItem(
          tween: Tween<double>(begin: -20.0, end: 0.0), weight: 1),
    ]).animate(_shakeController);

    _growAnimation = TweenSequence([
      TweenSequenceItem(
          tween: Tween<double>(begin: 100.0, end: 50.0), weight: 1),
      TweenSequenceItem(
          tween: Tween<double>(begin: 50.0, end: 100.0), weight: 1),
    ]).animate(_finalShakeController);
  }

  @override
  Widget build(BuildContext context) {
    startListeningShake(15);
    return Container(
        child: Transform.translate(
      offset: Offset(_moveAnimation.value, 0.0),
      child: IconButton(
        icon: Image.asset(currentImage),
        iconSize: _growAnimation.value,
        onPressed: handleShake,
      ),
    ));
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
    _shakeController.dispose();
  }

  void shake() {
    resetImage();
    _shakeController.reset();
    _shakeController.forward();
  }

  void finalShake() {
    resetShakeListeners();
    randomizeImage();
    _finalShakeController.reset();
    _finalShakeController.forward();
  }

  void resetImage() {
    setState(() {
      this.currentImage = basicConfig['rock'];
    });
  }

  void randomizeImage() {
    Random random = new Random();
    int randomNumber = random.nextInt(basicConfig.length);
    String randomImage = basicConfig.values.elementAt(randomNumber);

    setState(() {
      this.currentImage = randomImage;
    });
  }

  void handleShake() {
    counter++;
    if (counter < 3) {
      shake();
    } else {
      finalShake();
      counter = 0;
    }
  }
}
