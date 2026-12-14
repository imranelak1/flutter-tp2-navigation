import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Charge les polices du SDK dans le moteur de test puis fixe le format mobile.
Future<void> prepare(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 760);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.runAsync(() async {
    final fonts =
        "${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts";
    for (final name in ['Regular', 'Medium', 'Bold', 'Black']) {
      final bytes = await File('$fonts/Roboto-$name.ttf').readAsBytes();
      await (FontLoader(
        'Roboto',
      )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
    }
    final icons = await File('$fonts/MaterialIcons-Regular.otf').readAsBytes();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(Future.value(ByteData.sublistView(icons)))).load();
  });
}

Future<void> capture(WidgetTester tester, String name) async {
  await tester.pumpAndSettle();
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('../docs/$name.png'),
  );
}
