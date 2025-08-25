import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:alkhawaga/common/state_managment/bloc_state.dart';
import 'package:alkhawaga/common/widgets/app_text.dart';
import 'package:alkhawaga/features/calculator/presentation/widgets/currency_and_amount_container.dart';
import 'package:alkhawaga/features/calculator/presentation/widgets/price_container.dart';
import 'package:alkhawaga/features/calculator/presentation/widgets/price_header.dart';
import 'package:alkhawaga/features/home/data/models/exchange_pair.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';
import 'package:alkhawaga/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  List<PriceValue> pricesList = [];
  List<Cur> curs = [];
  List<ExchangePair> exchangePairs = [];
  ExchangePair? selectedPair;
  String? moneyAmount;
  String? buyPrice;
  String? sellPrice;
  double fromSellValue = 0.0;
  double fromBuyValue = 0.0;

  double toSellValue = 0.0;
  double toBuyValue = 0.0;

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

  void setPrices() {
    final double amount = double.tryParse(moneyAmount ?? "0") ?? 0;
    final double buyPrice = double.tryParse(selectedPair?.buy?.price ?? "0") ?? 0;
    final double sellPrice = double.tryParse(selectedPair?.sell?.price ?? "0") ?? 0;

    fromSellValue = amount * buyPrice; // بيع
    fromBuyValue = amount * sellPrice; // شراء

    toSellValue = amount / buyPrice; // بيع
    toBuyValue = amount / sellPrice; // شراء
  }

  String _formatNumber(double value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(3).replaceFirst(RegExp(r'0+$'), '').replaceFirst(RegExp(r'\.$'), '');
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.getPricesStatus == Status.success && state.getPricesResponse != null) {
          setState(() {
            curs = state.getPricesResponse!.curs;
            pricesList = state.getPricesResponse!.prices.values.toList();
            exchangePairs = groupPrices(pricesList);

            // Set default selected pair
            if (exchangePairs.isNotEmpty) {
              selectedPair = exchangePairs[0];
            }
          });
        }
      },
      child: Scaffold(
        backgroundColor: context.background,
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.bodyMedium("تحويل المبلغ من :", fontWeight: FontWeight.w400),
                const SizedBox(height: 20),

                CurrencyAndAmountContainer(
                  exchangePairs: exchangePairs,
                  curs: curs,
                  onPairSelected: (pair) {
                    setState(() {
                      selectedPair = pair;
                      setPrices();
                    });
                  },
                  onAmountChange: (value) {
                    setState(() {
                      moneyAmount = value;
                      setPrices();
                    });
                  },
                ),

                const SizedBox(height: 20),
                const PriceHeader(),
                const SizedBox(height: 20),

                PriceContainer(
                  currency: selectedPair?.buy?.curfrom ?? "",
                  firstValue: _formatNumber(fromSellValue),
                  secondValue: _formatNumber(fromBuyValue),
                ),
                const SizedBox(height: 20),
                PriceContainer(
                  currency: selectedPair?.sell?.curfrom ?? "",
                  firstValue: _formatNumber(toSellValue),
                  secondValue: _formatNumber(toBuyValue),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
