import 'package:flutter/material.dart';

class NormalText extends StatelessWidget {
  final double? fontSize;
  final bool isBold;
  final bool hasUnderline;
  final String text;
  final bool isCentered;
  final Color? color;
  final int? maxline;
  final double? letterspacing;
  final double? lineHight;
  final FontWeight? fontWeight;
  final bool isUpper;
  final double? minFontSize;
  const NormalText(
    this.text, {
    super.key,
    this.isUpper = false,
    this.fontSize,
    this.minFontSize,
    this.fontWeight,
    this.lineHight,
    this.isBold = false,
    this.hasUnderline = false,
    this.isCentered = false,
    this.color,
    this.maxline,
    this.letterspacing,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      isUpper ? text.toUpperCase() : text,
      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
        fontSize: fontSize ?? kDefaultFontSize - 2,
        fontWeight: isBold ? FontWeight.bold : fontWeight ?? FontWeight.normal,
        decoration: hasUnderline ? TextDecoration.underline : null,
        color: color ?? Theme.of(context).primaryTextTheme.displayLarge!.color,
        height: lineHight ?? 1.2,
        letterSpacing: letterspacing,
      ),
      textAlign: isCentered ? TextAlign.center : null,
      maxLines: maxline,
      overflow: maxline == null ? null : TextOverflow.ellipsis,
    );
  }
}
