import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final List<Color>? colors;
  final IconData? icon;
  final EdgeInsetsGeometry? padding;
  final bool useGradient;

  const GradientButton({
    super.key,
    required this.text,
    this.onPressed,
    this.colors,
    this.icon,
    this.padding,
    this.useGradient = true,
  });

  @override
  Widget build(BuildContext context) {
    final gradientColors = colors ?? [AppTheme.primaryColor, AppTheme.primaryDark];
    
    Widget buttonContent = Container(
      padding: padding ?? const EdgeInsets.symmetric(
        horizontal: 32,
        vertical: 18,
      ),
      decoration: BoxDecoration(
        gradient: useGradient
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: gradientColors,
              )
            : null,
        color: useGradient ? null : AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 22, color: Colors.white),
            const SizedBox(width: 10),
          ],
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
        ],
      ),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: buttonContent,
      ),
    );
  }
}

