import 'package:docdoc/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LoginWithIconsRow extends StatelessWidget {
  const LoginWithIconsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 36.w,
          height: 36.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorsManager.fillGray,
          ),
          child: Center(
            child: SvgPicture.asset(
              "assets/svgs/google.svg",
              width: 24.w,
              height: 24.h,
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Container(
          width: 36.w,
          height: 36.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorsManager.fillGray,
          ),
          child: Center(
            child: SvgPicture.asset(
              "assets/svgs/facebook.svg",
              width: 24.w,
              height: 24.h,
            ),
          ),
        ),

        SizedBox(width: 16.w),
        Container(
          width: 36.w,
          height: 36.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorsManager.fillGray,
          ),
          child: Center(
            child: SvgPicture.asset(
              "assets/svgs/apple.svg",
              width: 24.w,
              height: 24.h,
            ),
          ),
        ),
      ],
    );
  }
}
