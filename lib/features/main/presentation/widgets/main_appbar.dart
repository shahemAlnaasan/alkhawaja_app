import 'package:alkhawaga/common/extentions/size_extension.dart';
import 'package:alkhawaga/common/state_managment/bloc_state.dart';
import 'package:alkhawaga/core/di/injection.dart';
import 'package:alkhawaga/features/home/presentation/bloc/home_bloc.dart';
import 'package:alkhawaga/features/main/presentation/widgets/new_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../common/extentions/colors_extension.dart';
import 'package:alkhawaga/generated/assets.gen.dart';

AppBar mainAppbar(BuildContext context, {void Function()? onTap}) {
  return AppBar(
    toolbarHeight: 60,
    backgroundColor: context.background,
    elevation: 0,
    surfaceTintColor: context.background,
    automaticallyImplyLeading: false,
    actionsPadding: const EdgeInsets.only(left: 15),

    // titleTextStyle: TextStyle(fontWeight: FontWeight.w100),
    title: Text(
      "شركة الخواجا للصرافة والحوالات المالية",
      style: TextStyle(fontSize: 15, color: context.surfaceContainer),
    ),
    leading: Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Image.asset(Assets.images.logo.logo.path, scale: 10, filterQuality: FilterQuality.high),
    ),
    leadingWidth: 65,

    // actions: [buildActionButton(icon: Assets.images.share.path, onPressed: () {}, context: context)],
    bottom: PreferredSize(
      preferredSize: const Size.fromHeight(50),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            BlocProvider(
              create: (context) => getIt<HomeBloc>()..add(GetNewsEvent()),
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state.getNewsStatus == Status.success && state.newsResponse != null) {
                    List<String> statusList = state.newsResponse!.statuses.values
                        .map((statusData) => statusData.status)
                        .toList();

                    return NewsBar(newsList: statusList);
                  }
                  return Container(
                    height: 40,
                    width: context.screenWidth,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: const Color.fromARGB(255, 213, 219, 255),
                    ),
                    child: Text(" "),
                  );
                },
              ),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    ),
  );
}

Widget buildActionButton({
  required String icon,
  double? scale,
  required void Function()? onPressed,
  required BuildContext context,
}) {
  return GestureDetector(
    onTap: onPressed,
    child: Image.asset(icon, scale: scale ?? 4, color: Color.fromARGB(255, 31, 57, 95)),
  );
}
