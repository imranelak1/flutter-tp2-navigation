import 'package:catalogue_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

import 'capture_helper.dart';

void main() {
  testWidgets('Aperçu du catalogue et de la fiche', (tester) async {
    await prepare(tester);
    await tester.pumpWidget(const MyApp());
    await capture(tester, 'catalogue');
    await tester.tap(find.text('Laptop HP'));
    await capture(tester, 'fiche');
  });
}
