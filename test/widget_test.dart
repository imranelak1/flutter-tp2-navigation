import 'package:catalogue_app/details_page.dart';
import 'package:catalogue_app/main.dart';
import 'package:catalogue_app/product.dart';
import 'package:flutter_test/flutter_test.dart';

import 'capture_helper.dart';

void main() {
  testWidgets('Chaque fiche reçoit le bon produit et revient à la liste', (
    tester,
  ) async {
    await prepare(tester);
    await tester.pumpWidget(const MyApp());
    for (final product in products) {
      await tester.ensureVisible(find.text(product.name));
      await tester.pumpAndSettle();
      await tester.tap(find.text(product.name));
      await tester.pumpAndSettle();
      expect(
        tester.widget<DetailsPage>(find.byType(DetailsPage)).product,
        same(product),
      );
      expect(find.text(product.description), findsOneWidget);
      expect(find.text('Prix : ${product.formattedPrice}'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Retour'), 160);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Retour'));
      await tester.pumpAndSettle();
      expect(find.text('Catalogue de produits'), findsOneWidget);
    }
  });
}
