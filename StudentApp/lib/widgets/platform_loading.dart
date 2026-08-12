import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../const/app_themes.dart';

class PlatformLoadingWidget extends StatelessWidget {
  static bool _isShowing = false;
  static BuildContext? _dialogContext;

  final double size;
  final Color? color;
  final String? message;
  final bool isCentered;
  final double strokeWidth;

  const PlatformLoadingWidget({
    super.key,
    this.size = 28.0,
    this.color,
    this.message,
    this.isCentered = true,
    this.strokeWidth = 3.0,
  });

  /// Full-screen loading overlay helper that can be pushed/popped safely
  static Future<void> showOverlay(
    BuildContext context, {
    String? message,
    Color barrierColor = const Color(0x33113255),
  }) {
    if (_isShowing) return Future.value();
    _isShowing = true;

    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: barrierColor,
      builder: (BuildContext dialogContext) {
        _dialogContext = dialogContext;
        return PopScope(
          canPop: false, // Prevent dismissing via back button
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: PlatformLoadingWidget(
                size: 32.0,
                message: message ?? "Loading...",
                isCentered: false,
              ),
            ),
          ),
        );
      },
    ).then((_) {
      _isShowing = false;
      _dialogContext = null;
    });
  }

  static void hideOverlay(BuildContext context) {
    if (!_isShowing) return;
    _isShowing = false;

    if (_dialogContext != null) {
      Navigator.of(_dialogContext!).pop();
      _dialogContext = null;
    } else {
      // If the dialog builder context is not set yet (dialog is still transitions-mounting),
      // schedule the pop call for the end of this layout frame to prevent navigation lock.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_dialogContext != null) {
          Navigator.of(_dialogContext!).pop();
          _dialogContext = null;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? AppColors.primary;

    // Build the platform-specific progress indicator
    Widget indicator;
    final isIOS = defaultTargetPlatform == TargetPlatform.iOS || 
                  defaultTargetPlatform == TargetPlatform.macOS;

    if (isIOS) {
      indicator = CupertinoActivityIndicator(
        radius: size / 2,
        color: activeColor,
      );
    } else {
      indicator = SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: strokeWidth,
          valueColor: AlwaysStoppedAnimation<Color>(activeColor),
        ),
      );
    }

    // Build overall loading widget (with optional message and centered constraints)
    Widget loadingContent = message == null
        ? indicator
        : Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              indicator,
              const SizedBox(height: 16),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.none, // Reset in overlay dialogs
                ),
              ),
            ],
          );

    // Apply fade-in animation using TweenAnimationBuilder for premium micro-interaction
    loadingContent = TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(
            scale: 0.9 + (value * 0.1),
            child: child,
          ),
        );
      },
      child: loadingContent,
    );

    if (isCentered) {
      return Center(child: loadingContent);
    }

    return loadingContent;
  }
}
