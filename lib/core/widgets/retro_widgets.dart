import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/text_render.dart';

/// Cadre façon terminal rétro pour les blocs de code.
class TerminalFrame extends StatelessWidget {
  const TerminalFrame({
    super.key,
    required this.child,
    this.title = 'CODE',
    this.height,
    this.maxHeight,
    this.padding = const EdgeInsets.all(12),
    this.scrollable = true,
    this.expand = false,
  });

  final Widget child;
  final String title;
  final double? height;
  final double? maxHeight;
  final EdgeInsets padding;

  /// Désactive l'enveloppe défilante (utile quand le contenu possède déjà son
  /// propre système de défilement, comme un champ d'édition).
  final bool scrollable;

  /// Fait occuper tout l'espace disponible au contenu (hauteur bornée requise).
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final barColor = scheme.primary.withValues(alpha: 0.85);
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border.all(color: scheme.outline),
        borderRadius: BorderRadius.circular(10),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            color: barColor,
            child: Row(
              children: [
                for (final c in const [
                  Color(0xFFFF5F56),
                  Color(0xFFFFBD2E),
                  Color(0xFF27C93F),
                ]) ...[
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 5),
                ],
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 11,
                      letterSpacing: 1.2,
                      color: Theme.of(context).scaffoldBackgroundColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (expand)
            Expanded(
              child: Padding(
                padding: padding,
                child: SizedBox(
                  width: double.infinity,
                  height: height,
                  child: scrollable
                      ? SingleChildScrollView(child: child)
                      : child,
                ),
              ),
            )
          else
            Padding(
              padding: padding,
              child: SizedBox(
                width: double.infinity,
                height: height,
                child: scrollable ? SingleChildScrollView(child: child) : child,
              ),
            ),
        ],
      ),
    );
  }
}

/// Bloc de code COBOL avec numéros de lignes optionnels et copie.
class CodeBlock extends StatelessWidget {
  const CodeBlock({
    super.key,
    required this.code,
    this.showLineNumbers = true,
    this.title = 'CODE',
    this.height,
    this.maxHeight,
    this.highlightPatterns,
  });

  final String code;
  final bool showLineNumbers;
  final String title;
  final double? height;
  final double? maxHeight;
  final List<CodeHighlightPattern>? highlightPatterns;

  @override
  Widget build(BuildContext context) {
    final lines = code.split('\n');
    final scheme = Theme.of(context).colorScheme;
    final monoColor = scheme.primary;

    Widget body = Container(
      alignment: Alignment.centerLeft,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < lines.length; i++)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showLineNumbers)
                    Container(
                      width: 34,
                      padding: const EdgeInsets.only(right: 8),
                      alignment: Alignment.centerRight,
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12,
                          color: monoColor.withValues(alpha: 0.4),
                        ),
                      ),
                    ),
                  _HighlightedLine(
                    text: lines[i],
                    patterns: highlightPatterns,
                    color: monoColor,
                  ),
                ],
              ),
          ],
        ),
      ),
    );

    return TerminalFrame(
      title: title,
      height: height,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: body),
          Padding(
            padding: const EdgeInsets.only(top: 2, left: 4),
            child: IconButton(
              tooltip: 'Copier le code',
              iconSize: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Code copié dans le presse-papiers.'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.copy),
            ),
          ),
        ],
      ),
    );
  }
}

/// Motif de coloration syntaxique très simple pour les mots clés COBOL.
class CodeHighlightPattern {
  const CodeHighlightPattern(this.pattern, this.color, this.lightColor);

  final String pattern;

  /// Couleur sur fond sombre.
  final Color color;

  /// Couleur sur fond clair, assez foncée pour rester lisible.
  final Color lightColor;

  Color colorFor(Brightness brightness) =>
      brightness == Brightness.dark ? color : lightColor;
}

