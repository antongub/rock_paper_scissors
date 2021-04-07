import 'package:flutter/cupertino.dart';
import 'dart:math';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:rock_paper_scissors/assetConfig.dart';
import 'package:shake_event/shake_event.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';

class Hand extends StatefulWidget {
  @override
  _HandState createState() => _HandState();
}

class _HandState extends State<Hand>
    with TickerProviderStateMixin, ShakeHandler {
  String _currentImage = basicConfig['rock'];
  int _counter = 0;
  bool _blocked = false;
  bool _canVibrate = true;
  String _tooltip = "Schnick";

  AnimationController _shakeController;
  AnimationController _finalShakeController;
  Animation _growAnimation;
  Animation _moveAnimation;

  @override
  void initState() {
    super.initState();
    initAnimations();
    initVibration();
  }

  @override
  Widget build(BuildContext context) {
    startListeningShake(15);
    return Container(
        child: Transform.translate(
      offset: Offset(_moveAnimation.value, 0),
      child: IconButton(
        icon: Image.asset(_currentImage),
        iconSize: _growAnimation.value,
        onPressed: handleShake,
        tooltip: _tooltip,
      ),
    ));
  }

  @override
  shakeEventListener() {
    handleShake();
    return super.shakeEventListener();
  }

  @override
  void dispose() {
    resetShakeListeners();
    _shakeController.dispose();
    super.dispose();
  }

  initAnimations() {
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

  initVibration() async {
    bool canVibrate = await Vibrate.canVibrate;
    setState(() {
      _canVibrate = canVibrate;
      _canVibrate
          ? print("[Application][Hand][Vibration]This device can vibrate")
          : print("[Application][Hand][Vibration]This device cannot vibrate");
    });
  }

  void shake() {
    resetImage();
    Vibrate.feedback(FeedbackType.medium);
    _shakeController.reset();
    _shakeController.forward();
  }

  void finalShake() {
    Vibrate.vibrate();
    randomizeImage();
    _finalShakeController.reset();
    _finalShakeController.forward();
  }

  void resetImage() {
    setState(() {
      this._currentImage = basicConfig['rock'];
    });
  }

  void randomizeImage() {
    Random random = new Random();
    int randomNumber = random.nextInt(basicConfig.length);
    String randomImage = basicConfig.values.elementAt(randomNumber);

    setState(() {
      this._currentImage = randomImage;
    });
  }

  void handleShake() {
    if (_blocked == false) {
      _counter++;
      if (_counter < 3) {
        if (_counter == 1) {
          _tooltip = "Schnick";
        }
        if (_counter == 2) {
          _tooltip = "Schnack";
        }
        shake();
      } else {
        finalShake();
        _tooltip = "Schnuck";
        _counter = 0;
      }
      _blocked = true;
      // blocks the shake to trigger for 500 milliseconds
      Timer(Duration(milliseconds: 500), () => _blocked = false);
    }
  }
}
