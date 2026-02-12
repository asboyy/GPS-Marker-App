import 'package:flutter_test/flutter_test.dart';
import 'package:gps_marker_app/main.dart';

void main() {
  testWidgets('App should load Google Map screen without errors', (WidgetTester tester) async {
    // Membangun aplikasi utama
    await tester.pumpWidget(MyApp());

    // Memastikan widget utama ditampilkan (judul AppBar atau teks tertentu)
    expect(find.text('Peta Lokasi dengan Marker'), findsOneWidget);
  });
}
