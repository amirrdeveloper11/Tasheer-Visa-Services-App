import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_shadows.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/screen_class.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/tasheer_logo.dart';
import '../../appointments/presentation/appointments_screen.dart';
import '../../centers/presentation/centers_screen.dart';
import '../../notifications/presentation/notifications_provider.dart';
import '../../profile/presentation/profile_screen.dart';
import '../../visa_requirements/presentation/requirements_screen.dart';
import 'home_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _pages = <Widget>[
    HomeScreen(),
    CentersScreen(),
    RequirementsScreen(),
    AppointmentsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unread =
        context.select<NotificationsProvider, int>((p) => p.unreadCount);
    final screen = ScreenClass.of(context);
    final wide = screen == ScreenClass.medium || screen == ScreenClass.large;

    final items = [
      (Icons.home_outlined, Icons.home, l10n.navHome),
      (Icons.location_on_outlined, Icons.location_on, l10n.navCenters),
      (Icons.checklist_outlined, Icons.checklist, l10n.navRequirements),
      (Icons.event_outlined, Icons.event, l10n.navAppointments),
      (Icons.person_outline, Icons.person, l10n.navProfile),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.heroColor(context),
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        title: const TasheerLogo(variant: LogoVariant.light, height: 28),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: l10n.notificationsTitle,
            onPressed: () => context.push('/notifications'),
            icon: Badge(
              isLabelVisible: unread > 0,
              label: Text('$unread'),
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          if (wide)
            NavigationRail(
              selectedIndex: _index,
              extended: screen == ScreenClass.large,
              labelType: screen == ScreenClass.large
                  ? null
                  : NavigationRailLabelType.all,
              onDestinationSelected: (v) => setState(() => _index = v),
              destinations: [
                for (final i in items)
                  NavigationRailDestination(
                    icon: Icon(i.$1),
                    selectedIcon: Icon(i.$2),
                    label: Text(i.$3),
                  ),
              ],
            ),
          Expanded(child: IndexedStack(index: _index, children: _pages)),
        ],
      ),
      bottomNavigationBar: wide
          ? null
          : DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainer,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: AppShadows.soft(context),
              ),
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(24)),
                child: NavigationBar(
                  selectedIndex: _index,
                  onDestinationSelected: (v) => setState(() => _index = v),
                  destinations: [
                    for (final i in items)
                      NavigationDestination(
                          icon: Icon(i.$1),
                          selectedIcon: Icon(i.$2),
                          label: i.$3),
                  ],
                ),
              ),
            ),
    );
  }
}