const List<CodeHighlightPattern> kCobolKeywords = [
  CodeHighlightPattern('IDENTIFICATION', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('PROGRAM-ID', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('ENVIRONMENT', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('DATA', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('PROCEDURE', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('DIVISION', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('SECTION', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('WORKING-STORAGE', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('FILE', Color(0xFFFFB454), Color(0xFF8A4B00)),
  CodeHighlightPattern('DISPLAY', Color(0xFF7BC5FF), Color(0xFF00579B)),
  CodeHighlightPattern('ACCEPT', Color(0xFF7BC5FF), Color(0xFF00579B)),
  CodeHighlightPattern('MOVE', Color(0xFF7BC5FF), Color(0xFF00579B)),
  CodeHighlightPattern('STOP', Color(0xFF7BC5FF), Color(0xFF00579B)),
  CodeHighlightPattern('RUN', Color(0xFF7BC5FF), Color(0xFF00579B)),
  CodeHighlightPattern('IF', Color(0xFFFF8FA3), Color(0xFFA8123E)),
  CodeHighlightPattern('ELSE', Color(0xFFFF8FA3), Color(0xFFA8123E)),
  CodeHighlightPattern('END-IF', Color(0xFFFF8FA3), Color(0xFFA8123E)),
  CodeHighlightPattern('PERFORM', Color(0xFFFF8FA3), Color(0xFFA8123E)),
  CodeHighlightPattern('UNTIL', Color(0xFFFF8FA3), Color(0xFFA8123E)),
  CodeHighlightPattern('VARYING', Color(0xFFFF8FA3), Color(0xFFA8123E)),
  CodeHighlightPattern('COMPUTE', Color(0xFF8BE8A0), Color(0xFF1B6B2E)),
  CodeHighlightPattern('ADD', Color(0xFF8BE8A0), Color(0xFF1B6B2E)),
  CodeHighlightPattern('SUBTRACT', Color(0xFF8BE8A0), Color(0xFF1B6B2E)),
  CodeHighlightPattern('MULTIPLY', Color(0xFF8BE8A0), Color(0xFF1B6B2E)),
  CodeHighlightPattern('DIVIDE', Color(0xFF8BE8A0), Color(0xFF1B6B2E)),
  CodeHighlightPattern('STRING', Color(0xFF8BE8A0), Color(0xFF1B6B2E)),
  CodeHighlightPattern('INSPECT', Color(0xFF8BE8A0), Color(0xFF1B6B2E)),
  CodeHighlightPattern('PIC', Color(0xFFFFD166), Color(0xFF705500)),
  CodeHighlightPattern('VALUE', Color(0xFFFFD166), Color(0xFF705500)),
  CodeHighlightPattern('OCCURS', Color(0xFFFFD166), Color(0xFF705500)),
  CodeHighlightPattern('REDEFINES', Color(0xFFFFD166), Color(0xFF705500)),
  CodeHighlightPattern('COPY', Color(0xFFC792EA), Color(0xFF6A2C91)),
  CodeHighlightPattern('CALL', Color(0xFFC792EA), Color(0xFF6A2C91)),
  CodeHighlightPattern('USING', Color(0xFFC792EA), Color(0xFF6A2C91)),
];

class _HighlightedLine extends StatelessWidget {
  const _HighlightedLine({
    required this.text,
    required this.patterns,
    required this.color,
  });

  final String text;
  final List<CodeHighlightPattern>? patterns;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (patterns == null || patterns!.isEmpty) {
      return _mono(text);
    }
    final regex = RegExp(
      patterns!
          .map(
            (p) =>
                RegExp.escape(p.pattern.split(' ').map(RegExp.escape).join(' '))
                    .replaceAll(RegExp.escape(' '), '\\s+'),
          )
          .join('|'),
      caseSensitive: true,
    );
    final matches = regex.allMatches(text).toList();
    if (matches.isEmpty) {
      return _mono(text);
    }
    final spans = <TextSpan>[];
    var pos = 0;
    for (final m in matches) {
      if (m.start > pos) {
        spans.add(TextSpan(text: text.substring(pos, m.start)));
      }
      final match = m.group(0)!;
      final pattern = patterns!.firstWhere(
        (p) => RegExp(p.pattern.replaceAll(' ', r'\s+')).hasMatch(match),
      );
      spans.add(
        TextSpan(
          text: match,
          style: TextStyle(
            color: pattern.colorFor(Theme.of(context).brightness),
          ),
        ),
      );
      pos = m.end;
    }
    if (pos < text.length) {
      spans.add(TextSpan(text: text.substring(pos)));
    }
    return Text.rich(
      TextSpan(children: spans),
      style: TextStyle(fontFamily: 'monospace', color: color),
    );
  }

  Widget _mono(String t) => Text(
    t.isEmpty ? ' ' : t,
    style: TextStyle(fontFamily: 'monospace', color: color),
  );
}

/// En-tête de section au style terminal : `> TITRE`.
class SectionHeader extends StatelessWidget {
  const SectionHeader(
    this.title, {
    super.key,
    this.subtitle,
    this.icon,
    this.padding = const EdgeInsets.only(bottom: 8),
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: scheme.primary),
                const SizedBox(width: 6),
              ],
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: scheme.tertiary),
            ),
          ],
        ],
      ),
    );
  }
}

