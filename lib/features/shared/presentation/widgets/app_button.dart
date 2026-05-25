import 'package:flutter/material.dart';
import 'package:student_management_system/core/theme/app_theme.dart';

class AppButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final bool isLoading;
  final bool isDisabled;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? disabledColor;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final double? elevation;
  final bool fullWidth;
  final IconData? icon;
  final ButtonStyle? style;

  const AppButton._({
    super.key,
    required this.onPressed,
    required this.child,
    this.isLoading = false,
    this.isDisabled = false,
    this.backgroundColor,
    this.foregroundColor,
    this.disabledColor,
    this.padding,
    this.borderRadius,
    this.elevation,
    this.fullWidth = false,
    this.icon,
    this.style,
  });

  factory AppButton.primary({
    Key? key,
    required VoidCallback? onPressed,
    required Widget child,
    bool isLoading = false,
    bool isDisabled = false,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
    double? elevation,
    bool fullWidth = false,
    IconData? icon,
  }) {
    return AppButton._(
      key: key,
      onPressed: onPressed,
      child: child,
      isLoading: isLoading,
      isDisabled: isDisabled,
      backgroundColor: AppTheme.primaryColor,
      foregroundColor: Colors.white,
      disabledColor: Colors.grey.shade300,
      padding: padding,
      borderRadius: borderRadius,
      elevation: elevation,
      fullWidth: fullWidth,
      icon: icon,
    );
  }

  factory AppButton.secondary({
    Key? key,
    required VoidCallback? onPressed,
    required Widget child,
    bool isLoading = false,
    bool isDisabled = false,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
    double? elevation,
    bool fullWidth = false,
    IconData? icon,
  }) {
    return AppButton._(
      key: key,
      onPressed: onPressed,
      child: child,
      isLoading: isLoading,
      isDisabled: isDisabled,
      backgroundColor: Colors.transparent,
      foregroundColor: AppTheme.primaryColor,
      disabledColor: Colors.grey.shade300,
      padding: padding,
      borderRadius: borderRadius,
      elevation: elevation,
      fullWidth: fullWidth,
      icon: icon,
    );
  }

  factory AppButton.outlined({
    Key? key,
    required VoidCallback? onPressed,
    required Widget child,
    bool isLoading = false,
    bool isDisabled = false,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
    double? elevation,
    bool fullWidth = false,
    IconData? icon,
    Color? borderColor,
  }) {
    return AppButton._(
      key: key,
      onPressed: onPressed,
      child: child,
      isLoading: isLoading,
      isDisabled: isDisabled,
      backgroundColor: Colors.transparent,
      foregroundColor: AppTheme.primaryColor,
      disabledColor: Colors.grey.shade300,
      padding: padding,
      borderRadius: borderRadius,
      elevation: elevation,
      fullWidth: fullWidth,
      icon: icon,
      style: ButtonStyle(
        side: MaterialStateProperty.all(
          BorderSide(
            color: borderColor ?? AppTheme.primaryColor,
            width: 1,
          ),
        ),
      ),
    );
  }

  factory AppButton.danger({
    Key? key,
    required VoidCallback? onPressed,
    required Widget child,
    bool isLoading = false,
    bool isDisabled = false,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
    double? elevation,
    bool fullWidth = false,
    IconData? icon,
  }) {
    return AppButton._(
      key: key,
      onPressed: onPressed,
      child: child,
      isLoading: isLoading,
      isDisabled: isDisabled,
      backgroundColor: AppTheme.errorColor,
      foregroundColor: Colors.white,
      disabledColor: Colors.grey.shade300,
      padding: padding,
      borderRadius: borderRadius,
      elevation: elevation,
      fullWidth: fullWidth,
      icon: icon,
    );
  }

  factory AppButton.success({
    Key? key,
    required VoidCallback? onPressed,
    required Widget child,
    bool isLoading = false,
    bool isDisabled = false,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
    double? elevation,
    bool fullWidth = false,
    IconData? icon,
  }) {
    return AppButton._(
      key: key,
      onPressed: onPressed,
      child: child,
      isLoading: isLoading,
      isDisabled: isDisabled,
      backgroundColor: AppTheme.successColor,
      foregroundColor: Colors.white,
      disabledColor: Colors.grey.shade300,
      padding: padding,
      borderRadius: borderRadius,
      elevation: elevation,
      fullWidth: fullWidth,
      icon: icon,
    );
  }

  factory AppButton.icon({
    Key? key,
    required VoidCallback? onPressed,
    required IconData icon,
    double iconSize = 24,
    Color? iconColor,
    bool isLoading = false,
    bool isDisabled = false,
    EdgeInsetsGeometry? padding,
    double? borderRadius,
    double? elevation,
    Color? backgroundColor,
  }) {
    return AppButton._(
      key: key,
      onPressed: onPressed,
      child: Icon(
        icon,
        size: iconSize,
        color: iconColor,
      ),
      isLoading: isLoading,
      isDisabled: isDisabled,
      backgroundColor: backgroundColor ?? Colors.transparent,
      foregroundColor: iconColor,
      disabledColor: Colors.grey.shade300,
      padding: padding ?? const EdgeInsets.all(12),
      borderRadius: borderRadius ?? 12,
      elevation: elevation ?? 0,
      fullWidth: false,
      icon: null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isDisabled && !isLoading;
    final effectivePadding = padding ?? const EdgeInsets.symmetric(
      horizontal: 24,
      vertical: 16,
    );
    final effectiveBorderRadius = borderRadius ?? 12;
    final effectiveElevation = elevation ?? 2;

    Widget buttonChild = isLoading
        ? SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                foregroundColor ?? Colors.white,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 20,
                  color: foregroundColor,
                ),
                const SizedBox(width: 8),
              ],
              child,
            ],
          );

    if (fullWidth) {
      buttonChild = Center(child: buttonChild);
    }

    final buttonStyle = style ?? ElevatedButton.styleFrom(
      backgroundColor: isEnabled
          ? backgroundColor
          : disabledColor ?? Colors.grey.shade300,
      foregroundColor: isEnabled
          ? foregroundColor
          : Colors.grey.shade600,
      padding: effectivePadding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(effectiveBorderRadius),
      ),
      elevation: effectiveElevation,
      shadowColor: Colors.black.withOpacity(0.1),
    );

    return ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: buttonStyle,
      child: buttonChild,
    );
  }
}

class AppTextButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final bool isLoading;
  final bool isDisabled;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;

  const AppTextButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.isLoading = false,
    this.isDisabled = false,
    this.color,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isDisabled && !isLoading;
    final effectiveColor = color ?? AppTheme.primaryColor;

    return TextButton(
      onPressed: isEnabled ? onPressed : null,
      style: TextButton.styleFrom(
        foregroundColor: effectiveColor,
        padding: padding,
        shape: borderRadius != null
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius!),
              )
            : null,
      ),
      child: isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(effectiveColor),
              ),
            )
          : child,
    );
  }
}

class AppIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final IconData icon;
  final double size;
  final Color? color;
  final Color? backgroundColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool isLoading;
  final bool isDisabled;

  const AppIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.size = 24,
    this.color,
    this.backgroundColor,
    this.borderRadius,
    this.padding,
    this.isLoading = false,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isDisabled && !isLoading;
    final effectiveColor = color ?? Theme.of(context).colorScheme.onSurface;
    final effectiveBackgroundColor = backgroundColor ?? Colors.transparent;

    return Container(
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: BorderRadius.circular(borderRadius ?? 8),
      ),
      child: IconButton(
        onPressed: isEnabled ? onPressed : null,
        icon: isLoading
            ? SizedBox(
                width: size,
                height: size,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(effectiveColor),
                ),
              )
            : Icon(
                icon,
                size: size,
                color: isEnabled ? effectiveColor : Colors.grey.shade400,
              ),
        padding: padding ?? EdgeInsets.zero,
        constraints: const BoxConstraints(),
      ),
    );
  }
}