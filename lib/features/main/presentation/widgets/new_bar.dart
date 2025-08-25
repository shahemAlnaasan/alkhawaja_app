import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

class NewsBar extends StatelessWidget {
  final List<String> newsList; // Now accepts multiple strings
  final String separator; // What goes between each news item

  const NewsBar({
    super.key,
    required this.newsList,
    this.separator = "   •   ", // default bullet separator
  });

  @override
  Widget build(BuildContext context) {
    final combinedText = newsList.join(separator);

    return Container(
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: const Color.fromARGB(255, 213, 219, 255),
      ),
      child: Marquee(
        text: combinedText,
        style: TextStyle(fontSize: 16, color: context.onPrimaryColor),
        scrollAxis: Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.center,
        blankSpace: 50.0,
        velocity: 50.0,
        pauseAfterRound: const Duration(seconds: 1),
        startPadding: 10.0,
        accelerationDuration: const Duration(seconds: 1),
        accelerationCurve: Curves.linear,
        decelerationDuration: const Duration(milliseconds: 500),
        decelerationCurve: Curves.easeOut,
      ),
    );
  }
}
