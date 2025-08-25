import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:flutter/material.dart';

class PriceHeader extends StatelessWidget {
  const PriceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildContainer(context, title: "العملة", color: Color(0xffdfdfdf), titleColor: context.onPrimaryColor),
        _buildContainer(context, title: "مبيع", color: Color(0xff625df7), titleColor: context.primaryColor),
        _buildContainer(context, title: "شراء", color: Color(0xffff4e48), titleColor: context.primaryColor),
      ],
    );
  }
}

Widget _buildContainer(BuildContext context, {required String title, Color? color, Color? titleColor}) {
  return Expanded(
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      margin: EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(color: color ?? context.primaryColor, borderRadius: BorderRadius.circular(8)),
      child: Row(
        spacing: 5,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(color: titleColor ?? context.onPrimaryColor, fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      ),
    ),
  );
}
