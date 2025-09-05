import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:openfashion/components/custom_appbar.dart';
import 'package:openfashion/components/custom_text.dart';

import '../components/custom_botton.dart';

class PaymentMethod extends StatefulWidget {
  const PaymentMethod({super.key});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(isblackk: false),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Center(
                        child: CustomText(
                          text: 'Payment method'.toUpperCase(),
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                      Gap(8),
                      Center(
                        child: SvgPicture.asset(
                          'assets/icons/8.svg',
                          width: 120,
                        ),
                      ),
                      Gap(20),
                      CreditCardWidget(
                        cardBgColor: Colors.black,
                        cardNumber: cardNumber,
                        expiryDate: expiryDate,
                        cardHolderName: cardHolderName,
                        cvvCode: cvvCode,
                        showBackView: isCvvFocused,
                        obscureCardNumber: true,
                        obscureCardCvv: true,
                        isHolderNameVisible: true,
                        onCreditCardWidgetChange: (brand) {},
                      ),
                      CreditCardForm(
                        formKey: formKey,
                        cardNumber: cardNumber,
                        expiryDate: expiryDate,
                        cardHolderName: cardHolderName,
                        cvvCode: cvvCode,
                        isCardHolderNameUpperCase: true,
                        onCreditCardModelChange: (CreditCardModel data) {
                          setState(() {
                            cardNumber = data.cardNumber;
                            expiryDate = data.expiryDate;
                            cardHolderName = data.cardHolderName;
                            cvvCode = data.cvvCode;
                            isCvvFocused = data.isCvvFocused;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                Gap(90),
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: 'Add Card'.toUpperCase(),

                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        final data = {
                          'number': cardNumber,
                          'date': expiryDate,
                          'name': cardHolderName,
                          'cvv': cvvCode,
                        };
                        Navigator.pop(context, data);
                      } else {
                        return;
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
