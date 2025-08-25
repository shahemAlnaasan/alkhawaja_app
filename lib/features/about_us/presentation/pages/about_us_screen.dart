import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:alkhawaga/common/extentions/size_extension.dart';
import 'package:alkhawaga/common/state_managment/bloc_state.dart';
import 'package:alkhawaga/common/utils/url_launche_helper.dart';
import 'package:alkhawaga/common/widgets/app_text.dart';
import 'package:alkhawaga/features/about_us/presentation/pages/privacy_policy_screen.dart';
import 'package:alkhawaga/features/about_us/presentation/widgets/icon_container.dart';
import 'package:alkhawaga/features/about_us/presentation/widgets/info_container.dart';
import 'package:alkhawaga/features/about_us/presentation/widgets/privacy_policy_container.dart';
import 'package:alkhawaga/features/home/presentation/bloc/home_bloc.dart';
import 'package:alkhawaga/generated/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AboutUsScreen extends StatefulWidget {
  const AboutUsScreen({super.key});

  @override
  State<AboutUsScreen> createState() => _AboutUsScreenState();
}

class _AboutUsScreenState extends State<AboutUsScreen> {
  String phoneNumber = "";
  String url = "";
  String address = "";

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.getInfoStatus == Status.success && state.infoResponse != null) {
          setState(() {
            phoneNumber = state.infoResponse!.phone;
            url = state.infoResponse!.website;
            address = state.infoResponse!.address;
          });
        }
      },
      child: Scaffold(
        backgroundColor: context.background,
        body: RefreshIndicator(
          color: context.onPrimaryColor,
          backgroundColor: context.primaryColor,
          onRefresh: () async {
            context.read<HomeBloc>().add(GetInfoEvent());
          },

          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Container(
              width: context.screenWidth,
              padding: EdgeInsets.only(left: 20, right: 20, bottom: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(Assets.images.logo.logo.path, scale: 4),
                  AppText.bodyMedium(
                    "العنــــــــــوان:",
                    fontWeight: FontWeight.w400,
                    color: context.surfaceContainer,
                    style: TextStyle(fontSize: 19),
                  ),
                  SizedBox(height: 10),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 3, // space between items
                    children: [
                      AppText.bodyMedium(
                        address,
                        fontWeight: FontWeight.w400,
                        color: context.surfaceContainer,
                        style: TextStyle(fontSize: 19),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Divider(thickness: 1, color: context.surfaceContainer),
                  InfoContainer(
                    title: phoneNumber,
                    icon: Icons.phone,
                    onTap: () {
                      UrlLaucncheHelper.launchWhatsApp(phoneNumber);
                    },
                  ),
                  SizedBox(height: 10),
                  InfoContainer(title: "Mail", icon: Icons.mail, onTap: () {}),
                  SizedBox(height: 10),
                  InfoContainer(
                    title: url,
                    icon: Assets.images.world.path,
                    onTap: () {
                      UrlLaucncheHelper.launchWebUrl(url);
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconContainer(
                        icon: Icons.location_on,
                        onTap: () {
                          UrlLaucncheHelper.launchWebUrl(url);
                        },
                      ),
                      IconContainer(
                        icon: Assets.images.world.path,
                        onTap: () {
                          UrlLaucncheHelper.launchWebUrl(url);
                        },
                      ),
                      IconContainer(
                        icon: Assets.images.facebook.path,
                        onTap: () {
                          UrlLaucncheHelper.launchWebUrl(url);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  PrivacyPolicyContainer(
                    onTap: () => Navigator.of(
                      context,
                      rootNavigator: true,
                    ).push(MaterialPageRoute(builder: (context) => PrivacyPolicyScreen())),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
