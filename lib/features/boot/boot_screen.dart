import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../shell/main_shell.dart';

/// Écran de démarrage : animation de boot façon terminal mainframe.
class BootScreen extends StatefulWidget {
  const BootScreen({super.key});

  @override
  State<BootScreen> createState() => _BootScreenState();
}

class _BootScreenState extends State<BootScreen> {
  final List<String> _lines = [
    AppConstants.bootLine1,
    AppConstants.bootLine2,
    AppConstants.bootLine3,
    AppConstants.bootLine4,
    '',
    AppConstants.bootLine5,
  ];
  final List<bool> _visible = List<bool>.filled(6, false);
  int _shown = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 420), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_shown < _lines.length) {
          _visible[_shown] = true;
          _shown++;
        } else {
          timer.cancel();
          _finish();
        }
      });
    });
  }

  void _finish() {
    // Petit délai avant d'entrer dans l'application.
    Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder<void>(
            transitionDuration: const Duration(milliseconds: 500),
            pageBuilder: (_, _, _) => const MainShell(),
            transitionsBuilder: (_, animation, _, child) =>
                FadeTransition(opacity: animation, child: child),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Icon(
                      Icons.terminal,
                      size: 72,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TerminalBox(
                    lines: _lines,
                    visible: _visible,
                    totalShown: _shown,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TerminalBox extends StatelessWidget {
  const TerminalBox({
    super.key,
    required this.lines,
    required this.visible,
    required this.totalShown,
  });

  final List<String> lines;
  final List<bool> visible;
  final int totalShown;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.45)),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.08),
            blurRadius: 24,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < lines.length; i++)
            AnimatedOpacity(
              opacity: visible[i] ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  lines[i],
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 15,
                    height: 1.4,
                    letterSpacing: 0.6,
                    color: i == lines.length - 1
                        ? scheme.secondary
                        : scheme.primary,
                    fontWeight: i == lines.length - 1
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          if (totalShown >= lines.length) const _BlinkingCursor(),
        ],
      ),
    );
  }
}

class _BlinkingCursor extends StatefulWidget {
  const _BlinkingCursor();

  @override
  State<_BlinkingCursor> createState() => _BlinkingCursorState();
}

class _BlinkingCursorState extends State<_BlinkingCursor> {
  bool _on = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 450), (_) {
      if (mounted) setState(() => _on = !_on);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      _on ? '▮' : ' ',
      style: TextStyle(
        fontFamily: 'monospace',
        fontSize: 15,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
