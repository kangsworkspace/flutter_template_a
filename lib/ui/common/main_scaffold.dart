import 'package:flutter/material.dart';
import 'package:flutter_template_a/config/routing/routes.dart';
import 'package:flutter_template_a/ui/common/main_app_bar.dart';
import 'package:flutter_template_a/ui/common/main_navigation_bar.dart';
import 'package:go_router/go_router.dart';

class MainScaffold extends StatefulWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  String _getTitle(String location) {
    if (location == Routes.home) return '홈';
    if (location == Routes.sub1) return '서브1';
    if (location == Routes.sub2) return '서브2';
    if (location == Routes.sub3) return '서브3';
    if (location == Routes.sub4) return '서브4';
    return '';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final router = GoRouter.of(context);
    router.routerDelegate.addListener(_onRouteChanged);
  }

  @override
  void dispose() {
    final router = GoRouter.of(context);
    router.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }

  void _onRouteChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final router = GoRouter.of(context);
    final location = router.routerDelegate.currentConfiguration.uri.toString();
    final title = _getTitle(location);

    return Scaffold(
      appBar: MainAppBar(title: title),
      body: SafeArea(child: widget.child),
      bottomNavigationBar: MainNavigationBar(),
    );
  }
}
