import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/constants/app_constants.dart';
import '../core/models/models.dart';
import '../data/local/storage_service.dart';
import 'theme/app_theme.dart';

/// État global de l'application.
///
/// Contient les préférences (thème, taille de texte…), la progression,
/// les favoris et les codes sauvegardés. Persisté localement.
class AppState extends ChangeNotifier {
  AppState(this._storage);

  final StorageService _storage;

  RetroTheme _theme = RetroTheme.crtGreen;
  double _textScale = 1.0;
  bool _highContrast = false;
  String? _userName;

  final Set<String> _completedLessons = {};
  final Set<String> _completedExercises = {};
  final Set<String> _completedProjects = {};
  final Set<String> _favorites = {};
  final List<String> _recentLessons = [];
  int _learningSeconds = 0;
  List<SavedCode> _savedCodes = [];
  String _labEditorText = AppConstants.defaultCode;

  /// Dernier code chargé automatiquement (exemple, exercice…) : tant qu'il
  /// n'est pas modifié, le remplacer ne fait rien perdre.
  String _labLoadedCode = AppConstants.defaultCode;
  static const Duration _labWriteDelay = Duration(milliseconds: 600);
  Timer? _labWriteTimer;
  bool _initialized = false;

  bool get initialized => _initialized;
  RetroTheme get theme => _theme;
  double get textScale => _textScale;
  bool get highContrast => _highContrast;
  String? get userName => _userName;

  Set<String> get completedLessons => Set.unmodifiable(_completedLessons);
  Set<String> get completedExercises => Set.unmodifiable(_completedExercises);
  Set<String> get completedProjects => Set.unmodifiable(_completedProjects);
  Set<String> get favorites => Set.unmodifiable(_favorites);
  List<String> get recentLessons => List.unmodifiable(_recentLessons);
  int get learningSeconds => _learningSeconds;
  List<SavedCode> get savedCodes => List.unmodifiable(_savedCodes);
  String get labEditorText => _labEditorText;

  /// Chargement initial depuis le stockage local.
  Future<void> init() async {
    final savedTheme = await _storage.readString(AppConstants.prefsKeyTheme);
    if (savedTheme != null) {
      _theme = RetroTheme.values.firstWhere(
        (t) => t.id == savedTheme,
        orElse: () => RetroTheme.crtGreen,
      );
    }
    _textScale = await _storage.readDouble(
      AppConstants.prefsKeyTextScale,
      fallback: 1.0,
    );
    _highContrast = await _storage.readBool(AppConstants.prefsKeyHighContrast);
    _userName = await _storage.readString(AppConstants.prefsKeyUserName);
    _completedLessons.addAll(
      await _storage.readStringList(AppConstants.prefsKeyCompletedLessons),
    );
    _completedExercises.addAll(
      await _storage.readStringList(AppConstants.prefsKeyCompletedExercises),
    );
    _completedProjects.addAll(
      await _storage.readStringList(AppConstants.prefsKeyCompletedProjects),
    );
    // Les anciennes versions préfixaient les leçons favorites par « lesson: ».
    _favorites.addAll(
      (await _storage.readStringList(AppConstants.prefsKeyFavorites))
          .map((id) => id.replaceFirst('lesson:', '')),
    );
    _recentLessons.addAll(
      await _storage.readStringList(AppConstants.prefsKeyRecentLessons),
    );
    _learningSeconds = await _storage.readInt(
      AppConstants.prefsKeyLearningSeconds,
    );
    _savedCodes = await _storage.readSavedCodes(AppConstants.prefsKeySavedCode);
    final editor = await _storage.readString(
      AppConstants.prefsKeyLabEditorText,
    );
    if (editor != null && editor.isNotEmpty) {
      _labEditorText = editor;
    }
    _initialized = true;
    notifyListeners();
  }

  // --- Thème & préférences ---

  Future<void> setTheme(RetroTheme theme) async {
    if (_theme == theme) return;
    _theme = theme;
    notifyListeners();
    await _storage.writeString(AppConstants.prefsKeyTheme, theme.id);
  }

  Future<void> setTextScale(double scale) async {
    _textScale = scale.clamp(0.8, 1.6);
    notifyListeners();
    await _storage.writeDouble(AppConstants.prefsKeyTextScale, _textScale);
  }

  Future<void> setHighContrast(bool value) async {
    _highContrast = value;
    notifyListeners();
    await _storage.writeBool(AppConstants.prefsKeyHighContrast, value);
  }

  Future<void> setUserName(String name) async {
    _userName = name.trim().isEmpty ? null : name.trim();
    notifyListeners();
    if (_userName == null) {
      await _storage.remove(AppConstants.prefsKeyUserName);
    } else {
      await _storage.writeString(AppConstants.prefsKeyUserName, _userName!);
    }
  }

  // --- Progression ---

  Future<void> completeLesson(String id) async {
    if (_completedLessons.add(id)) {
      notifyListeners();
      await _storage.writeStringList(
        AppConstants.prefsKeyCompletedLessons,
        _completedLessons.toList(),
      );
    }
  }

  Future<void> completeExercise(String id) async {
    if (_completedExercises.add(id)) {
      notifyListeners();
      await _storage.writeStringList(
        AppConstants.prefsKeyCompletedExercises,
        _completedExercises.toList(),
      );
    }
  }

