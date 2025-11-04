import 'package:flutter/foundation.dart';

import '../../../data/models/photo.dart';
import '../../../data/repositories/photo_repository.dart';

class PhotoListViewModel extends ChangeNotifier {
  PhotoListViewModel(this._repository);

  final PhotoRepository _repository;

  final List<Photo> _photos = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _hasNewError = false;

  List<Photo> get photos => List.unmodifiable(_photos);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasNewError => _hasNewError;

  Future<void> fetchPhotos() async {
    if (_isLoading) {
      return;
    }

    _setLoading(true);

    try {
      final results = await _repository.fetchPhotos();
      _photos
        ..clear()
        ..addAll(results);
      _hasNewError = false;
      _errorMessage = null;
    } catch (error) {
      _errorMessage = 'Gagal memuat data, silakan coba lagi.';
      _hasNewError = true;
    } finally {
      _setLoading(false);
    }
  }

  void removePhoto(Photo photo) {
    _photos.removeWhere((item) => item.id == photo.id);
    notifyListeners();
  }

  void acknowledgeError() {
    _hasNewError = false;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
