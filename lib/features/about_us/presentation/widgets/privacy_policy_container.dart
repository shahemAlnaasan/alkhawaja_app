import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:alkhawaga/generated/assets.gen.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyContainer extends StatelessWidget {
  final void Function()? onTap;
  const PrivacyPolicyContainer({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 300,
        margin: EdgeInsets.symmetric(horizontal: 30),
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        decoration: BoxDecoration(
          color: context.primaryColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Color.fromARGB(77, 0, 0, 0), blurRadius: 5, offset: Offset(0, 3))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "سياسة الخصوصية",
              style: TextStyle(color: context.surfaceContainer, fontWeight: FontWeight.bold, fontSize: 17),
            ),

            Image.asset(Assets.images.warning.path, scale: 4, color: context.surfaceContainer),
          ],
        ),
      ),
    );
  }
}
