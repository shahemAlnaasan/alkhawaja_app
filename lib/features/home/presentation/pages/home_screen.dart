import 'package:alkhawaga/common/consts/model_usage.dart';
import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:alkhawaga/common/state_managment/bloc_state.dart';
import 'package:alkhawaga/common/widgets/app_text.dart';
import 'package:alkhawaga/common/widgets/large_button.dart';
import 'package:alkhawaga/common/widgets/toast_dialog.dart';
import 'package:alkhawaga/features/home/data/models/exchange_pair.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';
import 'package:alkhawaga/features/home/presentation/bloc/home_bloc.dart';
import 'package:alkhawaga/features/home/presentation/widgets/exchange_price_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:toastification/toastification.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<PriceValue> pricesList = [];
  List<Cur> curs = [];
  List<ExchangePair> exchangePairs = [];
  String time = "";
  bool isAutoRefreshing = false;
  List<ExchangePair> groupPrices(List<PriceValue> pricesList) {
    final Map<String, ExchangePair> grouped = {};

    for (final price in pricesList) {
      final ids = [price.curfrom.trim().toUpperCase(), price.curto.trim().toUpperCase()]..sort();
      final key = '${ids[0]}-${ids[1]}';

      final existing = grouped[key] ?? ExchangePair();
      if (price.catagory.toLowerCase() == "buy") {
        grouped[key] = ExchangePair(buy: price, sell: existing.sell);
      } else if (price.catagory.toLowerCase() == "sell") {
        grouped[key] = ExchangePair(buy: existing.buy, sell: price);
      }
    }

    return grouped.values.toList();
  }

  void _startAutoRefresh() {
    if (isAutoRefreshing) return; // 👈 don’t start twice
    isAutoRefreshing = true;

    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 5));
      if (!mounted) return false;
      context.read<HomeBloc>().add(GetPricesEvent());
      return true; // keep looping
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.getPricesStatus == Status.failure) {
          ToastificationDialog.showToast(msg: state.errorMessage!, context: context, type: ToastificationType.error);
        }
        if (state.getPricesStatus == Status.success && state.getPricesResponse != null) {
          setState(() {
            time = state.getPricesResponse!.time;
          });
          _startAutoRefresh();
        }
      },
      child: Scaffold(
        backgroundColor: context.background,
        body: Builder(
          builder: (context) {
            return RefreshIndicator(
              color: context.onPrimaryColor,
              backgroundColor: context.primaryColor,
              onRefresh: () async {
                context.read<HomeBloc>().add(GetPricesEvent());
              },

              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    Divider(color: context.onPrimaryColor, thickness: 1),
                    SizedBox(height: 1),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 3,
                      children: [
                        AppText.bodyMedium("اخر تحديث:", fontWeight: FontWeight.w400),
                        AppText.bodyMedium(time, fontWeight: FontWeight.w400),
                      ],
                    ),
                    SizedBox(height: 4),
                    Divider(color: context.onPrimaryColor, thickness: 1),

                    // 👇 Make this take remaining space
                    Expanded(
                      child: BlocBuilder<HomeBloc, HomeState>(
                        builder: (context, state) {
                          if (state.getPricesStatus == Status.loading || state.getPricesStatus == Status.initial) {
                            return ListView.builder(
                              itemCount: 4,
                              itemBuilder: (context, index) => Skeletonizer(
                                enabled: true,
                                containersColor: const Color.fromARGB(63, 158, 158, 158),
                                enableSwitchAnimation: true,
                                child: ExchangePriceContainer(
                                  buyPrice: ModelUsage().priceValue,
                                  sellPrice: ModelUsage().priceValue,
                                  curs: [],
                                ),
                              ),
                            );
                          }
                          if (state.getPricesStatus == Status.success && state.getPricesResponse != null) {
                            // triggerPricesUpdate(context);
                            pricesList = state.getPricesResponse!.prices.values.toList();
                            curs = state.getPricesResponse!.curs;
                            exchangePairs = groupPrices(pricesList);

                            return ListView.builder(
                              itemCount: exchangePairs.length,
                              itemBuilder: (context, i) {
                                final pair = exchangePairs[i];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: ExchangePriceContainer(buyPrice: pair.buy, sellPrice: pair.sell, curs: curs),
                                );
                              },
                            );
                          }

                          if (state.getPricesStatus == Status.failure) {
                            return Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  AppText.bodyLarge("لايوجد نشرة اسعار لعرضها", fontWeight: FontWeight.w400),
                                  SizedBox(height: 10),
                                  LargeButton(
                                    onPressed: () {
                                      context.read<HomeBloc>().add(GetPricesEvent());
                                    },
                                    backgroundColor: context.surfaceContainer,
                                    text: "اعادة المحاولة",
                                    textStyle: TextStyle(color: context.primaryColor),
                                  ),
                                ],
                              ),
                            );
                          }
                          return SizedBox.shrink();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
