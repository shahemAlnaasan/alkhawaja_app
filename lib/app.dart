import 'dart:ui';

import 'package:alkhawaga/common/theme/app_theme.dart';
import 'package:catcher_2/core/catcher_2.dart' show Catcher2;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'features/main/presentation/pages/splash_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
      child: MaterialApp(
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.mouse,
            PointerDeviceKind.touch,
            PointerDeviceKind.stylus,
            PointerDeviceKind.unknown,
          },
        ),
        theme: AppTheme.lightTheme.copyWith(
          appBarTheme: const AppBarTheme(
            systemOverlayStyle: SystemUiOverlayStyle(
              systemNavigationBarContrastEnforced: true,
              systemStatusBarContrastEnforced: true, // stop Android from altering your color
              systemNavigationBarIconBrightness: Brightness.light,
              systemNavigationBarDividerColor: Color(0xff26436c),
              systemNavigationBarColor: Color(0xff26436c),
              statusBarColor: Color(0xff26436c), // will now stay dark blue
              statusBarIconBrightness: Brightness.light, // white icons
              statusBarBrightness: Brightness.dark, // iOS dark background
            ),
          ),
        ),
        navigatorKey: Catcher2.navigatorKey,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        home: HomeDecider(),
      ),
    );
  }
}
