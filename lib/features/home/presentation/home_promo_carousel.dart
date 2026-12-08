import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../appointments/presentation/booking_provider.dart';

class _Promo {
  const _Promo(this.icon, this.title, this.body, this.cta, this.onTap);

  final IconData icon;
  final String title;
  final String body;
  final String cta;
  final VoidCallback onTap;
}

/// Informational banners that deep-link into real features (no fake offers).
class HomePromoCarousel extends StatefulWidget {
  const HomePromoCarousel({super.key});

  @override
  State<HomePromoCarousel> createState() => _HomePromoCarouselState();
}

class _HomePromoCarouselState extends State<HomePromoCarousel> {
  static const _count = 3;
  final PageController _controller = PageController(viewportFraction: 0.92);
  Timer? _timer;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (!mounted || !_controller.hasClients) return;
      _controller.animateToPage(
        (_page + 1) % _count,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  List<_Promo> _promos(BuildContext context) {
    final l10n = context.l10n;
    return [
      _Promo(Icons.event_available_outlined, l10n.promoBookTitle,
          l10n.promoBookBody, l10n.promoBookCta, () {
        context.read<BookingProvider>().start();
        context.push('/booking');
      }),
      _Promo(
          Icons.fact_check_outlined,
          l10n.promoRequirementsTitle,
          l10n.promoRequirementsBody,
          l10n.viewRequirements,
          () => context.push('/requirements/form_fields')),
      _Promo(
          Icons.track_changes,
          l10n.promoTrackingTitle,
          l10n.promoTrackingBody,
          l10n.promoTrackingCta,
          () => context.push('/tracking')),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final promos = _promos(context);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        SizedBox(
          height: 172,
          child: PageView.builder(
            controller: _controller,
            itemCount: promos.length,
            onPageChanged: (v) => setState(() => _page = v),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: _PromoCard(promo: promos[i], dark: i.isOdd),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < promos.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _page ? 22 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: i == _page ? scheme.primary : scheme.outlineVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({required this.promo, required this.dark});

  final _Promo promo;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = dark ? scheme.primary : scheme.primaryContainer;
    final fg = dark ? scheme.onPrimary : scheme.onPrimaryContainer;
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppSpacing.radius + 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: promo.onTap,
        child: Stack(
          children: [
            PositionedDirectional(
              end: -24,
              bottom: -28,
              child: Icon(promo.icon,
                  size: 130, color: fg.withValues(alpha: 0.12)),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md + 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(promo.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(color: fg)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(promo.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall
                          ?.copyWith(color: fg.withValues(alpha: 0.9))),
                  const Spacer(),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(promo.cta,
                          style: textTheme.labelLarge?.copyWith(color: fg)),
                      const SizedBox(width: AppSpacing.xs),
                      Icon(Icons.arrow_forward, size: 16, color: fg),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
