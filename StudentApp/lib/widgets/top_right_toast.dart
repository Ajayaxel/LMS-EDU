// ignore_for_file: avoid_print
import 'dart:async';
import 'package:flutter/material.dart';
import '../const/app_themes.dart';

enum ToastType { success, info, warning, error }

class ToastItem {
  final String id;
  final String title;
  final String message;
  final ToastType type;
  final Duration duration;

  ToastItem({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    this.duration = const Duration(seconds: 4),
  });
}

class TopRightToast {
  static OverlayEntry? _overlayEntry;
  static final List<ToastItem> _activeToasts = [];
  static final _toastStackKey = GlobalKey<_ToastStackState>();

  /// Public API to trigger a toast
  static void show(
    BuildContext context, {
    required String title,
    required String message,
    required ToastType type,
    Duration duration = const Duration(seconds: 4),
  }) {
    print('TopRightToast.show called: title="$title", message="$message", type=$type');
    final newItem = ToastItem(
      id: DateTime.now().millisecondsSinceEpoch.toString() + title.hashCode.toString(),
      title: title,
      message: message,
      type: type,
      duration: duration,
    );

    _activeToasts.add(newItem);

    if (_overlayEntry == null) {
      print('TopRightToast: Creating new OverlayEntry');
      _overlayEntry = OverlayEntry(
        builder: (context) => _ToastStack(
          key: _toastStackKey,
          onEmpty: _cleanup,
        ),
      );
      try {
        Overlay.of(context).insert(_overlayEntry!);
        print('TopRightToast: OverlayEntry successfully inserted');
      } catch (e) {
        print('TopRightToast Error: Failed to insert OverlayEntry into Overlay: $e');
      }
    } else {
      print('TopRightToast: OverlayEntry already exists, adding to stack. currentState is ${_toastStackKey.currentState}');
      _toastStackKey.currentState?.addToast(newItem);
    }
  }

  static void _cleanup() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    _activeToasts.clear();
  }
}

class _ToastStack extends StatefulWidget {
  final VoidCallback onEmpty;

  const _ToastStack({super.key, required this.onEmpty});

  @override
  State<_ToastStack> createState() => _ToastStackState();
}

class _ToastStackState extends State<_ToastStack> {
  final List<ToastItem> _items = [];

  @override
  void initState() {
    super.initState();
    _items.addAll(TopRightToast._activeToasts);
    print('_ToastStackState initialized with ${_items.length} items');
  }

  void addToast(ToastItem item) {
    print('_ToastStackState addToast called for title="${item.title}"');
    setState(() {
      _items.add(item);
    });
  }

