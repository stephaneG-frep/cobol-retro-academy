import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Colonne des numéros de ligne de l'éditeur.
///
/// Une ligne de code trop longue occupe plusieurs lignes à l'écran : chaque
/// numéro prend la hauteur réelle de sa ligne pour rester en face d'elle.
class LineGutter extends StatelessWidget {
  const LineGutter({
    super.key,
    required this.text,
    required this.codeStyle,
    required this.codeWidth,
    required this.width,
    required this.controller,
    required this.padding,
  });

  static const double _rightMargin = 8;

  final String text;

  /// Style et largeur du code dans l'éditeur.
  final TextStyle codeStyle;
  final double codeWidth;

  final double width;
  final ScrollController controller;
  final EdgeInsets padding;

  static TextStyle _numberStyle(BuildContext context) => TextStyle(
    fontFamily: 'monospace',
    fontSize: 12,
    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.45),
  );

  /// Largeur nécessaire pour afficher le plus grand numéro de [text].
  static double widthFor(BuildContext context, String text) {
    final painter = TextPainter(
      text: TextSpan(
        text: '${'\n'.allMatches(text).length + 1}',
        style: DefaultTextStyle.of(context).style.merge(_numberStyle(context)),
      ),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final needed = painter.width.ceilToDouble() + _rightMargin + 4;
    painter.dispose();
    return math.max(40, needed);
  }

  List<double> _lineHeights(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: codeStyle),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      strutStyle: StrutStyle.fromTextStyle(codeStyle, forceStrutHeight: true),
      locale: Localizations.maybeLocaleOf(context),
    )..layout(maxWidth: math.max(0, codeWidth));
    final tops = <double>[0];
    for (var i = text.indexOf('\n'); i != -1; i = text.indexOf('\n', i + 1)) {
      tops.add(
        painter.getOffsetForCaret(TextPosition(offset: i + 1), Rect.zero).dy,
      );
    }
    tops.add(math.max(painter.height, tops.last + painter.preferredLineHeight));
    painter.dispose();
    return [for (var i = 1; i < tops.length; i++) tops[i] - tops[i - 1]];
  }

  @override
  Widget build(BuildContext context) {
    final style = _numberStyle(context);
    return SizedBox(
      width: width,
      child: SingleChildScrollView(
        controller: controller,
        // La colonne ne défile qu'avec l'éditeur.
        physics: const NeverScrollableScrollPhysics(),
        padding: padding,
        child: Column(
          children: [
            for (final (i, height) in _lineHeights(context).indexed)
              Container(
                height: height,
                alignment: Alignment.topRight,
                padding: const EdgeInsets.only(right: _rightMargin),
                child: Text(
                  '${i + 1}',
                  maxLines: 1,
                  softWrap: false,
                  style: style,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
