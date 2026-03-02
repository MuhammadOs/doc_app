import 'package:docdoc/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TextStyles {
  static TextStyle font24BoldBlack = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
  static TextStyle font32BlueBold = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    color: ColorsManager.mainBlue,
  );
  static TextStyle font24BlueBold = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: ColorsManager.mainBlue,
  );
  static TextStyle font9GrayRegular = TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w400,
    color: ColorsManager.gray,
  );
  static TextStyle font9BlueRegular = TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w400,
    color: ColorsManager.mainBlue,
  );
  static TextStyle font13WhiteSemiBold = TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );
  static TextStyle font12hintGrayRegular = TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    color: ColorsManager.hintGray,
  );
  static TextStyle font9BlackBold = TextStyle(
    fontSize: 9.sp,
    fontWeight: FontWeight.w700,
    color: Colors.black,
  );
}
