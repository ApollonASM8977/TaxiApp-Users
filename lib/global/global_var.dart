// © 2026 Aboubacar Sidick Meite (ApollonASM8977) — All Rights Reserved
// The Google Maps key is given at build time, never written in the code:
//   flutter run --dart-define=MAPS_API_KEY=<your key>
class GlobalVar {
  static const String googleMapsApiKey = String.fromEnvironment('MAPS_API_KEY');
}

