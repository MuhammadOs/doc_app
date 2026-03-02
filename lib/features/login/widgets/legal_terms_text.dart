import 'package:docdoc/core/theming/styles.dart';
import 'package:flutter/material.dart';

class LegalTermsText extends StatelessWidget {
  const LegalTermsText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: 'By logging, you agree to our ',
              style: TextStyles.font9GrayRegular,
            ),
            TextSpan(
              text: 'Terms & Conditions',
              style: TextStyles.font9BlackBold,
            ),
            TextSpan(text: ' and \n', style: TextStyles.font9GrayRegular),
            TextSpan(text: 'Privacy Policy.', style: TextStyles.font9BlackBold),
          ],
        ),
      ),
    );
  }
}