  Future<void> completeProject(String id) async {
    if (_completedProjects.add(id)) {
      notifyListeners();
      await _storage.writeStringList(
        AppConstants.prefsKeyCompletedProjects,
        _completedProjects.toList(),
      );
    }
  }

  Future<void> addRecentLesson(String id) async {
    _recentLessons.remove(id);
    _recentLessons.insert(0, id);
    if (_recentLessons.length > 12) {
      _recentLessons.removeRange(12, _recentLessons.length);
    }
    notifyListeners();
    await _storage.writeStringList(
      AppConstants.prefsKeyRecentLessons,
      _recentLessons,
    );
  }

  Future<void> addLearningSeconds(int seconds) async {
    if (seconds <= 0) return;
    _learningSeconds += seconds;
    notifyListeners();
    await _storage.writeInt(
      AppConstants.prefsKeyLearningSeconds,
      _learningSeconds,
    );
  }

  // --- Favoris ---

  bool isFavorite(String id) => _favorites.contains(id);

  Future<void> toggleFavorite(String id) async {
    if (!_favorites.remove(id)) {
      _favorites.add(id);
    }
    notifyListeners();
    await _storage.writeStringList(
      AppConstants.prefsKeyFavorites,
      _favorites.toList(),
    );
  }

  // --- Laboratoire ---

  /// Suit la frappe dans l'éditeur : l'écriture sur le disque attend une
  /// courte pause, voir [flushLabEditorText].
  void editLabText(String text) {
    _labEditorText = text;
    _labWriteTimer?.cancel();
    _labWriteTimer = Timer(_labWriteDelay, flushLabEditorText);
  }

  /// Écrit tout de suite la frappe en attente (application mise en
  /// arrière-plan, Lab quitté…).
  Future<void> flushLabEditorText() async {
    if (_labWriteTimer == null) return;
    _labWriteTimer!.cancel();
    _labWriteTimer = null;
    await _storage.writeString(
      AppConstants.prefsKeyLabEditorText,
      _labEditorText,
    );
  }

  Future<void> updateLabEditorText(String text) async {
    _labWriteTimer?.cancel();
    _labWriteTimer = null;
    _labEditorText = text;
    notifyListeners();
    await _storage.writeString(AppConstants.prefsKeyLabEditorText, text);
  }

  /// Charge un code existant (exemple, exercice, code sauvegardé) dans
  /// l'éditeur.
  Future<void> loadLabCode(String code) {
    _labLoadedCode = code;
    return updateLabEditorText(code);
  }

  /// Vrai si l'éditeur contient un code que l'élève perdrait en le remplaçant.
  bool get hasUnsavedLabWork =>
      _labEditorText.trim().isNotEmpty &&
      _labEditorText != _labLoadedCode &&
      _labEditorText != AppConstants.defaultCode &&
      !_savedCodes.any((c) => c.code == _labEditorText);

  /// Vrai si sauvegarder [code] sous [name] effacerait un autre code.
  bool wouldOverwriteSavedCode({required String name, required String code}) =>
      _savedCodes.any((c) => c.name == name && c.code != code);

  Future<void> saveCode({required String name, required String code}) async {
    final existing = _savedCodes.where((c) => c.name == name).toList();
    final now = DateTime.now();
    if (existing.isNotEmpty) {
      _savedCodes = _savedCodes
          .map(
            (c) => c.name == name
                ? SavedCode(id: c.id, name: c.name, code: code, updatedAt: now)
                : c,
          )
          .toList();
    } else {
      _savedCodes = [
        ..._savedCodes,
        SavedCode(
          id: now.microsecondsSinceEpoch.toString(),
          name: name,
          code: code,
          updatedAt: now,
        ),
      ];
    }
    notifyListeners();
    await _storage.writeSavedCodes(AppConstants.prefsKeySavedCode, _savedCodes);
  }

  Future<void> deleteSavedCode(String id) async {
    _savedCodes = _savedCodes.where((c) => c.id != id).toList();
    notifyListeners();
    await _storage.writeSavedCodes(AppConstants.prefsKeySavedCode, _savedCodes);
  }

  /// Réinitialise toute la progression (leçons, exercices, projets, favoris,
  /// temps d'apprentissage). Les préférences d'affichage sont conservées.
  Future<void> resetProgress() async {
    _completedLessons.clear();
    _completedExercises.clear();
    _completedProjects.clear();
    _favorites.clear();
    _recentLessons.clear();
    _learningSeconds = 0;
    notifyListeners();
    await Future.wait([
      _storage.writeStringList(AppConstants.prefsKeyCompletedLessons, const []),
      _storage.writeStringList(
        AppConstants.prefsKeyCompletedExercises,
        const [],
      ),
      _storage.writeStringList(
        AppConstants.prefsKeyCompletedProjects,
        const [],
      ),
      _storage.writeStringList(AppConstants.prefsKeyFavorites, const []),
      _storage.writeStringList(AppConstants.prefsKeyRecentLessons, const []),
      _storage.writeInt(AppConstants.prefsKeyLearningSeconds, 0),
    ]);
  }

  // --- Statistiques ---

  int completedLessonsCount(String levelId) =>
      _completedLessons.where((id) => id.startsWith('$levelId.')).length;
}
