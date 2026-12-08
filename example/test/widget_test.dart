import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neon_coast_example/main.dart';
import 'package:neon_coast_ui/neon_coast_ui.dart';

void main() {
  for (final width in [360.0, 430.0, 1024.0]) {
    testWidgets('Tutta la gallery si disegna senza sforamenti a ${width.toInt()}px', (tester) async {
      // Schermo altissimo: così vengono costruite tutte le sezioni.
      tester.view.physicalSize = Size(width, 20000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const GalleryApp(useGoogleFonts: false));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      expect(find.text('TOOLTIP E MENU'), findsOneWidget);
    });
  }

  testWidgets('Il form del profilo segnala i campi obbligatori nella lingua scelta', (tester) async {
    // Schermo alto: il form è sotto la hero e le liste costruiscono solo ciò che è visibile.
    tester.view.physicalSize = const Size(430, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const GalleryApp(useGoogleFonts: false));

    await tester.tap(find.text('SALVA PROFILO'));
    await tester.pump();
    expect(find.text('Campo obbligatorio.'), findsNWidgets(5));

    // Cambio lingua dei testi della libreria: i messaggi già mostrati si aggiornano.
    await tester.tap(find.text('ENGLISH'));
    await tester.pump();
    expect(find.text('Campo obbligatorio.'), findsNothing);
    expect(find.text('Required field.'), findsNWidgets(5));

    await tester.tap(find.text('PERSONALIZZATI'));
    await tester.pump();
    expect(find.text('Ehi, questo serve!'), findsNWidgets(5));
  });

  testWidgets('Il codice di conferma della sezione "Testo e marchio"', (tester) async {
    tester.view.physicalSize = const Size(430, 20000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const GalleryApp(useGoogleFonts: false));
    final otp = find.descendant(of: find.byType(NcOtpField), matching: find.byType(TextField));
    await tester.enterText(otp, '111111');
    await tester.pump();
    expect(find.text('Codice non valido (prova 123456).'), findsOneWidget);
    await tester.enterText(otp, '123456');
    await tester.pump();
    expect(find.text('Codice corretto.'), findsOneWidget);
  });
}
