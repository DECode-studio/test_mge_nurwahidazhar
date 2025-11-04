import 'dart:async';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/photo_repository.dart';
import '../../../data/services/local_storage_service.dart';
import '../../auth/view/login_page.dart';
import '../view/list_tab.dart';
import '../view/profile_tab.dart';
import '../viewmodels/photo_list_view_model.dart';
import '../viewmodels/profile_view_model.dart';

class ContentPage extends StatefulWidget {
  const ContentPage({
    super.key,
    required this.username,
  });

  final String username;

  @override
  State<ContentPage> createState() => _ContentPageState();
}

class _ContentPageState extends State<ContentPage> {
  PhotoListViewModel? _photoListViewModel;
  ProfileViewModel? _profileViewModel;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_photoListViewModel == null || _profileViewModel == null) {
      final photoRepository = Provider.of<PhotoRepository>(context);
      final localStorage = Provider.of<LocalStorageService>(context);
      final picker = Provider.of<ImagePicker>(context);

      _photoListViewModel = PhotoListViewModel(photoRepository);
      _profileViewModel = ProfileViewModel(localStorage, picker);
      unawaited(_profileViewModel!.initialize(widget.username));
    }
  }

  @override
  void dispose() {
    _photoListViewModel?.dispose();
    _profileViewModel?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final photoListViewModel = _photoListViewModel;
    final profileViewModel = _profileViewModel;

    if (photoListViewModel == null || profileViewModel == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<PhotoListViewModel>.value(
          value: photoListViewModel,
        ),
        ChangeNotifierProvider<ProfileViewModel>.value(
          value: profileViewModel,
        ),
      ],
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Welcome, Nur Wahid Azhar'),
            actions: [
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) => const LoginPage(),
                    ),
                    (route) => false,
                  );
                },
              ),
            ],
            bottom: const TabBar(
              tabs: [
                Tab(text: 'List', icon: Icon(Icons.list_alt)),
                Tab(text: 'Profile', icon: Icon(Icons.person)),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              ListTab(),
              ProfileTab(),
            ],
          ),
        ),
      ),
    );
  }
}
