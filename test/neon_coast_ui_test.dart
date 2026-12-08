import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neon_coast_ui/neon_coast_ui.dart';

/// PNG 1×1 trasparente, per le anteprime nei test.
final _png1x1 = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52,
  0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, 0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4,
  0x89, 0x00, 0x00, 0x00, 0x0D, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, 0x44, 0xAE,
  0x42, 0x60, 0x82,
]);

Widget _wrap(Widget child) => MaterialApp(theme: NcThemeData.dark(), home: Scaffold(body: Center(child: child)));

void main() {
  test('NcMoneyCounter.format inserisce i separatori delle migliaia', () {
    expect(NcMoneyCounter.format(0), '0');
    expect(NcMoneyCounter.format(999), '999');
    expect(NcMoneyCounter.format(1000), '1,000');
    expect(NcMoneyCounter.format(2450000), '2,450,000');
    expect(NcMoneyCounter.format(-12500), '-12,500');
  });

  test('Il tema espone l\'estensione NcTheme', () {
    expect(NcThemeData.dark().extension<NcTheme>(), isNotNull);
  });

  testWidgets('NcButton chiama onPressed e rispetta lo stato disabilitato', (tester) async {
    var taps = 0;
    await tester.pumpWidget(_wrap(NcButton(label: 'Go', onPressed: () => taps++)));
    await tester.tap(find.text('GO'));
    expect(taps, 1);

    await tester.pumpWidget(_wrap(const NcButton(label: 'Off', onPressed: null)));
    await tester.tap(find.text('OFF'));
    expect(taps, 1);
  });

  testWidgets('NcSwitch inverte il valore', (tester) async {
    bool? value;
    await tester.pumpWidget(_wrap(NcSwitch(value: false, onChanged: (v) => value = v)));
    await tester.tap(find.byType(NcSwitch));
    expect(value, isTrue);
  });

  testWidgets('NcTextToggle segnala l\'opzione toccata', (tester) async {
    int? picked;
    await tester.pumpWidget(_wrap(NcTextToggle(options: const ['Telefono', 'Email'], selected: 1, onChanged: (i) => picked = i)));
    await tester.tap(find.text('Telefono'));
    expect(picked, 0);
  });

  testWidgets('NcCard con accentTop e NcBrandMark si costruiscono', (tester) async {
    await tester.pumpWidget(_wrap(const NcCard(accentTop: true, child: NcBrandMark(label: 'missions'))));
    expect(find.text('MISSIONS'), findsOneWidget);
  });

  testWidgets('NcOtpField accetta solo cifre e chiama onCompleted', (tester) async {
    String? completed;
    await tester.pumpWidget(_wrap(NcOtpField(length: 4, onCompleted: (v) => completed = v)));
    await tester.enterText(find.byType(TextField), '12a34');
    await tester.pump();
    expect(completed, '1234');
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('NcOtpField restringe le caselle in uno spazio stretto', (tester) async {
    await tester.pumpWidget(_wrap(const SizedBox(width: 240, child: NcOtpField())));
    expect(tester.takeException(), isNull);
  });

  testWidgets('NcCheckbox e NcRadio cambiano valore al tocco, disabilitati no', (tester) async {
    bool? checked;
    String? picked;
    await tester.pumpWidget(_wrap(Column(mainAxisSize: MainAxisSize.min, children: [
      NcCheckbox(value: false, onChanged: (v) => checked = v, label: 'Termini'),
      NcRadio<String>(value: 'b', groupValue: 'a', onChanged: (v) => picked = v, label: 'Opzione B'),
      const NcCheckbox(value: false, onChanged: null, label: 'Bloccata'),
    ])));
    await tester.tap(find.text('Termini'));
    await tester.tap(find.text('Opzione B'));
    await tester.tap(find.text('Bloccata'));
    expect(checked, isTrue);
    expect(picked, 'b');
  });

  testWidgets('NcTabs segnala la scheda toccata', (tester) async {
    int? tab;
    await tester.pumpWidget(_wrap(NcTabs(tabs: const ['Auto', 'Moto'], selected: 0, onChanged: (i) => tab = i)));
    await tester.tap(find.text('MOTO'));
    expect(tab, 1);
  });

  testWidgets('showNcConfirm restituisce true se si conferma', (tester) async {
    bool? result;
    await tester.pumpWidget(_wrap(Builder(
      builder: (context) => NcButton(
        label: 'Apri',
        onPressed: () async => result = await showNcConfirm(context, title: 'Sicuro?', confirmLabel: 'Sì'),
      ),
    )));
    await tester.tap(find.text('APRI'));
    await tester.pumpAndSettle();
    expect(find.text('SICURO?'), findsOneWidget);
    await tester.tap(find.text('SÌ'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
  });

  testWidgets('NcAppBar mostra titolo e azioni', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: NcThemeData.dark(),
      home: Scaffold(
        appBar: NcAppBar(title: 'Garage', actions: [NcIconButton(icon: Icons.search, tooltip: 'Cerca', onPressed: () {})]),
        body: const NcDividerText('oppure'),
      ),
    ));
    expect(find.text('GARAGE'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.text('OPPURE'), findsOneWidget);
  });

  testWidgets('NcSelect apre la tendina, sceglie una voce e si chiude', (tester) async {
    String? picked;
    await tester.pumpWidget(_wrap(SizedBox(
      width: 300,
      child: NcSelect<int>(
        value: 1,
        onChanged: (v) => picked = '$v',
        items: const [NcSelectItem(value: 1, label: 'Uno'), NcSelectItem(value: 2, label: 'Due')],
      ),
    )));
    expect(find.text('Due'), findsNothing);
    await tester.tap(find.text('Uno'));
    await tester.pumpAndSettle();
    expect(find.text('Due'), findsOneWidget);
    await tester.tap(find.text('Due'));
    await tester.pumpAndSettle();
    expect(picked, '2');
    expect(find.text('Due'), findsNothing);
  });

  testWidgets('NcSearchField suggerisce, seleziona e si svuota', (tester) async {
    String? selected;
    await tester.pumpWidget(_wrap(SizedBox(
      width: 300,
      child: NcSearchField(suggestions: const ['Ricky', 'Marisol', 'Dex'], onSuggestionSelected: (v) => selected = v),
    )));
    await tester.tap(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'ri');
    await tester.pumpAndSettle();
    expect(find.text('Ricky'), findsOneWidget);
    expect(find.text('Marisol'), findsOneWidget);
    expect(find.text('Dex'), findsNothing);
    await tester.tap(find.text('Marisol'));
    await tester.pumpAndSettle();
    expect(selected, 'Marisol');
    await tester.tap(find.byTooltip('Svuota'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
  });

  testWidgets('NcAlert mostra azione e chiusura', (tester) async {
    var closed = false;
    var acted = false;
    await tester.pumpWidget(_wrap(NcAlert(
      type: NcAlertType.danger,
      title: 'Errore',
      message: 'Connessione persa',
      actionLabel: 'Riprova',
      onAction: () => acted = true,
      onClose: () => closed = true,
    )));
    expect(find.text('ERRORE'), findsOneWidget);
    await tester.tap(find.text('RIPROVA'));
    await tester.tap(find.byTooltip('Chiudi'));
    expect(acted, isTrue);
    expect(closed, isTrue);
  });

  testWidgets('NcProgressBar mostra la percentuale; NcSpinner e NcSkeleton girano', (tester) async {
    await tester.pumpWidget(_wrap(const SizedBox(
      width: 300,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        NcProgressBar(value: 0.42, label: 'Download'),
        NcProgressBar(),
        NcSpinner(),
        NcSkeletonTile(),
      ]),
    )));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('42%'), findsOneWidget);
    expect(find.text('DOWNLOAD'), findsOneWidget);

    // Il riempimento deve avere l'altezza della barra e il 42% della larghezza.
    final fill = tester.getSize(find.descendant(
      of: find.byType(NcProgressBar).first,
      matching: find.byType(ColoredBox),
    ).last);
    expect(fill.height, 6);
    expect(fill.width, closeTo(300 * 0.42, 0.5));
  });

  testWidgets('NcEmptyState chiama l\'azione', (tester) async {
    var tapped = false;
    await tester.pumpWidget(_wrap(NcEmptyState(title: 'Vuoto', message: 'Niente qui', actionLabel: 'Aggiungi', onAction: () => tapped = true)));
    expect(find.text('VUOTO'), findsOneWidget);
    await tester.tap(find.text('AGGIUNGI'));
    expect(tapped, isTrue);
  });

  testWidgets('NcSlider: tocco a metà traccia e frecce della tastiera', (tester) async {
    var value = 0.0;
    await tester.pumpWidget(_wrap(StatefulBuilder(
      builder: (context, setState) => SizedBox(
        width: 216, // 200 di traccia + 16 di maniglia
        child: NcSlider(value: value, divisions: 10, onChanged: (v) => setState(() => value = v)),
      ),
    )));
    final box = tester.getRect(find.byType(NcSlider));
    await tester.tapAt(Offset(box.left + 8 + 100, box.center.dy));
    await tester.pump();
    expect(value, closeTo(0.5, 0.001));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(value, closeTo(0.6, 0.001));
  });

  testWidgets('NcStepper rispetta i limiti', (tester) async {
    var value = 1;
    await tester.pumpWidget(_wrap(StatefulBuilder(
      builder: (context, setState) => NcStepper(value: value, min: 0, max: 2, onChanged: (v) => setState(() => value = v)),
    )));
    await tester.tap(find.byTooltip('Aumenta'));
    await tester.pump();
    await tester.tap(find.byTooltip('Aumenta'));
    await tester.pump();
    expect(value, 2);
    for (var i = 0; i < 4; i++) {
      await tester.tap(find.byTooltip('Diminuisci'));
      await tester.pump();
    }
    expect(value, 0);
  });

  testWidgets('NcSegmented cambia valore', (tester) async {
    String? v;
    await tester.pumpWidget(_wrap(NcSegmented<String>(
      value: 'a',
      onChanged: (x) => v = x,
      segments: const [('a', 'Giorno'), ('b', 'Mese')],
    )));
    await tester.tap(find.text('MESE'));
    expect(v, 'b');
  });

  testWidgets('NcDateField apre il calendario e conferma la data', (tester) async {
    DateTime? picked;
    await tester.pumpWidget(_wrap(SizedBox(
      width: 300,
      child: NcDateField(
        label: 'Data',
        value: DateTime(2026, 3, 10),
        onChanged: (d) => picked = d,
      ),
    )));
    expect(find.text('10/03/2026'), findsOneWidget);
    await tester.tap(find.text('10/03/2026'));
    await tester.pumpAndSettle();
    expect(find.text('MARZO 2026'), findsOneWidget);
    await tester.tap(find.byTooltip('Mese successivo'));
    await tester.pump();
    expect(find.text('APRILE 2026'), findsOneWidget);
    await tester.tap(find.text('15'));
    await tester.pump();
    await tester.tap(find.text('CONFERMA'));
    await tester.pumpAndSettle();
    expect(picked, DateTime(2026, 4, 15));
  });

  testWidgets('NcStatTile mostra la variazione con il segno giusto', (tester) async {
    await tester.pumpWidget(_wrap(const Column(mainAxisSize: MainAxisSize.min, children: [
      SizedBox(width: 240, child: NcStatTile(label: 'Soldi', value: r'$10', delta: 12)),
      SizedBox(width: 240, child: NcStatTile(label: 'Tempo', value: '5h', delta: -8.5)),
    ])));
    expect(find.text('▲ +12%'), findsOneWidget);
    expect(find.text('▼ -8.5%'), findsOneWidget);
  });

  testWidgets('NcAccordion apre una sezione alla volta', (tester) async {
    await tester.pumpWidget(_wrap(const SizedBox(
      width: 400,
      child: NcAccordion(items: [
        NcAccordionItem(title: 'Uno', body: 'Testo uno'),
        NcAccordionItem(title: 'Due', body: 'Testo due'),
      ]),
    )));
    expect(find.text('Testo uno'), findsNothing);
    await tester.tap(find.text('UNO'));
    await tester.pumpAndSettle();
    expect(find.text('Testo uno'), findsOneWidget);
    await tester.tap(find.text('DUE'));
    await tester.pumpAndSettle();
    expect(find.text('Testo uno'), findsNothing);
    expect(find.text('Testo due'), findsOneWidget);
  });

  testWidgets('NcTable, NcLeaderboard e NcChecklist', (tester) async {
    int? row;
    int? toggled;
    await tester.pumpWidget(_wrap(SizedBox(
      width: 420,
      child: SingleChildScrollView(
        child: Column(children: [
          NcTable(
            columns: const [NcTableColumn('Nome'), NcTableColumn('Punti', numeric: true)],
            rows: const [['Ricky', '10'], ['Dex', '8']],
            onRowTap: (i) => row = i,
          ),
          const NcLeaderboard(rows: [NcLeaderboardRow(rank: 1, name: 'Io', score: '99', isMe: true)]),
          NcChecklist(
            onToggle: (i) => toggled = i,
            items: const [
              NcChecklistItem(label: 'A', done: true),
              NcChecklistItem(label: 'B'),
              NcChecklistItem(label: 'Extra', optional: true),
            ],
          ),
        ]),
      ),
    )));
    await tester.tap(find.text('Dex'));
    expect(row, 1);
    expect(find.text('TU'), findsOneWidget);
    expect(find.text('1/2'), findsOneWidget); // il facoltativo non conta
    await tester.tap(find.text('B'));
    expect(toggled, 1);
  });

  testWidgets('NcMediaCard e NcTimeline si costruiscono', (tester) async {
    await tester.pumpWidget(_wrap(const SizedBox(
      width: 400,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        NcMediaCard(title: 'Villa', subtitle: 'Mare', background: ColoredBox(color: Colors.teal)),
        NcTimeline(steps: [
          NcTimelineStep(title: 'Fatto', status: NcStepStatus.done),
          NcTimelineStep(title: 'Adesso', status: NcStepStatus.active),
          NcTimelineStep(title: 'Dopo'),
        ]),
      ]),
    )));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('VILLA'), findsOneWidget);
    expect(find.text('IN CORSO'), findsOneWidget);
  });

  testWidgets('NcPopoverMenu si apre, esegue la voce e si chiude', (tester) async {
    var shared = false;
    await tester.pumpWidget(_wrap(NcPopoverMenu(
      anchor: NcIconButton(icon: Icons.more_vert, onPressed: () {}),
      items: [NcMenuItem(label: 'Condividi', onTap: () => shared = true)],
    )));
    expect(find.text('Condividi'), findsNothing);
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    expect(find.text('Condividi'), findsOneWidget);
    await tester.tap(find.text('Condividi'));
    await tester.pumpAndSettle();
    expect(shared, isTrue);
    expect(find.text('Condividi'), findsNothing);
  });

  testWidgets('NcTooltip mostra il messaggio alla pressione lunga', (tester) async {
    await tester.pumpWidget(_wrap(const NcTooltip(message: 'Chiama', child: Icon(Icons.call))));
    await tester.longPress(find.byIcon(Icons.call));
    await tester.pumpAndSettle();
    expect(find.text('Chiama'), findsOneWidget);
  });

  group('Testi dinamici', () {
    testWidgets('NcStringsScope cambia i testi dei widget a runtime', (tester) async {
      var strings = NcStrings.italian;
      late StateSetter set;
      await tester.pumpWidget(MaterialApp(
        theme: NcThemeData.dark(),
        home: StatefulBuilder(builder: (context, setState) {
          set = setState;
          return NcStringsScope(
            strings: strings,
            child: Scaffold(body: NcAlert(message: 'x', onClose: () {})),
          );
        }),
      ));
      expect(find.byTooltip('Chiudi'), findsOneWidget);
      set(() => strings = NcStrings.english);
      await tester.pump();
      expect(find.byTooltip('Close'), findsOneWidget);
      set(() => strings = NcStrings.italian.copyWith(close: 'Via'));
      await tester.pump();
      expect(find.byTooltip('Via'), findsOneWidget);
    });

    testWidgets('I testi del tema valgono per tutta l\'app', (tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: NcThemeData.dark(strings: NcStrings.english),
        home: Scaffold(body: NcCalendar(selected: DateTime(2026, 1, 5), onChanged: (_) {})),
      ));
      expect(find.text('JANUARY 2026'), findsOneWidget);
      expect(find.byTooltip('Next month'), findsOneWidget);
    });
  });

  group('Form', () {
    testWidgets('validazione, messaggio obbligatorio tradotto, onSaved e reset', (tester) async {
      final key = GlobalKey<FormState>();
      final saved = <String, Object?>{};
      await tester.pumpWidget(MaterialApp(
        theme: NcThemeData.dark(strings: NcStrings.italian.copyWith(requiredField: 'Serve!')),
        home: Scaffold(
          body: SingleChildScrollView(
            child: Form(
              key: key,
              child: Column(children: [
                NcTextFormField(
                  label: 'Email',
                  isRequired: true,
                  validator: NcValidators.email('Email non valida'),
                  onSaved: (v) => saved['email'] = v,
                ),
                NcSelectFormField<int>(
                  label: 'Num',
                  isRequired: true,
                  items: const [NcSelectItem(value: 1, label: 'Uno')],
                  onSaved: (v) => saved['num'] = v,
                ),
                NcCheckboxFormField(label: 'Termini', isRequired: true, onSaved: (v) => saved['terms'] = v),
              ]),
            ),
          ),
        ),
      ));

      expect(key.currentState!.validate(), isFalse);
      await tester.pump();
      expect(find.text('Serve!'), findsNWidgets(3));

      await tester.enterText(find.byType(TextField), 'non-una-email');
      key.currentState!.validate();
      await tester.pump();
      expect(find.text('Email non valida'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'ok@esempio.it');
      await tester.tap(find.text('Seleziona…'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Uno').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Termini'));
      await tester.pump();
      expect(key.currentState!.validate(), isTrue);
      key.currentState!.save();
      expect(saved, {'email': 'ok@esempio.it', 'num': 1, 'terms': true});

      key.currentState!.reset();
      await tester.pump();
      expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
    });

    test('NcValidators.compose restituisce il primo errore', () {
      final v = NcValidators.compose<String>([NcValidators.minLength(3, 'corto'), NcValidators.email('email')]);
      expect(v('ab'), 'corto');
      expect(v('abcd'), 'email');
      expect(v('a@b.it'), isNull);
    });
  });

  group('Navigazione', () {
    test('NcPagination.pagesFor mette i puntini solo dove servono', () {
      expect(NcPagination.pagesFor(1, 5, 1), [1, 2, 3, 4, 5]);
      expect(NcPagination.pagesFor(4, 7, 1), [1, 2, 3, 4, 5, 6, 7]);
      expect(NcPagination.pagesFor(1, 12, 1), [1, 2, null, 12]);
      expect(NcPagination.pagesFor(6, 12, 1), [1, null, 5, 6, 7, null, 12]);
      expect(NcPagination.pagesFor(12, 12, 1), [1, null, 11, 12]);
      expect(NcPagination.pagesFor(3, 12, 1), [1, 2, 3, 4, null, 12]);
    });

    testWidgets('NcPagination, NcBreadcrumbs e NcSideNav rispondono ai tocchi', (tester) async {
      int? page;
      var home = false;
      int? nav;
      await tester.pumpWidget(_wrap(SizedBox(
        width: 700,
        height: 400,
        child: Row(children: [
          NcSideNav(
            selectedIndex: 0,
            onSelected: (i) => nav = i,
            items: const [NcSideNavItem(icon: Icons.map, label: 'Mappa'), NcSideNavItem(icon: Icons.flag, label: 'Missioni', badge: '2')],
          ),
          Expanded(
            child: Column(children: [
              NcBreadcrumbs(items: [NcBreadcrumb('Home', onTap: () => home = true), const NcBreadcrumb('Garage')]),
              NcPagination(page: 5, totalPages: 9, onChanged: (p) => page = p),
            ]),
          ),
        ]),
      )));
      await tester.tap(find.text('MISSIONI'));
      expect(nav, 1);
      await tester.tap(find.text('HOME'));
      expect(home, isTrue);
      await tester.tap(find.byTooltip('Pagina successiva'));
      expect(page, 6);
      await tester.tap(find.text('9'));
      expect(page, 9);
    });

    testWidgets('NcSideNav ridotta mostra le etichette nei tooltip', (tester) async {
      await tester.pumpWidget(_wrap(SizedBox(
        height: 300,
        child: NcSideNav(
          expanded: false,
          onToggleExpanded: () {},
          selectedIndex: 0,
          onSelected: (_) {},
          items: const [NcSideNavItem(icon: Icons.map, label: 'Mappa')],
        ),
      )));
      expect(find.text('MAPPA'), findsNothing);
      expect(find.byTooltip('Mappa'), findsOneWidget);
      expect(find.byTooltip('Espandi menu'), findsOneWidget);
    });
  });

  group('Input ricchi', () {
    testWidgets('NcCarousel: freccia e rombi cambiano pagina', (tester) async {
      final pages = <int>[];
      await tester.pumpWidget(_wrap(SizedBox(
        width: 400,
        child: NcCarousel(
          onPageChanged: pages.add,
          children: const [Text('A'), Text('B'), Text('C')],
        ),
      )));
      await tester.tap(find.byTooltip('Successiva'));
      await tester.pumpAndSettle();
      expect(pages.last, 1);
      await tester.tap(find.bySemanticsLabel('Vai alla slide 3'));
      await tester.pumpAndSettle();
      expect(pages.last, 2);
    });

    testWidgets('NcRatingInput: tocco, azzeramento e tastiera', (tester) async {
      var v = 2;
      await tester.pumpWidget(_wrap(StatefulBuilder(
        builder: (context, setState) => NcRatingInput(value: v, onChanged: (x) => setState(() => v = x)),
      )));
      await tester.tap(find.byIcon(Icons.star_outline_rounded).at(1)); // quarta stella
      await tester.pump();
      expect(v, 4);
      await tester.tap(find.byIcon(Icons.star_rounded).at(3)); // di nuovo la quarta: azzera
      await tester.pump();
      expect(v, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(v, 1);
    });

    testWidgets('NcImageUpload: area vuota, aggiunta e rimozione', (tester) async {
      var added = 0;
      int? removed;
      await tester.pumpWidget(_wrap(SizedBox(
        width: 400,
        child: NcImageUpload(images: const [], onAdd: () => added++),
      )));
      await tester.tap(find.text('AGGIUNGI IMMAGINE'));
      expect(added, 1);

      await tester.pumpWidget(_wrap(SizedBox(
        width: 400,
        child: NcImageUpload(
          images: [MemoryImage(_png1x1)],
          maxImages: 1,
          onAdd: () => added++,
          onRemove: (i) => removed = i,
        ),
      )));
      expect(find.text('AGGIUNGI IMMAGINE'), findsNothing); // piena
      expect(find.text('Massimo 1'), findsOneWidget);
      await tester.tap(find.byTooltip('Rimuovi 1'));
      expect(removed, 0);
    });

    testWidgets('NcTagInput: Invio, virgola, doppioni, Backspace e massimo', (tester) async {
      var tags = <String>['uno'];
      await tester.pumpWidget(_wrap(StatefulBuilder(
        builder: (context, setState) => SizedBox(
          width: 400,
          child: NcTagInput(tags: tags, maxTags: 3, onChanged: (t) => setState(() => tags = t)),
        ),
      )));
      final field = find.byType(TextField);
      await tester.enterText(field, 'due');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(tags, ['uno', 'due']);
      await tester.enterText(field, 'UNO,');
      await tester.pump();
      expect(tags, ['uno', 'due']); // doppione ignorato
      await tester.enterText(field, '');
      await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
      await tester.pump();
      expect(tags, ['uno']);
      for (final t in ['a', 'b']) {
        await tester.enterText(find.byType(TextField), t);
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pump();
      }
      expect(tags, ['uno', 'a', 'b']);
      expect(find.byType(TextField), findsNothing); // pieno: niente campo
      expect(find.text('Massimo 3'), findsOneWidget);
    });
  });

  testWidgets('NcToast compare e si chiude da solo', (tester) async {
    await tester.pumpWidget(_wrap(Builder(
      builder: (context) => NcButton(
        label: 'Show',
        onPressed: () => NcToast.show(context, title: 'Ciao', message: 'msg', duration: const Duration(seconds: 1)),
      ),
    )));
    await tester.tap(find.text('SHOW'));
    await tester.pump();
    expect(find.text('Ciao'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Ciao'), findsNothing);
  });

  testWidgets('Le scene principali si costruiscono senza errori', (tester) async {
    await tester.pumpWidget(_wrap(const SizedBox(
      width: 400,
      height: 600,
      child: NcSunsetBackground(child: Column(children: [
        NcHeatLevel(level: 3),
        NcStatBar(value: 0.5, label: 'Hp'),
        NcBadge(label: 'new'),
        NcAvatar(initials: 'AB', online: true),
      ])),
    )));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('NEW'), findsOneWidget);
  });
}