/// Texte enrichi simple (supporte `code`, **gras**, *italique*).
class RetroText extends StatelessWidget {
  const RetroText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final base = style ?? Theme.of(context).textTheme.bodyMedium;
    return Text.rich(
      TextSpan(style: base, children: TextRender.parse(text)),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
    );
  }
}

/// Rangée d'étoiles pour la difficulté.
class DifficultyStars extends StatelessWidget {
  const DifficultyStars(this.level, {super.key, this.size = 14});

  final int level;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++)
          Icon(
            i < level ? Icons.star_rounded : Icons.star_border_rounded,
            size: size,
            color: i < level ? color : color.withValues(alpha: 0.3),
          ),
      ],
    );
  }
}

/// État vide stylisé.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: scheme.primary.withValues(alpha: 0.7)),
            const SizedBox(height: 12),
            RetroText(
              message,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: scheme.tertiary),
              textAlign: TextAlign.center,
            ),
            if (action != null) ...[const SizedBox(height: 16), action!],
          ],
        ),
      ),
    );
  }
}

/// Barre de progression style terminal.
class TerminalProgressBar extends StatelessWidget {
  const TerminalProgressBar({super.key, required this.value, this.height = 12});

  /// Progression entre 0 et 1.
  final double value;

  /// Hauteur en pixels.
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final clamped = value.clamp(0.0, 1.0);
    final blocks = 24;
    final filled = (clamped * blocks).round();
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(height / 2),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.35)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          for (var i = 0; i < blocks; i++)
            Expanded(
              child: Container(
                margin: EdgeInsets.all(height * 0.1),
                decoration: BoxDecoration(
                  color: i < filled
                      ? scheme.primary
                      : scheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Étiquette de type monospace avec préfixe.
class TerminalLabel extends StatelessWidget {
  const TerminalLabel(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'monospace',
        fontSize: 11,
        letterSpacing: 1.1,
        color: color ?? Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

/// Boîte de commande : commande + bouton copier.
class CommandBox extends StatelessWidget {
  const CommandBox({super.key, required this.command, this.comment});

  final String command;
  final String? comment;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (comment != null) ...[
          RetroText(comment!),
          const SizedBox(height: 4),
        ],
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: scheme.outline),
          ),
          child: Row(
            children: [
              TerminalLabel('\$', color: scheme.secondary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  command,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13.5,
                    color: scheme.primary,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Copier la commande',
                iconSize: 16,
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: command));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Commande copiée.'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: const Icon(Icons.copy),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Carte cliquable rétro avec icône, titre et sous-titre.
class RetroTileCard extends StatelessWidget {
  const RetroTileCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: scheme.primary, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: scheme.tertiary),
                      ),
                    ],
                  ],
                ),
              ),
              trailing ??
                  Icon(Icons.chevron_right_rounded, color: scheme.tertiary),
            ],
          ),
        ),
      ),
    );
  }
}

/// Statut d'apprentissage (badge).
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, this.color});

  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final c = color ?? scheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: c.withValues(alpha: 0.6)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 10,
          letterSpacing: 0.6,
          color: c,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Bandeau supérieur de type "status line".
class StatusBar extends StatelessWidget {
  const StatusBar({super.key, required this.left, this.right});

  final String left;
  final String? right;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(
          top: BorderSide(color: scheme.primary.withValues(alpha: 0.25)),
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.radio_button_checked, size: 10, color: scheme.primary),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              left,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                letterSpacing: 1,
                color: scheme.tertiary,
              ),
            ),
          ),
          if (right != null)
            Text(
              right!,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                letterSpacing: 1,
                color: scheme.tertiary,
              ),
            ),
        ],
      ),
    );
  }
}

/// Panneau à bordure rétro pour regrouper du contenu.
class RetroPanel extends StatelessWidget {
  const RetroPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.title,
  });

  final Widget child;
  final EdgeInsets padding;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null) ...[
            SectionHeader(title!),
            const SizedBox(height: 4),
          ],
          child,
        ],
      ),
    );
  }
}
