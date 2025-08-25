import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:flutter/material.dart';

class InfoContainer extends StatelessWidget {
  final String title;
  final dynamic icon;
  final void Function()? onTap;
  const InfoContainer({super.key, required this.title, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 15),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(color: context.surfaceContainer, borderRadius: BorderRadius.circular(6)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            icon is IconData
                ? Icon(icon, size: 30, color: context.primaryColor)
                : Image.asset(icon, color: context.primaryColor, scale: 4.5),

            Text(
              title,
              style: TextStyle(color: context.primaryColor, fontWeight: FontWeight.bold, fontSize: 17),
              textDirection: TextDirection.ltr,
            ),
          ],
        ),
      ),
    );
  }
}
