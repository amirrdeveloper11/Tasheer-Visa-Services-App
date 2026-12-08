import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/tasheer_logo.dart';
import 'onboarding_page_data.dart';
import 'onboarding_page_view.dart';
import 'onboarding_provider.dart';
import 'page_dots.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final router = GoRouter.of(context);
    await context.read<OnboardingProvider>().complete();
    router.go('/home');
  }

  void _next(int pageCount) {
    if (_index == pageCount - 1) {
      _finish();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pages = OnboardingPageData.of(l10n);
    final isLast = _index == pages.length - 1;
    return Scaffold(
      appBar: AppBar(
        title: const TasheerLogo(height: 28),
        actions: [
          if (!isLast) TextButton(onPressed: _finish, child: Text(l10n.skip)),
        ],
      ),
      body: SafeArea(
        child: ResponsiveBody(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged: (value) => setState(() => _index = value),
                  itemBuilder: (_, i) => OnboardingPageView(data: pages[i]),
                ),
              ),
              PageDots(count: pages.length, index: _index),
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: () => _next(pages.length),
                child: Text(isLast ? l10n.getStarted : l10n.continueLabel),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
