// lib/widgets/animated_fab.dart
// Pulse-animated Floating Action Button for generating a new quote.

import 'package:flutter/material.dart';

class AnimatedFab extends StatefulWidget {
  final VoidCallback onPressed;
  final String tooltip;

  const AnimatedFab({super.key, required this.onPressed, this.tooltip = 'New Quote'});

  @override
  State<AnimatedFab> createState() => _AnimatedFabState();
}

class _AnimatedFabState extends State<AnimatedFab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Tooltip(
      message: widget.tooltip,
      child: ScaleTransition(
        scale: _pulseAnim,
        child: FloatingActionButton.extended(
          onPressed: widget.onPressed,
          backgroundColor: cs.primary,
          foregroundColor: cs.onPrimary,
          elevation: 6,
          icon: const Icon(Icons.auto_awesome_rounded),
          label: const Text(
            'New Quote',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}
