import 'package:chessever2/widgets/event_card/event_image_provider.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakePlayer {
  const _FakePlayer(this.federation);

  final String? federation;
}

void main() {
  group('resolveFallbackCountryCode', () {
    test('prefers country parsed from location', () {
      expect(
        resolveFallbackCountryCode(
          location: 'Dubai, UAE',
          players: const [_FakePlayer('IND'), _FakePlayer('IND')],
        ),
        'AE',
      );
    });

    test('falls back to dominant player federation', () {
      expect(
        resolveFallbackCountryCode(
          location: '',
          players: const [
            _FakePlayer('IND'),
            _FakePlayer('IND'),
            _FakePlayer('USA'),
          ],
        ),
        'IN',
      );
    });

    test('returns null when no country can be resolved', () {
      expect(
        resolveFallbackCountryCode(
          location: 'Online',
          players: const [_FakePlayer('IND'), _FakePlayer('USA')],
        ),
        isNull,
      );
    });
  });
}
