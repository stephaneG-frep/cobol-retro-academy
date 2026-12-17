import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';

/// Comptabilise le temps d'apprentissage tant que [child] est à l'écran.
///
/// Rien n'est compté si une autre page recouvre celle-ci ou si l'application
/// est en arrière-plan.
class StudyTimer extends StatefulWidget {
  const StudyTimer({super.key, required this.child});

  static const interval = Duration(seconds: 15);

  final Widget child;

  @override
  State<StudyTimer> createState() => _StudyTimerState();
}

class _StudyTimerState extends State<StudyTimer> {
  late final Timer _timer;
  ModalRoute<dynamic>? _route;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(StudyTimer.interval, (_) => _tick());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
  }

  void _tick() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    final active = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    if (!active || !(_route?.isCurrent ?? true)) return;
    context.read<AppState>().addLearningSeconds(StudyTimer.interval.inSeconds);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
