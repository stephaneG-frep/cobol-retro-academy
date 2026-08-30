/// Modèles de données de COBOL Retro Academy.
///
/// Les contenus pédagogiques sont écrits en français dans l'application ;
/// les identifiants techniques restent en anglais pour éviter toute
/// ambiguïté dans le code.
library;

import 'package:flutter/material.dart' show IconData;

/// Niveau de formation. Contient les leçons associées.
class Level {
  const Level({
    required this.id,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.lessons,
  });

  final String id;
  final int number;
  final String title;
  final String subtitle;
  final String description;
  final List<Lesson> lessons;
}

/// Une leçon complète, au format pédagogique demandé (14 parties).
class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.objectives,
    required this.explanation,
    required this.analogy,
    this.syntax,
    this.example,
    this.lineByLine,
    this.expectedOutput,
    this.commonErrors = const [],
    this.exercisePrompt,
    this.hint,
    this.solution,
    required this.summary,
  });

  final String id;
  final String title;

  /// Objectifs d'apprentissage de la leçon.
  final List<String> objectives;

  /// Explication simple.
  final String explanation;

  /// Analogie pédagogique.
  final String analogy;

  /// Bloc de syntaxe générique.
  final String? syntax;

  /// Exemple complet (code COBOL).
  final String? example;

  /// Explication ligne par ligne de l'exemple.
  final String? lineByLine;

  /// Résultat attendu de l'exemple.
  final String? expectedOutput;

  /// Erreurs fréquentes.
  final List<String> commonErrors;

  /// Consigne de l'exercice de la leçon.
  final String? exercisePrompt;

  /// Indice pour l'exercice.
  final String? hint;

  /// Solution de l'exercice.
  final String? solution;

  /// Résumé de la leçon.
  final String summary;

  /// Ligne de progression utilisée par l'écran d'accueil.
  String get shortLabel => title;
}

/// Un exercice, rattaché à un niveau.
class Exercise {
  const Exercise({
    required this.id,
    required this.level,
    required this.title,
    required this.difficulty,
    required this.category,
    required this.objective,
    required this.instructions,
    this.starterCode,
    this.hints = const [],
    this.solution,
    this.explanation,
  });

  final String id;
  final int level;
  final String title;

  /// Difficulté de 1 (facile) à 5 (expert).
  final int difficulty;
  final String category;
  final String objective;
  final String instructions;
  final String? starterCode;
  final List<String> hints;
  final String? solution;
  final String? explanation;
}

/// Un mini-projet.
class Project {
  const Project({
    required this.id,
    required this.title,
    required this.difficulty,
    required this.description,
    required this.skills,
    required this.steps,
    this.starterCode,
    this.solution,
    this.explanation,
  });

  final String id;
  final String title;
  final int difficulty;
  final String description;
  final List<String> skills;

  /// Étapes de réalisation, une par ligne.
  final List<String> steps;
  final String? starterCode;
  final String? solution;
  final String? explanation;
}

/// Fiche d'erreur pour le COBOL Doctor.
class ErrorGuide {
  const ErrorGuide({
    required this.id,
    required this.message,
    required this.translation,
    required this.cause,
    required this.badCode,
    required this.fixedCode,
    required this.explanation,
    this.keywords = const [],
  });

  final String id;

  /// Message d'erreur du compilateur (par exemple "syntax error, unexpected ...").
  final String message;

  /// Traduction simple en français.
  final String translation;
  final String cause;
  final String badCode;
  final String fixedCode;
  final String explanation;
  final List<String> keywords;
}

/// Entrée du glossaire.
class GlossaryEntry {
  const GlossaryEntry({
    required this.term,
    required this.definition,
    required this.category,
    this.related,
  });

  final String term;
  final String definition;
  final String category;
  final String? related;
}

/// Une entrée de l'aide-mémoire (cheat sheet).
class CheatItem {
  const CheatItem({
    required this.category,
    required this.title,
    required this.syntax,
    required this.example,
    this.description,
  });

  final String category;
  final String title;
  final String syntax;
  final String example;
  final String? description;
}

/// Événement de la frise historique interactive.
class HistoryEvent {
  const HistoryEvent({
    required this.year,
    required this.title,
    required this.description,
    this.category,
  });

  final String year;
  final String title;
  final String description;
  final String? category;
}

/// Une étape d'un guide d'installation.
class InstallStep {
  const InstallStep({
    required this.title,
    required this.body,
    this.commands = const [],
    this.code,
  });

  final String title;
  final String body;

  /// Commandes à copier, exécutées l'une après l'autre.
  final List<String> commands;

  /// Bloc de code (exemple de programme).
  final String? code;
}

/// Un guide d'installation complet pour un système d'exploitation.
class InstallGuide {
  const InstallGuide({
    required this.id,
    required this.title,
    required this.icon,
    required this.intro,
    required this.steps,
    this.notes = const [],
  });

  final String id;
  final String title;
  final IconData icon;
  final String intro;
  final List<InstallStep> steps;

  /// Notes complémentaires (WSL, architectures, etc.).
  final List<InstallStep> notes;
}

/// Fiche de dépannage : symptôme, cause, solution.
class TroubleTicket {
  const TroubleTicket({
    required this.title,
    required this.symptoms,
    required this.cause,
    required this.solutions,
    this.commands = const [],
  });

  final String title;
  final List<String> symptoms;
  final String cause;
  final List<String> solutions;
  final List<String> commands;
}

/// Un code sauvegardé dans le laboratoire.
class SavedCode {
  const SavedCode({
    required this.id,
    required this.name,
    required this.code,
    required this.updatedAt,
  });

  final String id;
  final String name;
  final String code;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'code': code,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory SavedCode.fromJson(Map<String, dynamic> json) => SavedCode(
    id: json['id'] as String,
    name: json['name'] as String,
    code: json['code'] as String,
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );
}

/// Élément indexé pour la recherche globale.
class SearchableItem {
  const SearchableItem({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
  });

  final String id;
  final String type;
  final String title;
  final String body;
}

/// Résultat de l'analyse pédagogique du COBOL Lab.
class ValidationFinding {
  const ValidationFinding({
    required this.severity,
    required this.message,
    this.line,
  });

  final String severity; // "info", "warning", "error"
  final String message;
  final int? line;
}

/// Résultat complet de l'analyse.
class ValidationResult {
  const ValidationResult({
    required this.isValid,
    required this.findings,
    this.suggestion,
  });

  final bool isValid;
  final List<ValidationFinding> findings;

  /// Commande à exécuter sur ordinateur pour compiler réellement.
  final String? suggestion;
}
