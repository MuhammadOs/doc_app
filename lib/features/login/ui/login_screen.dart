import 'package:docdoc/core/helpers/extensions.dart';
import 'package:docdoc/core/routing/routes.dart';
import 'package:docdoc/core/theming/colors.dart';
import 'package:docdoc/core/theming/styles.dart';
import 'package:docdoc/core/widgets/custom_button.dart';
import 'package:docdoc/core/widgets/custom_text_field.dart';
import 'package:docdoc/features/login/widgets/legal_terms_text.dart';
import 'package:docdoc/features/login/widgets/login_with_icons_row.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isChecked = false;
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
                Text("Welcome Back", style: TextStyles.font24BlueBold),
                SizedBox(height: 8.h),
                Text(
                  "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
                  style: TextStyles.font9GrayRegular,
                ),
                SizedBox(height: 32.h),
                CustomTextField(hintText: "Email"),
                SizedBox(height: 16.h),
                CustomTextField(hintText: "Password", isPassword: true),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: isChecked,
                          onChanged: (value) {
                            if (value != null) {
                              if (kDebugMode) {
                                print(value);
                              }
                              setState(() {
                                isChecked = value;
                              });
                            }
                          },
                          side: BorderSide(color: ColorsManager.gray),
                          checkColor: Colors.white,
                          activeColor: ColorsManager.mainBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                        ),
                        Text("Remember me", style: TextStyles.font9GrayRegular),
                      ],
                    ),
                    Text(
                      "Forgot Password?",
                      style: TextStyles.font9BlueRegular,
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                CustomButton(
                  buttonText: "Login",
                  onPressed: () {
                    context.pushNamed(Routes.homeScreen);
                  },
                ),
                SizedBox(height: 32.h),
                Row(
      children: [
        Expanded(child: Container(color: ColorsManager.hintGray, height: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: Text(
            "Or sign in with",
            style: TextStyles.font9GrayRegular.copyWith(
              color: ColorsManager.hintGray,
            ),
          ),
        ),
        Expanded(child: Container(color: ColorsManager.hintGray, height: 1)),
      ],
    ),
                SizedBox(height: 24.h),
                LoginWithIconsRow(),
                SizedBox(height: 32.h),
                LegalTermsText(),
                SizedBox(height: 32.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyles.font9GrayRegular,
                    ),
                    SizedBox(width: 4.w),
                    TextButton(
                      onPressed: () {
                        context.pushNamed(Routes.signupScreen);
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyles.font9BlueRegular,
                      ),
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
