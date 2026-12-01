import 'package:flutter_test/flutter_test.dart';
import 'package:taxi_users/global/global_var.dart';

void main() {
  test('the Maps key is never written in the code', () {
    // Built without --dart-define=MAPS_API_KEY, the key must be empty: no key is hard-coded.
    expect(GlobalVar.googleMapsApiKey, isEmpty);
  });
}
