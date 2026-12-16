import 'package:flutter_test/flutter_test.dart';
import 'package:itsbits_flow/ble/ble_constants.dart';

void main() {
  group('ParsedQr', () {
    test('parses the door identity and derives its advertising name', () {
      final parsed = ParsedQr.tryParse(
        'doorinterface|A4:CF:12:9D:71:E2|42',
      );

      expect(parsed, isNotNull);
      expect(parsed!.deviceMac, 'A4:CF:12:9D:71:E2');
      expect(parsed.siteId, 42);
      expect(parsed.advertisingName, 'itsbits-di-a4cf129d71e2');
    });

    test('normalizes a lowercase MAC without changing the site ID', () {
      final parsed = ParsedQr.tryParse(
        'doorinterface|a4:cf:12:9d:71:e2|7',
      );

      expect(parsed!.deviceMac, 'A4:CF:12:9D:71:E2');
      expect(parsed.siteId, 7);
      expect(parsed.advertisingName, 'itsbits-di-a4cf129d71e2');
    });

    test('accepts an unconfigured site ID', () {
      final parsed = ParsedQr.tryParse(
        'doorinterface|A4:CF:12:9D:71:E2|',
      );

      expect(parsed, isNotNull);
      expect(parsed!.siteId, isNull);
    });

    test('rejects malformed payloads', () {
      expect(ParsedQr.tryParse('other|A4:CF:12:9D:71:E2|42'), isNull);
      expect(ParsedQr.tryParse('doorinterface|not-a-mac|42'), isNull);
    });
  });
}
