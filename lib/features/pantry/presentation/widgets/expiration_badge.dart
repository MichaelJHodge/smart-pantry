import 'package:flutter/material.dart';

import '../../../../core/utils/expiration_utils.dart';

class ExpirationBadge extends StatelessWidget {
  const ExpirationBadge({super.key, required this.expirationDate});

  final DateTime expirationDate;

  @override
  Widget build(BuildContext context) {
    final status = ExpirationUtils.statusFor(expirationDate);
    final days = ExpirationUtils.daysUntilExpiration(expirationDate);

    final (text, color) = switch (status) {
      ExpirationStatus.urgent => ('Urgent ($days d)', Colors.red),
      ExpirationStatus.soon => ('Soon ($days d)', Colors.orange),
      ExpirationStatus.safe => ('Safe ($days d)', Colors.green),
    };

    return Chip(
      label: Text(text),
      backgroundColor: color.withOpacity(0.15),
      side: BorderSide(color: color.withOpacity(0.45)),
      labelStyle: TextStyle(color: color),
    );
  }
}