  void removeToast(String id) {
    setState(() {
      _items.removeWhere((item) => item.id == id);
    });
    if (_items.isEmpty) {
      widget.onEmpty();
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isMobile = mediaQuery.size.width < 600;

    // Toast width and constraints
    final double toastWidth = isMobile ? mediaQuery.size.width - 32 : 360;

    return Positioned(
      top: mediaQuery.padding.top + 16,
      right: isMobile ? 16 : 16,
      left: isMobile ? 16 : null, // Center/Stretch on mobile
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: toastWidth,
          constraints: BoxConstraints(
            maxHeight: mediaQuery.size.height - mediaQuery.padding.top - 32,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: _items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ToastCard(
                  key: ValueKey(item.id),
                  item: item,
                  onDismiss: () => removeToast(item.id),
                  isMobile: isMobile,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class _ToastCard extends StatefulWidget {
  final ToastItem item;
  final VoidCallback onDismiss;
  final bool isMobile;

  const _ToastCard({
    super.key,
    required this.item,
    required this.onDismiss,
    required this.isMobile,
  });

  @override
  State<_ToastCard> createState() => _ToastCardState();
}

class _ToastCardState extends State<_ToastCard> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  Timer? _dismissTimer;
  Timer? _countdownTimer;
  int _millisecondsRemaining = 0;
  bool _isPaused = false;
  DateTime? _pauseStartTime;

  @override
  void initState() {
    super.initState();
    _millisecondsRemaining = widget.item.duration.inMilliseconds;

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    // Slide in from right (or from top on mobile), fade in
    _slideAnimation = Tween<Offset>(
      begin: Offset(widget.isMobile ? 0.0 : 1.2, widget.isMobile ? -0.5 : 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutBack,
    ));

    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeIn,
    );

    _animController.forward();
    _startTimers();
  }

  void _startTimers() {
    _dismissTimer = Timer(Duration(milliseconds: _millisecondsRemaining), _dismissWithAnimation);
    
    // Smooth progress bar update (roughly 60 FPS)
    const tickDuration = Duration(milliseconds: 16);
    _countdownTimer = Timer.periodic(tickDuration, (timer) {
      if (!_isPaused) {
        setState(() {
          _millisecondsRemaining -= tickDuration.inMilliseconds;
          if (_millisecondsRemaining <= 0) {
            _millisecondsRemaining = 0;
            _countdownTimer?.cancel();
          }
        });
      }
    });
  }

  void _pauseTimers() {
    setState(() {
      _isPaused = true;
      _dismissTimer?.cancel();
      _countdownTimer?.cancel();
      _pauseStartTime = DateTime.now();
    });
  }

  void _resumeTimers() {
    if (_pauseStartTime != null) {
      setState(() {
        _isPaused = false;
        _startTimers();
      });
    }
  }

  void _dismissWithAnimation() async {
    _dismissTimer?.cancel();
    _countdownTimer?.cancel();
    if (mounted) {
      await _animController.reverse();
      widget.onDismiss();
    }
  }

  @override
  void dispose() {
    _dismissTimer?.cancel();
    _countdownTimer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  // Get color styles based on ToastType
  Color get _backgroundColor {
    switch (widget.item.type) {
      case ToastType.success:
        return AppColors.successBg;
      case ToastType.info:
        return AppColors.infoBg;
      case ToastType.warning:
        return AppColors.warningBg;
      case ToastType.error:
        return AppColors.errorBg;
    }
  }

  Color get _borderColor {
    switch (widget.item.type) {
      case ToastType.success:
        return AppColors.successBorder;
      case ToastType.info:
        return AppColors.infoBorder;
      case ToastType.warning:
        return AppColors.warningBorder;
      case ToastType.error:
        return AppColors.errorBorder;
    }
  }

  Color get _textColor {
    switch (widget.item.type) {
      case ToastType.success:
        return AppColors.successText;
      case ToastType.info:
        return AppColors.infoText;
      case ToastType.warning:
        return AppColors.warningText;
      case ToastType.error:
        return AppColors.errorText;
    }
  }

  IconData get _iconData {
    switch (widget.item.type) {
      case ToastType.success:
        return Icons.check_circle_rounded;
      case ToastType.info:
        return Icons.info_rounded;
      case ToastType.warning:
        return Icons.warning_rounded;
      case ToastType.error:
        return Icons.error_rounded;
    }
  }

  Color get _iconColor {
    switch (widget.item.type) {
      case ToastType.success:
        return AppColors.successIcon;
      case ToastType.info:
        return AppColors.infoIcon;
      case ToastType.warning:
        return AppColors.warningIcon;
      case ToastType.error:
        return AppColors.errorIcon;
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = _millisecondsRemaining / widget.item.duration.inMilliseconds;

    return MouseRegion(
      onEnter: (_) => _pauseTimers(),
      onExit: (_) => _resumeTimers(),
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Container(
            decoration: BoxDecoration(
              color: _backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _borderColor, width: 1.5),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          _iconData,
                          color: _iconColor,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.item.title,
                              style: TextStyle(
                                color: widget.item.type == ToastType.error ||
                                        widget.item.type == ToastType.success ||
                                        widget.item.type == ToastType.info ||
                                        widget.item.type == ToastType.warning
                                    ? _textColor
                                    : AppColors.textPrimary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.item.message,
                              style: TextStyle(
                                color: AppColors.textSecondary.withAlpha(230),
                                fontSize: 13,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _dismissWithAnimation,
                        child: Icon(
                          Icons.close,
                          color: _textColor.withAlpha(153),
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                // Premium progress bar at the bottom showing countdown
                SizedBox(
                  height: 3,
                  width: double.infinity,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: progress,
                      child: Container(
                        color: _iconColor.withAlpha(178),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
