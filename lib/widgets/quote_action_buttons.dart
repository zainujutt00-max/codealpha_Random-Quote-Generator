// lib/widgets/quote_action_buttons.dart
// Row of action buttons (Copy, Share, Refresh) for a quote.

import 'package:flutter/material.dart';
import '../core/utils/helpers.dart';
import '../models/quote_model.dart';
import 'custom_snackbar.dart';

class QuoteActionButtons extends StatelessWidget {
  final QuoteModel quote;
  final VoidCallback? onRefresh;

  const QuoteActionButtons({super.key, required this.quote, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _ActionBtn(
          icon: Icons.copy_rounded,
          label: 'Copy',
          onTap: () async {
            await AppHelpers.copyToClipboard('"${quote.quote}"\n— ${quote.author}');
            if (context.mounted) {
              AppSnackBar.show(context, '📋 Copied to clipboard!');
            }
          },
        ),
        _ActionBtn(
          icon: Icons.share_rounded,
          label: 'Share',
          onTap: () => AppHelpers.shareQuote(quote.quote, quote.author),
        ),
        if (onRefresh != null)
          _ActionBtn(
            icon: Icons.refresh_rounded,
            label: 'New',
            onTap: onRefresh!,
          ),
      ],
    );
  }
}

class _ActionBtn extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionBtn({required this.icon, required this.label, required this.onTap});

  @override
  State<_ActionBtn> createState() => _ActionBtnState();
}

class _ActionBtnState extends State<_ActionBtn> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.85).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    await _controller.forward();
    await _controller.reverse();
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 16, color: Colors.white),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
