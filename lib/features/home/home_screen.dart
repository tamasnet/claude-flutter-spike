import 'package:flutter/material.dart';

import '../../core/responsive/responsive_layout.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Claude Flutter Spike'),
      ),
      body: ResponsiveLayout(
        phone: (_) => const _PhoneLayout(),
        tablet: (_) => const _TabletLayout(),
      ),
    );
  }
}

class _PhoneLayout extends StatelessWidget {
  const _PhoneLayout();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Phone Layout'),
    );
  }
}

class _TabletLayout extends StatelessWidget {
  const _TabletLayout();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Tablet Layout'),
    );
  }
}
