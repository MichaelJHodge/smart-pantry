enum ExpirationStatus { urgent, soon, safe }

class ExpirationUtils {
  const ExpirationUtils._();

  static int daysUntilExpiration(DateTime expirationDate, {DateTime? now}) {
    final current = now ?? DateTime.now();
    final today = DateTime(current.year, current.month, current.day);
    final target = DateTime(expirationDate.year, expirationDate.month, expirationDate.day);
    return target.difference(today).inDays;
  }

  static double urgencyScore(DateTime expirationDate, {DateTime? now}) {
    final days = daysUntilExpiration(expirationDate, now: now);
    if (days <= 0) return 1.0;
    if (days <= 2) return 0.85;
    if (days <= 5) return 0.6;
    if (days <= 10) return 0.3;
    return 0.1;
  }

  static ExpirationStatus statusFor(DateTime expirationDate, {DateTime? now}) {
    final days = daysUntilExpiration(expirationDate, now: now);
    if (days <= 2) return ExpirationStatus.urgent;
    if (days <= 5) return ExpirationStatus.soon;
    return ExpirationStatus.safe;
  }
}
