import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:alkhawaga/common/widgets/app_text.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        foregroundColor: context.primaryColor,
        surfaceTintColor: context.primaryColor,
        backgroundColor: context.primaryColor,
        title: Text("سياسة الخصوصية", style: TextStyle(color: context.surfaceContainer, fontSize: 17)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: context.surfaceContainer), // Custom icon + color
          onPressed: () => Navigator.of(context).pop(), // Go back
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(0),
          child: Container(color: context.onPrimaryColor, height: 1),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.bodyMedium(
                "سياسة الخصوصية - شركة الخواجا",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
              ),
              AppText.bodyMedium(
                "نحن في أوكان للصرافة نحترم خصوصيتك ونسعى إلى تقديم تجربة آمنة وشفافة للمستخدمين. نود أن نؤكد أننا لا نقوم بجمع أي بيانات شخصية أو معلومات تعريفية من مستخدمي التطبيق.",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                height: 1.6,
              ),
              SizedBox(height: 50),

              AppText.bodyMedium(
                "1. المعلومات التي لا نقوم بجمعها",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                height: 1.5,
              ),
              AppText.bodyMedium(
                "لا نقوم بجمع أو تخزين أو مشاركة أي من المعلومات التالية:",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
              ),
              AppText.bodyMedium(
                "- الاسم أو البريد الإلكتروني",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                "- رقم الهاتف أو الموقع الجغرافي",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                "- بيانات الحوالات أو المعاملات المالية",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                "- معلومات الجهاز أو ملفات التعريف (كوكيز)",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              SizedBox(height: 10),
              AppText.bodyMedium(
                "2. استخدام التطبيق",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                "تطبيق الخواجا للصرافة يهدف فقط إلى:",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                ". عرض أسعار صرف العملات بشكل لحظي أو محدث",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                ". توفير حاسبة لتحويل العملات",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                ". عرض بيانات ومعلومات عن التطبيق",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                "3. تحديث السياسة",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              AppText.bodyMedium(
                "قد تحدث هذه السياسة مستقبلاً في حال جمعنا خصائص جديدة تتطلب جمع بيانات. سيتم إشعار المستخدم بذلك من خلال التطبيق",
                fontWeight: FontWeight.w400,
                color: context.onPrimaryColor,
                textAlign: TextAlign.start,
                style: TextStyle(fontSize: 19),
                // height: 1.5,
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
