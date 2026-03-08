import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pantry/core/utils/expiration_utils.dart';

void main() {
  group('ExpirationUtils', () {
    final now = DateTime(2026, 3, 2);

    test('calculates days until expiration', () {
      final days = ExpirationUtils.daysUntilExpiration(DateTime(2026, 3, 5), now: now);
      expect(days, 3);
    });

    test('returns urgent status for <=2 days', () {
      expect(
        ExpirationUtils.statusFor(DateTime(2026, 3, 3), now: now),
        ExpirationStatus.urgent,
      );
    });

    test('assigns high urgency score to expired item', () {
      final score = ExpirationUtils.urgencyScore(DateTime(2026, 3, 1), now: now);
      expect(score, 1.0);
    });
  });
}
