import 'package:alkhawaga/common/extentions/colors_extension.dart';
import 'package:alkhawaga/common/widgets/custom_drop_down.dart';
import 'package:alkhawaga/common/widgets/custom_text_field.dart';
import 'package:alkhawaga/features/home/data/models/exchange_pair.dart';
import 'package:alkhawaga/features/home/data/models/prices_response_model.dart';
import 'package:flutter/material.dart';

class CurrencyAndAmountContainer extends StatefulWidget {
  final List<ExchangePair> exchangePairs;
  final List<Cur> curs;
  final ValueChanged<ExchangePair> onPairSelected;
  final ValueChanged<String> onAmountChange;

  const CurrencyAndAmountContainer({
    super.key,
    required this.exchangePairs,
    required this.onPairSelected,
    required this.onAmountChange,
    required this.curs,
  });

  @override
  State<CurrencyAndAmountContainer> createState() => _CurrencyAndAmountContainerState();
}

class _CurrencyAndAmountContainerState extends State<CurrencyAndAmountContainer> {
  List<ExchangePair> exchangePairs = [];
  Cur? getCurrencyObject(String id) {
    final currency = widget.curs.firstWhere(
      (cur) => cur.id == id,
      orElse: () => Cur(id: '', name: '', op: '', price: '', img: ''),
    );
    return currency;
  }

  @override
  void didUpdateWidget(covariant CurrencyAndAmountContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.exchangePairs != widget.exchangePairs) {
      setState(() {
        exchangePairs = widget.exchangePairs;
      });
    }
  }

  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        color: context.primaryColor,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [BoxShadow(color: Color.fromARGB(77, 0, 0, 0), blurRadius: 5, offset: Offset(0, 3))],
      ),
      child: Row(
        children: [
          Expanded(
            child: CustomDropdown<ExchangePair>(
              menuList: exchangePairs,
              initaValue: exchangePairs.isNotEmpty ? exchangePairs[0] : null,
              compareFn: (a, b) => a.buy?.curfrom == b.buy?.curfrom && a.buy?.curto == b.buy?.curto,
              labelText: "اختر العملات",
              hintText: "اختر العملات",
              valueFontSize: 12,
              itemAsString: (pair) =>
                  "${getCurrencyObject(pair.buy?.curfrom ?? "")!.name} - ${getCurrencyObject(pair.buy?.curto ?? "")!.name}",
              onChanged: (pair) {
                if (pair != null) {
                  widget.onPairSelected(pair); // ✅ send to parent
                }
              },
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: buildTextField(
              hint: "أكتب المبلغ هنا",
              controller: amountController,
              keyboardType: TextInputType.number,
              onChanged: (p0) {
                widget.onAmountChange(p0);
              },
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildTextField({
  required String hint,
  required TextEditingController controller,
  void Function(String)? onChanged,
  String validatorTitle = "",
  int mxLine = 1,
  Widget? sufIcon,
  bool? readOnly,
  dynamic Function()? onTap,
  TextInputType? keyboardType,
  bool needValidation = true,
  FocusNode? focusNode,
  FocusNode? focusOn,
}) {
  return CustomTextField(
    onTap: onTap,
    readOnly: readOnly,
    onChanged: onChanged,
    keyboardType: keyboardType,
    mxLine: mxLine,
    controller: controller,
    hint: hint,
    focusNode: focusNode,
    focusOn: focusOn,

    validator: needValidation
        ? (value) {
            if (value == null || value.isEmpty) {
              return validatorTitle.isNotEmpty ? validatorTitle : "";
            }
            return null;
          }
        : null,
    sufIcon: sufIcon,
  );
}
