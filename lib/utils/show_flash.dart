import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

void showFlush(BuildContext context, String type) {
  Flushbar(
    message: type == 'donation'
        ? '🙏 Thank you for your donation!'
        : '📩 Your request has been submitted!',
    duration: Duration(seconds: 2),
    backgroundColor: Colors.blue.shade200,
    margin: EdgeInsets.all(8),
    borderRadius: BorderRadius.circular(15),
    flushbarPosition: FlushbarPosition.TOP,
    positionOffset: 0,
    animationDuration: Duration(milliseconds: 500),
    forwardAnimationCurve: Curves.easeOut,
    reverseAnimationCurve: Curves.easeIn,
  ).show(context);
}
