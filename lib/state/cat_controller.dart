import 'package:flutter/foundation.dart';

import '../models/cat.dart';
import '../services/cat_repository.dart';

class CatController extends ChangeNotifier {
  CatController({required this._repository});

  final CatRepository _repository;
  final List<Cat> _cats = [];
  final List<Cat> _likes = [];

  bool _isLoading = false;
  bool _disposed = false;
  String? _error;

  Cat? get current => _cats.isEmpty ? null : _cats.first;
  Cat? get next => _cats.length > 1 ? _cats[1] : null;
  List<Cat> get likes => List.unmodifiable(_likes);
  int get likesCount => _likes.length;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  Future<void> loadInitial() async {
    if (_isLoading || _cats.isNotEmpty) {
      return;
    }
    await _loadMore();
  }

  Future<void> _loadMore() async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    _error = null;
    _notify();

    try {
      final batch = await _repository.getRandomCats(limit: 10);
      final known = <String>{
        ..._cats.map((c) => c.id),
        ..._likes.map((c) => c.id),
      };
      _cats.addAll(batch.where((c) => known.add(c.id)));
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  void like(Cat cat) {
    if (!_likes.any((c) => c.id == cat.id)) {
      _likes.add(cat);
    }
    _cats.removeWhere((c) => c.id == cat.id);
    check();
    _notify();
  }

  void unlike(Cat cat) {
    _likes.removeWhere((c) => c.id == cat.id);
    _notify();
  }

  void dislike(Cat cat) {
    _cats.removeWhere((c) => c.id == cat.id);
    check();
    _notify();
  }

  void check() {
    if (_cats.length < 3 && _error == null) {
      _loadMore();
    }
  }

  Future<void> retry() async {
    _cats.clear();
    _error = null;
    await _loadMore();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
