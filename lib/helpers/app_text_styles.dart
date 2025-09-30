import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

typedef _StyleBuilder = TextStyle Function({TextStyle? textStyle});

class AppTextStyles {
  const AppTextStyles._();

  static final lato = _TextStyleFont(GoogleFonts.lato);
  static final ledger = _TextStyleFont(GoogleFonts.ledger);
}

class _TextStyleFont {
  _TextStyleFont(this._builder);
  final _StyleBuilder _builder;

  late final regular = _TextStyleSize(_builder, FontWeight.w400);
  late final medium = _TextStyleSize(_builder, FontWeight.w500);
  late final semiBold = _TextStyleSize(_builder, FontWeight.w600);
  late final bold = _TextStyleSize(_builder, FontWeight.w700);
}

class _TextStyleSize {
  _TextStyleSize(this._builder, this._fontWeight);
  final FontWeight _fontWeight;
  final _StyleBuilder _builder;

  late final TextStyle s8 = _builder(
    textStyle: TextStyle(
      fontSize: 8,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s810 = _builder(
    textStyle: TextStyle(
      fontSize: 10,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s11 = _builder(
    textStyle: TextStyle(
      fontSize: 11,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s12 = _builder(
    textStyle: TextStyle(
      fontSize: 12,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s13 = _builder(
    textStyle: TextStyle(
      fontSize: 13,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s14 = _builder(
    textStyle: TextStyle(
      fontSize: 13,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s15 = _builder(
    textStyle: TextStyle(
      fontSize: 15,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s16 = _builder(
    textStyle: TextStyle(
      fontSize: 16,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s18 = _builder(
    textStyle: TextStyle(
      fontSize: 18,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s19 = _builder(
    textStyle: TextStyle(
      fontSize: 19,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s20 = _builder(
    textStyle: TextStyle(
      fontSize: 20,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s24 = _builder(
    textStyle: TextStyle(
      fontSize: 24,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s26 = _builder(
    textStyle: TextStyle(
      fontSize: 26,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s28 = _builder(
    textStyle: TextStyle(
      fontSize: 28,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s30 = _builder(
    textStyle: TextStyle(
      fontSize: 30,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s34 = _builder(
    textStyle: TextStyle(
      fontSize: 34,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s48 = _builder(
    textStyle: TextStyle(
      fontSize: 48,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
  late final TextStyle s60 = _builder(
    textStyle: TextStyle(
      fontSize: 60,
      color: AppColors.textPrimary,
      fontWeight: _fontWeight,
    ),
  );
}
