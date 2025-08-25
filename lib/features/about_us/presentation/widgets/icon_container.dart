import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:flutter/material.dart';

class IconContainer extends StatelessWidget {
  final dynamic icon;
  final void Function()? onTap;

  const IconContainer({super.key, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        decoration: BoxDecoration(color: context.surfaceContainer, borderRadius: BorderRadius.circular(4)),
        child: icon is IconData
            ? Icon(icon, size: 35, color: context.primaryColor)
            : Image.asset(icon, color: context.primaryColor, scale: 4),
      ),
    );
  }
}
