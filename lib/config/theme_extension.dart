import 'package:flutter/material.dart';

class CustomBrandColors extends ThemeExtension<CustomBrandColors> {
  final Color brandCardBackground;
  final Color brandAccentText;

  const CustomBrandColors({
    required this.brandCardBackground,
    required this.brandAccentText,
  });

  // Requerido: Crea una copia con posibles valores nuevos
  @override
  CustomBrandColors copyWith({
    Color? brandCardBackground,
    Color? brandAccentText,
  }) {
    return CustomBrandColors(
      brandCardBackground: brandCardBackground ?? this.brandCardBackground,
      brandAccentText: brandAccentText ?? this.brandAccentText,
    );
  }

  // Requerido: Interpola los valores para animaciones de temas
  @override
  CustomBrandColors lerp(covariant ThemeExtension<CustomBrandColors>? other, double t) {
    if (other is! CustomBrandColors) {
      return this;
    }
    return CustomBrandColors(
      brandCardBackground: Color.lerp(brandCardBackground, other.brandCardBackground, t)!,
      brandAccentText: Color.lerp(brandAccentText, other.brandAccentText, t)!,
    );
  }
}