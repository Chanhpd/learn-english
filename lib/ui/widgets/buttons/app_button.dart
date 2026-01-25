import 'package:flutter/material.dart';
import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';

enum AppButtonType {
  primary,
  secondary,
  accent,
  outline,
  text,
}

enum AppButtonSize {
  small,
  medium,
  large,
}

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final AppButtonSize size;
  final bool isLoading;
  final Widget? icon;
  final bool fullWidth;

  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.size = AppButtonSize.medium,
    this.isLoading = false,
    this.icon,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: _getHeight(),
      child: _buildButton(),
    );
  }

  Widget _buildButton() {
    if (type == AppButtonType.outline) {
      return _buildOutlineButton();
    } else if (type == AppButtonType.text) {
      return _buildTextButton();
    } else {
      return _buildElevatedButton();
    }
  }

  Widget _buildElevatedButton() {
    return Container(
      decoration: BoxDecoration(
        gradient: _getGradient(),
        borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
        boxShadow: onPressed != null ? [
          BoxShadow(
            color: _getPrimaryColor().withValues(alpha: 0.3 ),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ] : null,
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
          ),
          padding: _getPadding(),
        ),
        child: _buildButtonContent(),
      ),
    );
  }

  Widget _buildOutlineButton() {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: _getPrimaryColor(),
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
        ),
        padding: _getPadding(),
      ),
      child: _buildButtonContent(isOutline: true),
    );
  }

  Widget _buildTextButton() {
    return TextButton(
      onPressed: isLoading ? null : onPressed,
      style: TextButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppThemes.radiusMedium),
        ),
        padding: _getPadding(),
      ),
      child: _buildButtonContent(isText: true),
    );
  }

  Widget _buildButtonContent({bool isOutline = false, bool isText = false}) {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            isOutline || isText ? _getPrimaryColor() : AppColors.textOnPrimary,
          ),
        ),
      );
    }

    final textColor = isOutline || isText 
        ? _getPrimaryColor() 
        : AppColors.textOnPrimary;

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon!,
          const SizedBox(width: AppThemes.spacing8),
          Text(
            text,
            style: _getTextStyle().copyWith(color: textColor),
          ),
        ],
      );
    }

    return Text(
      text,
      style: _getTextStyle().copyWith(color: textColor),
    );
  }

  double _getHeight() {
    switch (size) {
      case AppButtonSize.small:
        return 40;
      case AppButtonSize.medium:
        return 48;
      case AppButtonSize.large:
        return 56;
    }
  }

  EdgeInsets _getPadding() {
    switch (size) {
      case AppButtonSize.small:
        return const EdgeInsets.symmetric(horizontal: AppThemes.spacing12);
      case AppButtonSize.medium:
        return const EdgeInsets.symmetric(horizontal: AppThemes.spacing16);
      case AppButtonSize.large:
        return const EdgeInsets.symmetric(horizontal: AppThemes.spacing20);
    }
  }

  TextStyle _getTextStyle() {
    final baseStyle = AppThemes.button;
    
    switch (size) {
      case AppButtonSize.small:
        return baseStyle.copyWith(fontSize: 14);
      case AppButtonSize.medium:
        return baseStyle;
      case AppButtonSize.large:
        return baseStyle.copyWith(fontSize: 18);
    }
  }

  Color _getPrimaryColor() {
    switch (type) {
      case AppButtonType.primary:
        return AppColors.primary;
      case AppButtonType.secondary:
        return AppColors.secondary;
      case AppButtonType.accent:
        return AppColors.accent;
      case AppButtonType.outline:
      case AppButtonType.text:
        return AppColors.primary;
    }
  }

  LinearGradient _getGradient() {
    switch (type) {
      case AppButtonType.primary:
        return AppColors.primaryGradient;
      case AppButtonType.secondary:
        return AppColors.secondaryGradient;
      case AppButtonType.accent:
        return AppColors.accentGradient;
      case AppButtonType.outline:
      case AppButtonType.text:
        return AppColors.primaryGradient;
    }
  }
}
