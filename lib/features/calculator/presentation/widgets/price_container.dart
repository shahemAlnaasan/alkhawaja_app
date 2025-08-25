import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:flutter/material.dart';

class PriceContainer extends StatelessWidget {
  final String currency;
  final String firstValue;
  final String secondValue;
  const PriceContainer({super.key, required this.currency, required this.firstValue, required this.secondValue});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 23, horizontal: 10),
      decoration: BoxDecoration(
        color: context.primaryColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [BoxShadow(color: Color.fromARGB(77, 0, 0, 0), blurRadius: 3, offset: Offset(0, 1))],
      ),
      child: Row(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildContainer(
            context,
            title: currency.toUpperCase(),
            color: const Color(0xffdfdfdf),
            titleColor: context.onPrimaryColor,
          ),
          Container(width: 1, height: 20, color: const Color.fromARGB(255, 200, 198, 198)),

          _buildContainer(
            context,
            title: firstValue,
            color: const Color(0xff625df7),
            titleColor: const Color(0xff625df7),
          ),
          Container(width: 1, height: 20, color: const Color.fromARGB(255, 200, 198, 198)),

          _buildContainer(
            context,
            title: secondValue,
            color: const Color(0xffff4e48),
            titleColor: const Color(0xffff4e48),
          ),
        ],
      ),
    );
  }
}

Widget _buildContainer(BuildContext context, {required String title, Color? color, Color? titleColor}) {
  return Expanded(
    child: Text(
      title,
      textAlign: TextAlign.center,
      style: TextStyle(color: titleColor ?? context.onPrimaryColor, fontWeight: FontWeight.bold, fontSize: 14),
    ),
  );
}
