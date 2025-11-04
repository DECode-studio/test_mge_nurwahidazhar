import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../data/models/profile_data.dart';
import '../../../data/services/local_storage_service.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel(this._localStorage, this._imagePicker);

  final LocalStorageService _localStorage;
  final ImagePicker _imagePicker;

  String _loginUsername = '';
  String _displayName = '';
  String _phone = '';
  String _address = '';
  String? _imagePath;
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;
  String get displayName => _displayName;
  String get phone => _phone;
  String get address => _address;
  String? get imagePath => _imagePath;

  File? get imageFile {
    final path = _imagePath;
    if (path == null) {
      return null;
    }

    return File(path);
  }

  Future<void> initialize(String loginUsername) async {
    if (_isInitialized && _loginUsername == loginUsername) {
      return;
    }

    _loginUsername = loginUsername.trim();
    final storedProfile = _localStorage.getProfile(_loginUsername);

    if (storedProfile != null) {
      _displayName = storedProfile.displayName;
      _phone = storedProfile.phone;
      _address = storedProfile.address;
      if (storedProfile.imagePath != null) {
        final file = File(storedProfile.imagePath!);
        _imagePath = await file.exists() ? storedProfile.imagePath : null;
      } else {
        _imagePath = null;
      }
    } else {
      _displayName = _loginUsername;
      _phone = '';
      _address = '';
      _imagePath = null;
    }

    _isInitialized = true;
    notifyListeners();
  }

  void updateDisplayName(String value) {
    _displayName = value;
    notifyListeners();
    unawaited(_persistProfile());
  }

  void updatePhone(String value) {
    _phone = value;
    notifyListeners();
    unawaited(_persistProfile());
  }

  void updateAddress(String value) {
    _address = value;
    notifyListeners();
    unawaited(_persistProfile());
  }

  Future<void> pickImage(ImageSource source) async {
    final picked = await _imagePicker.pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );

    if (picked == null) {
      return;
    }

    final savedFile = await _saveToAppDirectory(picked);
    final previousPath = _imagePath;

    _imagePath = savedFile.path;
    notifyListeners();
    await _persistProfile();

    if (previousPath != null && previousPath != _imagePath) {
      final previousFile = File(previousPath);
      if (await previousFile.exists()) {
        unawaited(previousFile.delete());
      }
    }
  }

  Future<File> _saveToAppDirectory(XFile file) async {
    final directory = await getApplicationDocumentsDirectory();
    final extension =
        file.name.contains('.') ? '.${file.name.split('.').last}' : '';
    final targetPath =
        '${directory.path}/profile_${DateTime.now().millisecondsSinceEpoch}$extension';
    final saved = await File(file.path).copy(targetPath);
    return saved;
  }

  Future<void> _persistProfile() async {
    if (!_isInitialized) {
      return;
    }

    final data = ProfileData(
      loginUsername: _loginUsername,
      displayName: _displayName,
      phone: _phone,
      address: _address,
      imagePath: _imagePath,
    );
    await _localStorage.saveProfile(data);
  }
}
