import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';
import 'package:alkhawaga/features/home/presentation/widgets/bouncing_arrow.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ExchangePriceContainer extends StatelessWidget {
  final PriceValue? buyPrice;
  final PriceValue? sellPrice;
  final List<Cur> curs;

  const ExchangePriceContainer({super.key, this.buyPrice, this.sellPrice, required this.curs});
  String formatPrice(String priceStr) {
    double price = double.tryParse(priceStr) ?? 0.0;

    if (price == price.toInt()) {
      return price.toInt().toString();
    } else {
      return price.toStringAsFixed(3);
    }
  }

  Cur? getCurrencyObject(String id) {
    final currency = curs.firstWhere(
      (cur) => cur.id == id,
      orElse: () => Cur(id: '', name: '', op: '', price: '', img: ''),
    );
    return currency;
  }

  @override
  Widget build(BuildContext context) {
    final from = buyPrice?.curfrom ?? sellPrice?.curfrom ?? "";
    final to = buyPrice?.curto ?? sellPrice?.curto ?? "";

    return Column(
      spacing: 5,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(color: context.surfaceContainer, borderRadius: BorderRadius.circular(8)),
            child: Skeleton.ignore(
              child: Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    from.toUpperCase(),
                    style: TextStyle(color: context.primaryColor, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    to.toUpperCase(),
                    style: TextStyle(color: context.primaryColor, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ),

        ///
        ///
        //////
        Container(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(color: context.primaryContainer, borderRadius: BorderRadius.circular(8)),
          child: Skeleton.ignore(
            child: Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  "https://kawaja2025.com/x5k4e/img/${getCurrencyObject(from)!.img}",
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (context, error, stackTrace) {
                    return SizedBox.shrink();
                  },
                ),

                Text(
                  "${getCurrencyObject(from)!.name} - ${getCurrencyObject(to)!.name}",
                  style: TextStyle(color: context.primaryColor, fontWeight: FontWeight.bold, fontSize: 18),
                ),
                Image.network(
                  "https://kawaja2025.com/x5k4e/img/${getCurrencyObject(to)!.img}",
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (context, error, stackTrace) {
                    return SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),

        ///
        ///
        //////
        Container(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(color: context.surfaceContainer, borderRadius: BorderRadius.circular(8)),
          child: Column(
            spacing: 20,
            children: [
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSubContainer(context, title: "الشراء"),
                  BouncingArrow(bounceUp: true, icon: Icons.keyboard_arrow_up_rounded, color: Colors.green),
                  _buildSubContainer(context, title: "البيع"),
                ],
              ),
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSubContainer(context, title: formatPrice(buyPrice?.price ?? "0.0")),
                  BouncingArrow(bounceUp: false, icon: Icons.keyboard_arrow_down_rounded, color: Colors.red),
                  _buildSubContainer(context, title: formatPrice(sellPrice?.price ?? "0.0")),
                ],
              ),
            ],
          ),
        ),
        Divider(color: context.onPrimaryColor, thickness: 1),
      ],
    );
  }
}

Widget _buildSubContainer(BuildContext context, {required String title}) {
  return Expanded(
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
      margin: EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(color: context.primaryColor, borderRadius: BorderRadius.circular(5)),
      child: Skeleton.ignore(
        child: Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(color: context.onPrimaryColor, fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
