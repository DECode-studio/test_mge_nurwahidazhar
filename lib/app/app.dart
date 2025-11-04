import 'package:flutter/material.dart';

import '../app/flavor/app_flavor.dart';
import '../features/auth/view/login_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.flavor,
  });

  final AppFlavor flavor;

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      useMaterial3: true,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'test_mge_nurwahidazhar',
      theme: theme,
      builder: (context, child) {
        final currentChild = child;
        if (currentChild == null) {
          return const SizedBox.shrink();
        }

        if (flavor == AppFlavor.development) {
          return Banner(
            location: BannerLocation.topStart,
            message: '1.0.0',
            color: Colors.redAccent,
            textStyle: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 10,
            ),
            child: currentChild,
          );
        }
        return currentChild;
      },
      home: const LoginPage(),
    );
  }
}
