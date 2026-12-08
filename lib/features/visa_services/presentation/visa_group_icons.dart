import 'package:flutter/material.dart';

IconData visaGroupIcon(String groupId) => switch (groupId) {
      'visit' => Icons.luggage_outlined,
      'transit' => Icons.connecting_airports,
      'work' => Icons.work_outline,
      'hajj' => Icons.mosque_outlined,
      'mofa' => Icons.account_balance_outlined,
      _ => Icons.apps_rounded,
    };
