import 'package:docdoc/core/helpers/extensions.dart';
import 'package:docdoc/core/routing/routes.dart';
import 'package:docdoc/core/theming/colors.dart';
import 'package:docdoc/core/theming/styles.dart';
import 'package:docdoc/core/widgets/custom_button.dart';
import 'package:docdoc/core/widgets/custom_text_field.dart';
import 'package:docdoc/features/login/widgets/legal_terms_text.dart';
import 'package:docdoc/features/login/widgets/login_with_icons_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:phone_form_field/phone_form_field.dart';

class SingupScreen extends StatelessWidget {
  const SingupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Create Account", style: TextStyles.font24BlueBold),
                SizedBox(height: 8.h),
                Text(
                  "Sign up now and start exploring all that our app has to offer. We're excited to welcome you to our community!",
                  style: TextStyles.font9GrayRegular,
                ),
                SizedBox(height: 32.h),
                CustomTextField(hintText: "Name"),
                SizedBox(height: 16.h),
                CustomTextField(hintText: "Email"),
                SizedBox(height: 16.h),
                CustomTextField(hintText: "Password", isPassword: true),
                SizedBox(height: 16.h),
                PhoneFormField(
                  initialValue: PhoneNumber.parse(
                    '+20',
                  ), // or use the controller
                  validator: PhoneValidator.compose([
                    PhoneValidator.required(context),
                    PhoneValidator.validMobile(context),
                  ]),
                  countrySelectorNavigator:
                      const CountrySelectorNavigator.draggableBottomSheet(),
                  onChanged: (phoneNumber) =>
                      print('changed into $phoneNumber'),
                  enabled: true,
                  isCountrySelectionEnabled: true,
                  isCountryButtonPersistent: true,
                  countryButtonStyle: const CountryButtonStyle(
                    showDialCode: true,
                    showIsoCode: true,
                    showFlag: true,
                    flagSize: 16,
                  ),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(
                        color: ColorsManager.bordersGray,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(
                        color: ColorsManager.bordersGray,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(
                        color: ColorsManager.mainBlue,
                      ),
                    ),
                    hintText: 'Phone Number',
                    hintStyle: TextStyles.font12hintGrayRegular,
                  ),
                ),
                SizedBox(height: 24.h),
                CustomButton(
                  buttonText: "Create Account",
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return const AlertDialog(
                          title: Text("Success"),
                          content: Text("Account Created Successfully"),
                        );
                      },
                    ).then((_) {
                      if (context.mounted) {
                        context.pushNamed(Routes.loginScreen);
                      }
                    });
                  },
                ),
                SizedBox(height: 32.h),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        color: ColorsManager.hintGray,
                        height: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      child: Text(
                        "Or sign up with",
                        style: TextStyles.font9GrayRegular.copyWith(
                          color: ColorsManager.hintGray,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        color: ColorsManager.hintGray,
                        height: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                LoginWithIconsRow(),
                SizedBox(height: 32.h),
                LegalTermsText(),
                SizedBox(height: 32.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyles.font9GrayRegular,
                    ),
                    SizedBox(width: 4.w),
                    TextButton(
                      onPressed: () {
                        context.pushNamed(Routes.loginScreen);
                      },
                      child: Text("Login", style: TextStyles.font9BlueRegular),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
