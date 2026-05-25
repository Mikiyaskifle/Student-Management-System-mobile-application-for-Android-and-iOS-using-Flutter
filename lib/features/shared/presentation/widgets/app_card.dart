import 'package:flutter/material.dart';
import 'package:student_management_system/core/theme/app_theme.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double? elevation;
  final double? borderRadius;
  final bool hasShadow;
  final bool hasBorder;
  final Color? borderColor;
  final double? borderWidth;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Clip? clipBehavior;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.color,
    this.elevation,
    this.borderRadius,
    this.hasShadow = true,
    this.hasBorder = false,
    this.borderColor,
    this.borderWidth,
    this.onTap,
    this.onLongPress,
    this.clipBehavior,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.surface;
    final effectiveBorderRadius = borderRadius ?? 16;
    final effectiveElevation = elevation ?? (hasShadow ? 2.0 : 0.0);
    final effectivePadding = padding ?? const EdgeInsets.all(20);
    final effectiveMargin = margin ?? EdgeInsets.zero;
    final effectiveBorderColor = borderColor ?? Theme.of(context).dividerTheme.color;
    final effectiveBorderWidth = borderWidth ?? 1.0;

    Widget cardContent = Padding(
      padding: effectivePadding,
      child: child,
    );

    if (clipBehavior != null) {
      cardContent = ClipPath(
        clipper: _CardClipper(borderRadius: effectiveBorderRadius),
        clipBehavior: clipBehavior!,
        child: cardContent,
      );
    }

    final card = Material(
      color: effectiveColor,
      elevation: effectiveElevation,
      borderRadius: BorderRadius.circular(effectiveBorderRadius),
      child: cardContent,
    );

    if (hasBorder) {
      return Container(
        margin: effectiveMargin,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(effectiveBorderRadius),
          border: Border.all(
            color: effectiveBorderColor!,
            width: effectiveBorderWidth,
          ),
        ),
        child: card,
      );
    }

    return Container(
      margin: effectiveMargin,
      child: card,
    );
  }
}

class _CardClipper extends CustomClipper<Path> {
  final double borderRadius;

  _CardClipper({required this.borderRadius});

  @override
  Path getClip(Size size) {
    final path = Path();
    path.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(borderRadius),
      ),
    );
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class AppCardWithHeader extends StatelessWidget {
  final Widget header;
  final Widget child;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double? elevation;
  final double? borderRadius;
  final bool hasShadow;
  final bool hasBorder;
  final Color? borderColor;
  final double? borderWidth;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const AppCardWithHeader({
    super.key,
    required this.header,
    required this.child,
    this.trailing,
    this.padding,
    this.margin,
    this.color,
    this.elevation,
    this.borderRadius,
    this.hasShadow = true,
    this.hasBorder = false,
    this.borderColor,
    this.borderWidth,
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      margin: margin,
      color: color,
      elevation: elevation,
      borderRadius: borderRadius,
      hasShadow: hasShadow,
      hasBorder: hasBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      onTap: onTap,
      onLongPress: onLongPress,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                header,
                if (trailing != null) trailing!,
              ],
            ),
          ),
          const Divider(height: 0),
          Padding(
            padding: padding ?? const EdgeInsets.all(20),
            child: child,
          ),
        ],
      ),
    );
  }
}

class AppCardWithImage extends StatelessWidget {
  final Widget image;
  final Widget child;
  final Widget? footer;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double? elevation;
  final double? borderRadius;
  final bool hasShadow;
  final bool hasBorder;
  final Color? borderColor;
  final double? borderWidth;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final BoxFit? imageFit;
  final double? imageHeight;

  const AppCardWithImage({
    super.key,
    required this.image,
    required this.child,
    this.footer,
    this.padding,
    this.margin,
    this.color,
    this.elevation,
    this.borderRadius,
    this.hasShadow = true,
    this.hasBorder = false,
    this.borderColor,
    this.borderWidth,
    this.onTap,
    this.onLongPress,
    this.imageFit,
    this.imageHeight,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      margin: margin,
      color: color,
      elevation: elevation,
      borderRadius: borderRadius,
      hasShadow: hasShadow,
      hasBorder: hasBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      onTap: onTap,
      onLongPress: onLongPress,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius ?? 16),
              topRight: Radius.circular(borderRadius ?? 16),
            ),
            child: SizedBox(
              height: imageHeight ?? 200,
              width: double.infinity,
              child: image,
            ),
          ),
          Padding(
            padding: padding ?? const EdgeInsets.all(20),
            child: child,
          ),
          if (footer != null) ...[
            const Divider(height: 0),
            Padding(
              padding: const EdgeInsets.all(20),
              child: footer!,
            ),
          ],
        ],
      ),
    );
  }
}

class AppCardListTile extends StatelessWidget {
  final Widget? leading;
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final double? elevation;
  final double? borderRadius;
  final bool hasShadow;
  final bool hasBorder;
  final Color? borderColor;
  final double? borderWidth;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool dense;

  const AppCardListTile({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.padding,
    this.margin,
    this.color,
    this.elevation,
    this.borderRadius,
    this.hasShadow = true,
    this.hasBorder = false,
    this.borderColor,
    this.borderWidth,
    this.onTap,
    this.onLongPress,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: margin,
      color: color,
      elevation: elevation,
      borderRadius: borderRadius,
      hasShadow: hasShadow,
      hasBorder: hasBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      onTap: onTap,
      onLongPress: onLongPress,
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                title,
                if (subtitle != null) ...[
                  if (!dense) const SizedBox(height: 4),
                  subtitle!,
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 16),
            trailing!,
          ],
        ],
      ),
    );
  }
}

class AppCardStats extends StatelessWidget {
  final String title;
  final String value;
  final String? change;
  final bool isPositiveChange;
  final IconData? icon;
  final Color? iconColor;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final bool hasShadow;

  const AppCardStats({
    super.key,
    required this.title,
    required this.value,
    this.change,
    this.isPositiveChange = true,
    this.icon,
    this.iconColor,
    this.backgroundColor,
    this.padding,
    this.margin,
    this.borderRadius,
    this.hasShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = backgroundColor ?? Theme.of(context).colorScheme.surface;
    final effectiveIconColor = iconColor ?? AppTheme.primaryColor;

    return AppCard(
      padding: padding ?? const EdgeInsets.all(20),
      margin: margin,
      color: effectiveBackgroundColor,
      borderRadius: borderRadius,
      hasShadow: hasShadow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              if (icon != null)
                Icon(
                  icon,
                  size: 20,
                  color: effectiveIconColor,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          if (change != null) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  isPositiveChange ? Icons.arrow_upward : Icons.arrow_downward,
                  size: 16,
                  color: isPositiveChange ? AppTheme.successColor : AppTheme.errorColor,
                ),
                const SizedBox(width: 4),
                Text(
                  change!,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isPositiveChange ? AppTheme.successColor : AppTheme.errorColor,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}