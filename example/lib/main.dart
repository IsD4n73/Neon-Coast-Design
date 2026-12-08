import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:neon_coast_ui/neon_coast_ui.dart';

void main() => runApp(const GalleryApp());

/// Testi "personalizzati": esempio di testi che arrivano dall'app
/// (potrebbero venire da un file di traduzioni o da un server).
final customStrings = NcStrings.italian.copyWith(
  close: 'Chiudi ✕',
  confirm: 'Ok, vai',
  cancel: 'Lascia stare',
  requiredField: 'Ehi, questo serve!',
  notificationApp: 'Coast',
  optional: 'Bonus',
  you: 'Sei tu',
  addTagHint: 'Scrivi un tag e premi Invio',
  pageOf: (p, t) => '$p / $t',
);

class GalleryApp extends StatefulWidget {
  const GalleryApp({super.key, this.useGoogleFonts = true});

  /// Nei test si disattiva per non scaricare font dalla rete.
  final bool useGoogleFonts;

  @override
  State<GalleryApp> createState() => _GalleryAppState();
}

class _GalleryAppState extends State<GalleryApp> {
  String _lang = 'it';

  NcStrings get _strings => switch (_lang) {
        'en' => NcStrings.english,
        'custom' => customStrings,
        _ => NcStrings.italian,
      };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neon Coast UI',
      debugShowCheckedModeBanner: false,
      theme: NcThemeData.dark(
        displayFont: widget.useGoogleFonts ? (s) => GoogleFonts.barlowCondensed(textStyle: s) : null,
        bodyFont: widget.useGoogleFonts ? (s) => GoogleFonts.figtree(textStyle: s) : null,
      ),
      // I testi della libreria arrivano da fuori e si possono cambiare a runtime.
      builder: (context, child) => NcStringsScope(strings: _strings, child: child!),
      home: GalleryPage(lang: _lang, onLangChanged: (l) => setState(() => _lang = l)),
    );
  }
}

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key, required this.lang, required this.onLangChanged});

  final String lang;
  final ValueChanged<String> onLangChanged;

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  // Form
  final _formKey = GlobalKey<FormState>();
  bool _formSubmitted = false;
  final Map<String, Object?> _saved = {};

  // Nuovi widget
  int _navIndex = 1;
  bool _navExpanded = true;
  int _page = 4;
  int _rating = 4;
  final List<ImageProvider> _images = [];
  double? _uploadProgress;
  List<String> _tags = ['Notturno', 'Spiaggia'];
  int _slide = 0;
  int _contactMode = 1;
  String _otp = '';

  int _tab = 0;
  int _heat = 2;
  int _cash = 125400;
  double _health = 0.8;
  bool _notifications = true;
  bool _radio = false;
  String _chip = 'Tutti';
  int _garageTab = 0;
  bool _terms = true;
  bool _newsletter = false;
  bool _crossplay = true;
  String _difficulty = 'normale';
  String? _platform = 'pc';
  String? _language;
  String _search = '';
  final Set<NcAlertType> _hiddenAlerts = {};
  double _download = 0.35;
  bool _loadingContacts = false;
  double _volume = 0.7;
  double _sensitivity = 5;
  int _ammo = 3;
  String _period = 'week';
  String _view = 'map';
  DateTime? _birthDate;
  DateTime? _meetingDay = DateTime.now();
  final List<bool> _objectives = [true, true, false, false, false];

  static const _contacts = ['Ricky', 'Jules', 'Marisol', 'Dex', 'Captain Ray', 'Nina Coral', 'Tito', 'Lou Sunset'];

  Future<void> _reloadContacts() async {
    setState(() => _loadingContacts = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _loadingContacts = false);
  }

  /// Immagine dimostrativa disegnata in codice (niente file né rete).
  static Future<ImageProvider> _makeDemoImage(int seed) async {
    const size = 200.0;
    const palettes = [
      [NcColors.sunsetOrange, NcColors.sunsetPink],
      [NcColors.oceanTeal, NcColors.deepSea],
      [NcColors.neonViolet, NcColors.night],
      [NcColors.gold, NcColors.hotMagenta],
    ];
    final colors = palettes[seed % palettes.length];
    final rec = ui.PictureRecorder();
    final c = Canvas(rec);
    c.drawRect(
      const Rect.fromLTWH(0, 0, size, size),
      Paint()..shader = ui.Gradient.linear(Offset.zero, const Offset(size, size), colors),
    );
    c.save();
    c.translate(size * 0.62, size * 0.4);
    c.rotate(math.pi / 4);
    c.drawRect(Rect.fromCenter(center: Offset.zero, width: 46, height: 46), Paint()..color = Colors.white.withValues(alpha: 0.25));
    c.restore();
    final img = await rec.endRecording().toImage(size.toInt(), size.toInt());
    final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
    return MemoryImage(bytes!.buffer.asUint8List());
  }

  /// Simula la scelta di un file e il suo caricamento.
  Future<void> _fakeUpload() async {
    setState(() => _uploadProgress = 0);
    for (var i = 1; i <= 10; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 120));
      if (!mounted) return;
      setState(() => _uploadProgress = i / 10);
    }
    final image = await _makeDemoImage(_images.length);
    if (!mounted) return;
    setState(() {
      _images.add(image);
      _uploadProgress = null;
    });
  }

  void _submitForm(BuildContext context) {
    setState(() => _formSubmitted = true);
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    NcToast.show(
      context,
      icon: Icons.check_circle_outline_rounded,
      color: NcColors.palmGreen,
      title: 'Profilo salvato',
      message: '${_saved['name']} · ${_saved['email']} · ${_saved['platform']}',
    );
  }

  static const _gap = SizedBox(height: NcSpacing.xxxl + NcSpacing.lg);

  static const _garage = [
    [('Coupé Sunset GT', r'$185,000'), ('Pickup Everglade', r'$42,000')],
    [('Sportiva Riva 900', r'$28,500')],
    [('Motoscafo Coral', r'$310,000'), ('Gommone Key', r'$12,000')],
    [('Idrovolante Marlin', r'$1,150,000')],
  ];

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Scaffold(
      bottomNavigationBar: NcBottomNav(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        items: const [
          NcNavItem(icon: Icons.map_outlined, label: 'Mappa'),
          NcNavItem(icon: Icons.phone_iphone_rounded, label: 'Telefono'),
          NcNavItem(icon: Icons.directions_car_outlined, label: 'Garage'),
          NcNavItem(icon: Icons.person_outline_rounded, label: 'Profilo'),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // ---------- HERO ----------
          SliverToBoxAdapter(
            child: SizedBox(
              height: 400,
              child: NcSunsetBackground(
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(NcSpacing.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const NcAvatar(initials: 'NC', online: true, size: 42),
                            const SizedBox(width: NcSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('BENTORNATO', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.sand)),
                                  NcMoneyCounter(amount: _cash, style: nc.typography.numeric.copyWith(fontSize: 24)),
                                ],
                              ),
                            ),
                            NcHeatLevel(level: _heat, size: 18),
                          ],
                        ),
                        const Spacer(),
                        const NcBrandMark(label: 'Design system', size: 13, color: NcColors.text),
                        const SizedBox(height: NcSpacing.sm),
                        FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Text('NEON\nCOAST', style: nc.typography.hero.copyWith(
                          fontSize: 80,
                          height: 0.88,
                          shadows: const [Shadow(color: Color(0x99000000), blurRadius: 16, offset: Offset(0, 4))],
                        ))),
                        const SizedBox(height: NcSpacing.xxl),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(NcSpacing.xl, NcSpacing.xxxl, NcSpacing.xl, NcSpacing.xxxl),
            sliver: SliverList.list(
              children: [
                // ---------- DYNAMIC TEXTS ----------
                const NcSectionTitle(
                  kicker: 'Sistema',
                  title: 'Testi dinamici',
                  subtitle: 'I testi dei widget (tooltip, "Conferma", mesi, errori…) arrivano da NcStrings. '
                      'Cambia qui e guarda bottoni dei dialoghi, calendario, form, paginazione e tag. '
                      'I contenuti della demo restano in italiano: sono testi dell\'app, non della libreria.',
                ),
                NcSegmented<String>(
                  expand: true,
                  value: widget.lang,
                  onChanged: widget.onLangChanged,
                  segments: const [('it', 'Italiano'), ('en', 'English'), ('custom', 'Personalizzati')],
                ),
                const SizedBox(height: NcSpacing.md),
                NcCard(
                  child: Builder(builder: (context) {
                    final s = context.ncStrings;
                    return Wrap(
                      spacing: NcSpacing.lg,
                      runSpacing: NcSpacing.sm,
                      children: [
                        for (final (k, v) in [
                          ('confirm', s.confirm),
                          ('cancel', s.cancel),
                          ('close', s.close),
                          ('requiredField', s.requiredField),
                          ('months[0]', s.months[0]),
                          ('pageOf(2, 9)', s.pageOf(2, 9)),
                        ])
                          Text.rich(TextSpan(children: [
                            TextSpan(text: '$k  ', style: nc.typography.caption),
                            TextSpan(text: v, style: nc.typography.body.copyWith(color: NcColors.text)),
                          ])),
                      ],
                    );
                  }),
                ),
                _gap,

                // ---------- FORM ----------
                const NcSectionTitle(
                  kicker: 'Componenti',
                  title: 'Form',
                  subtitle: 'NcTextFormField, NcSelectFormField, NcDateFormField, NcCheckboxFormField con Form, validator e onSaved.',
                ),
                NcCard(
                  accentTop: true,
                  child: Form(
                    key: _formKey,
                    autovalidateMode: _formSubmitted ? AutovalidateMode.onUserInteraction : AutovalidateMode.disabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        NcTextFormField(
                          label: 'Nome in codice',
                          hint: 'Es. Sunset Rider',
                          icon: Icons.badge_outlined,
                          isRequired: true,
                          validator: NcValidators.minLength(3, 'Almeno 3 caratteri.'),
                          onSaved: (v) => _saved['name'] = v,
                        ),
                        const SizedBox(height: NcSpacing.lg),
                        NcTextFormField(
                          label: 'Email',
                          hint: 'tu@esempio.com',
                          icon: Icons.alternate_email_rounded,
                          keyboardType: TextInputType.emailAddress,
                          isRequired: true,
                          validator: NcValidators.email('Email non valida.'),
                          onSaved: (v) => _saved['email'] = v,
                        ),
                        const SizedBox(height: NcSpacing.lg),
                        NcSelectFormField<String>(
                          label: 'Piattaforma principale',
                          isRequired: true,
                          items: const [
                            NcSelectItem(value: 'PC', label: 'PC', icon: Icons.computer_outlined),
                            NcSelectItem(value: 'Console', label: 'Console', icon: Icons.sports_esports_outlined),
                            NcSelectItem(value: 'Cloud', label: 'Cloud gaming', icon: Icons.cloud_outlined),
                          ],
                          onSaved: (v) => _saved['platform'] = v,
                        ),
                        const SizedBox(height: NcSpacing.lg),
                        NcDateFormField(
                          label: 'Data di nascita',
                          isRequired: true,
                          firstDate: DateTime(1940),
                          lastDate: DateTime.now(),
                          validator: (d) {
                            if (d == null) return null;
                            final now = DateTime.now();
                            final adult = DateTime(d.year + 18, d.month, d.day).isBefore(now);
                            return adult ? null : 'Devi avere almeno 18 anni.';
                          },
                          onSaved: (v) => _saved['birth'] = v,
                        ),
                        const SizedBox(height: NcSpacing.lg),
                        NcCheckboxFormField(
                          label: 'Accetto i termini di servizio',
                          isRequired: true,
                          onSaved: (v) => _saved['terms'] = v,
                        ),
                        NcCheckboxFormField(
                          label: 'Voglio la newsletter',
                          description: 'Facoltativa.',
                          onSaved: (v) => _saved['newsletter'] = v,
                        ),
                        const SizedBox(height: NcSpacing.lg),
                        Wrap(
                          spacing: NcSpacing.sm,
                          runSpacing: NcSpacing.sm,
                          children: [
                            Builder(builder: (context) => NcButton(label: 'Salva profilo', icon: Icons.save_outlined, onPressed: () => _submitForm(context))),
                            NcButton(
                              label: 'Svuota',
                              variant: NcButtonVariant.secondary,
                              onPressed: () => setState(() {
                                _formSubmitted = false;
                                _formKey.currentState!.reset();
                              }),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                _gap,

                // ---------- COLORS ----------
                const NcSectionTitle(kicker: 'Tokens', title: 'Palette'),
                const _Palette(),
                _gap,

                // ---------- TYPOGRAPHY ----------
                const NcSectionTitle(kicker: 'Tokens', title: 'Tipografia'),
                NcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('HERO 56', style: nc.typography.hero),
                      Text('DISPLAY 36', style: nc.typography.display),
                      Text('TITLE — OCEAN DRIVE', style: nc.typography.title),
                      const SizedBox(height: NcSpacing.sm),
                      Text('Subtitle — Golden hour', style: nc.typography.subtitle),
                      const SizedBox(height: NcSpacing.xs),
                      Text('Body — Il sole scende dietro le palme mentre le luci si accendono sul lungomare.',
                          style: nc.typography.body),
                      const SizedBox(height: NcSpacing.sm),
                      Text('LABEL · BUTTON', style: nc.typography.label),
                      Text('Caption · 21:47', style: nc.typography.caption),
                    ],
                  ),
                ),
                _gap,

                // ---------- BUTTONS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Bottoni'),
                Wrap(
                  spacing: NcSpacing.md,
                  runSpacing: NcSpacing.md,
                  children: [
                    NcButton(label: 'Primario', onPressed: () => _toast(context)),
                    NcButton(label: 'Secondario', variant: NcButtonVariant.secondary, onPressed: () {}),
                    NcButton(label: 'Outline', variant: NcButtonVariant.outline, onPressed: () {}),
                    NcButton(label: 'Ghost', variant: NcButtonVariant.ghost, onPressed: () {}),
                    NcButton(label: 'Elimina', variant: NcButtonVariant.danger, icon: Icons.delete_outline_rounded, onPressed: () {}),
                    NcButton(label: 'Tramonto', variant: NcButtonVariant.gradient, onPressed: () {}),
                    const NcButton(label: 'Disattivo', onPressed: null),
                    NcButton(label: 'Invio', loading: true, onPressed: () {}),
                    NcButton(label: 'Small', size: NcButtonSize.small, onPressed: () {}),
                  ],
                ),
                const SizedBox(height: NcSpacing.md),
                NcButton(
                  label: 'Accetta la missione',
                  size: NcButtonSize.large,
                  expand: true,
                  icon: Icons.flag_outlined,
                  onPressed: () => _toast(context),
                ),
                _gap,

                // ---------- TEXT & BRAND ----------
                const NcSectionTitle(
                  kicker: 'Componenti',
                  title: 'Testo e marchio',
                  subtitle: 'NcBrandMark, NcDiamond, NcGradientText, NcTextToggle, NcDividerText, NcRichText, NcLink, NcOtpField.',
                ),
                NcCard(
                  accentTop: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Wrap(
                        spacing: NcSpacing.xl,
                        runSpacing: NcSpacing.md,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          NcBrandMark(label: 'Coast Missions'),
                          NcBrandMark(label: 'Kicker', size: 12, color: NcColors.oceanTeal),
                          NcDiamond(size: 14),
                        ],
                      ),
                      const SizedBox(height: NcSpacing.lg),
                      NcGradientText('TRAMONTO', style: nc.typography.display),
                      const SizedBox(height: NcSpacing.xl),
                      NcTextToggle(
                        options: const ['Telefono', 'Email'],
                        selected: _contactMode,
                        onChanged: (i) => setState(() => _contactMode = i),
                      ),
                      const SizedBox(height: NcSpacing.xl),
                      const NcDividerText('oppure'),
                      const SizedBox(height: NcSpacing.xl),
                      NcRichText(
                        [
                          const NcSpan('Continuando accetti i nostri '),
                          NcSpan.link('Termini', () => _toast(context)),
                          const NcSpan(' e la '),
                          NcSpan.link('Privacy Policy', () => _toast(context)),
                          const NcSpan('.'),
                        ],
                        textAlign: TextAlign.start,
                      ),
                      const SizedBox(height: NcSpacing.md),
                      NcLink('Torna alle app', onTap: () {}),
                      const SizedBox(height: NcSpacing.xl),
                      Text('CODICE DI CONFERMA', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                      const SizedBox(height: NcSpacing.sm),
                      NcOtpField(
                        errorText: _otp.length == 6 && _otp != '123456' ? 'Codice non valido (prova 123456).' : null,
                        onChanged: (v) => setState(() => _otp = v),
                      ),
                      if (_otp == '123456') ...[
                        const SizedBox(height: NcSpacing.sm),
                        Text('Codice corretto.', style: nc.typography.caption.copyWith(color: NcColors.palmGreen)),
                      ],
                    ],
                  ),
                ),
                _gap,

                // ---------- CARDS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Card'),
                NcCard(
                  accentTop: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Wrap(
                        spacing: NcSpacing.sm,
                        runSpacing: NcSpacing.sm,
                        children: [
                          NcBadge(label: 'Nuovo', solid: true),
                          NcBadge(label: 'Vendita', color: NcColors.oceanTeal, icon: Icons.sell_outlined),
                          NcBadge(label: '+\$500', color: NcColors.money),
                        ],
                      ),
                      const SizedBox(height: NcSpacing.lg),
                      Text('VILLA SUL LUNGOMARE', style: nc.typography.title),
                      const SizedBox(height: NcSpacing.xs),
                      Text('3 camere · piscina a sfioro · vista tramonto · garage per 4 auto.', style: nc.typography.body),
                      const SizedBox(height: NcSpacing.lg),
                      Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: NcMoneyCounter(amount: 2450000, style: nc.typography.numeric.copyWith(fontSize: 26)),
                            ),
                          ),
                          const SizedBox(width: NcSpacing.md),
                          NcButton(label: 'Acquista', size: NcButtonSize.small, onPressed: () {}),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: NcSpacing.md),
                NcCard(
                  accentTop: true,
                  accentColor: NcColors.oceanTeal,
                  child: Row(
                    children: [
                      const NcAvatar(initials: 'RK', size: 44, online: true),
                      const SizedBox(width: NcSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('RICKY', style: nc.typography.title.copyWith(fontSize: 20)),
                            Text('Contatto · online', style: nc.typography.caption),
                          ],
                        ),
                      ),
                      NcButton(label: 'Chiama', size: NcButtonSize.small, variant: NcButtonVariant.secondary, icon: Icons.call_outlined, onPressed: () {}),
                    ],
                  ),
                ),
                const SizedBox(height: NcSpacing.lg),
                Wrap(
                  spacing: NcSpacing.sm,
                  runSpacing: NcSpacing.sm,
                  children: [
                    for (final c in ['Tutti', 'Auto', 'Moto', 'Barche', 'Elicotteri'])
                      NcChip(label: c, selected: _chip == c, onTap: () => setState(() => _chip = c)),
                  ],
                ),
                _gap,

                // ---------- INPUTS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Input'),
                const NcTextField(label: 'Nome in codice', hint: 'Es. Sunset Rider', icon: Icons.badge_outlined),
                const SizedBox(height: NcSpacing.lg),
                const NcTextField(label: 'Password', hint: '••••••••', icon: Icons.lock_outline_rounded, obscure: true, helperText: 'Almeno 8 caratteri.'),
                const SizedBox(height: NcSpacing.lg),
                const NcTextField(label: 'Targa', hint: 'AB123CD', icon: Icons.directions_car_outlined, errorText: 'Targa già registrata.'),
                _gap,

                // ---------- NAVIGATION ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Navigazione', subtitle: 'NcAppBar, NcIconButton, NcTabs.'),
                NcCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      NcAppBar(
                        leading: NcIconButton(icon: Icons.arrow_back_rounded, tooltip: 'Indietro', onPressed: () {}),
                        title: 'Garage',
                        actions: [
                          NcIconButton(icon: Icons.search_rounded, tooltip: 'Cerca', onPressed: () {}),
                          NcIconButton(icon: Icons.notifications_none_rounded, tooltip: 'Notifiche', badge: true, onPressed: () {}),
                        ],
                      ),
                      NcTabs(
                        tabs: const ['Auto', 'Moto', 'Barche', 'Aerei'],
                        selected: _garageTab,
                        expand: true,
                        onChanged: (i) => setState(() => _garageTab = i),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(NcSpacing.lg),
                        child: Column(
                          children: [
                            for (final (name, price) in _garage[_garageTab])
                              NcListTile(
                                icon: const [
                                  Icons.directions_car_outlined,
                                  Icons.two_wheeler_outlined,
                                  Icons.directions_boat_outlined,
                                  Icons.flight_outlined,
                                ][_garageTab],
                                title: name,
                                subtitle: 'In garage',
                                trailing: Text(price, style: nc.typography.label.copyWith(color: NcColors.money)),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                _gap,

                // ---------- SELECTION ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Selezione', subtitle: 'NcCheckbox squadrata, NcRadio a rombo.'),
                NcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('PREFERENZE', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                      const SizedBox(height: NcSpacing.sm),
                      NcCheckbox(value: _terms, onChanged: (v) => setState(() => _terms = v), label: 'Accetto i termini di servizio'),
                      NcCheckbox(
                        value: _newsletter,
                        onChanged: (v) => setState(() => _newsletter = v),
                        label: 'Newsletter',
                        description: 'Una mail a settimana con le nuove missioni.',
                      ),
                      NcCheckbox(value: _crossplay, onChanged: (v) => setState(() => _crossplay = v), label: 'Gioco multipiattaforma'),
                      const NcCheckbox(value: false, onChanged: null, label: 'Modalità classificata (bloccata)'),
                      const SizedBox(height: NcSpacing.lg),
                      const Divider(),
                      const SizedBox(height: NcSpacing.lg),
                      Text('DIFFICOLTÀ', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                      const SizedBox(height: NcSpacing.sm),
                      for (final (value, label, desc) in const [
                        ('facile', 'Facile', 'Mira assistita, polizia distratta.'),
                        ('normale', 'Normale', "L'esperienza pensata dagli sviluppatori."),
                        ('difficile', 'Difficile', 'Niente aiuti, danni realistici.'),
                      ])
                        NcRadio<String>(
                          value: value,
                          groupValue: _difficulty,
                          onChanged: (v) => setState(() => _difficulty = v),
                          label: label,
                          description: desc,
                        ),
                    ],
                  ),
                ),
                _gap,

                // ---------- OVERLAYS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Overlay', subtitle: 'showNcConfirm, showNcDialog, showNcBottomSheet.'),
                Wrap(
                  spacing: NcSpacing.md,
                  runSpacing: NcSpacing.md,
                  children: [
                    NcButton(
                      label: 'Conferma',
                      onPressed: () async {
                        final ok = await showNcConfirm(
                          context,
                          kicker: 'Missione',
                          title: 'Accetti il lavoro?',
                          message: 'Ti incontrerai con il contatto al molo alle 22. Non potrai annullare una volta partito.',
                          confirmLabel: 'Accetta',
                        );
                        if (!context.mounted) return;
                        NcToast.show(context, app: 'Missioni', icon: Icons.flag_outlined, title: ok ? 'Missione accettata' : 'Missione rifiutata', message: ok ? 'Il punto è segnato sulla mappa.' : 'Puoi riprenderla dal telefono.');
                      },
                    ),
                    NcButton(
                      label: 'Distruttiva',
                      variant: NcButtonVariant.danger,
                      onPressed: () => showNcConfirm(
                        context,
                        title: 'Vendere la villa?',
                        message: r'Riceverai $1,960,000. L’azione non si può annullare.',
                        confirmLabel: 'Vendi',
                        destructive: true,
                      ),
                    ),
                    NcButton(
                      label: 'Bottom sheet',
                      variant: NcButtonVariant.secondary,
                      onPressed: () => showNcBottomSheet<void>(
                        context,
                        title: 'Scegli la radio',
                        builder: (ctx) => _RadioSheet(initial: 'synth'),
                      ),
                    ),
                  ],
                ),
                _gap,

                // ---------- FORMS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Moduli', subtitle: 'NcSelect e NcSearchField con suggerimenti.'),
                NcSelect<String>(
                  label: 'Piattaforma',
                  value: _platform,
                  onChanged: (v) => setState(() => _platform = v),
                  helperText: 'Serve per il gioco multipiattaforma.',
                  items: const [
                    NcSelectItem(value: 'pc', label: 'PC', icon: Icons.computer_outlined),
                    NcSelectItem(value: 'console', label: 'Console', icon: Icons.sports_esports_outlined, description: 'Ultima generazione'),
                    NcSelectItem(value: 'cloud', label: 'Cloud gaming', icon: Icons.cloud_outlined),
                    NcSelectItem(value: 'mobile', label: 'Mobile', icon: Icons.phone_iphone_rounded, description: 'Solo app di supporto'),
                  ],
                ),
                const SizedBox(height: NcSpacing.lg),
                NcSelect<String>(
                  label: 'Lingua',
                  value: _language,
                  hint: 'Scegli una lingua',
                  errorText: _language == null ? 'Campo obbligatorio.' : null,
                  onChanged: (v) => setState(() => _language = v),
                  items: const [
                    NcSelectItem(value: 'it', label: 'Italiano'),
                    NcSelectItem(value: 'en', label: 'English'),
                    NcSelectItem(value: 'es', label: 'Español'),
                  ],
                ),
                const SizedBox(height: NcSpacing.lg),
                const NcSelect<String>(label: 'Server (bloccato)', value: 'eu', onChanged: null, items: [NcSelectItem(value: 'eu', label: 'Europa')]),
                const SizedBox(height: NcSpacing.xl),
                Text('CONTATTI', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                const SizedBox(height: NcSpacing.sm),
                NcSearchField(
                  hint: 'Cerca un contatto…',
                  suggestions: _contacts,
                  onChanged: (v) => setState(() => _search = v),
                  onSuggestionSelected: (v) => setState(() => _search = v),
                ),
                const SizedBox(height: NcSpacing.sm),
                Text(
                  _search.isEmpty ? 'Prova a scrivere "ri" o "co".' : 'Ricerca: "$_search"',
                  style: nc.typography.caption,
                ),
                _gap,

                // ---------- FEEDBACK ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Feedback', subtitle: 'NcAlert, NcProgressBar, NcSpinner.'),
                for (final (type, title, message, action) in const [
                  (NcAlertType.info, 'Aggiornamento', 'È disponibile la versione 1.4 con tre nuove missioni.', 'Scarica'),
                  (NcAlertType.success, 'Pagamento ricevuto', r'Hai ricevuto $25,000 da Marisol.', null),
                  (NcAlertType.warning, 'Livello di allerta alto', 'Evita le strade principali per i prossimi minuti.', null),
                  (NcAlertType.danger, 'Connessione persa', 'Impossibile raggiungere il server di gioco.', 'Riprova'),
                ])
                  if (!_hiddenAlerts.contains(type))
                    Padding(
                      padding: const EdgeInsets.only(bottom: NcSpacing.sm),
                      child: NcAlert(
                        type: type,
                        title: title,
                        message: message,
                        actionLabel: action,
                        onAction: action == null ? null : () {},
                        onClose: () => setState(() => _hiddenAlerts.add(type)),
                      ),
                    ),
                if (_hiddenAlerts.isNotEmpty)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: NcLink('Mostra di nuovo gli avvisi chiusi', underline: true, onTap: () => setState(_hiddenAlerts.clear)),
                  ),
                const SizedBox(height: NcSpacing.xl),
                NcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      NcProgressBar(label: 'Download aggiornamento', value: _download),
                      const SizedBox(height: NcSpacing.md),
                      Row(
                        children: [
                          NcButton(
                            label: '+10%',
                            size: NcButtonSize.small,
                            variant: NcButtonVariant.secondary,
                            onPressed: _download >= 1 ? null : () => setState(() => _download = (_download + 0.1).clamp(0, 1)),
                          ),
                          const SizedBox(width: NcSpacing.sm),
                          NcButton(label: 'Azzera', size: NcButtonSize.small, variant: NcButtonVariant.ghost, onPressed: () => setState(() => _download = 0)),
                        ],
                      ),
                      const SizedBox(height: NcSpacing.xl),
                      const NcProgressBar(label: 'Connessione al server'),
                      const SizedBox(height: NcSpacing.xl),
                      Row(
                        children: [
                          const NcSpinner(),
                          const SizedBox(width: NcSpacing.md),
                          Expanded(child: Text('Caricamento della partita…', style: nc.typography.body)),
                        ],
                      ),
                    ],
                  ),
                ),
                _gap,

                // ---------- LOADING & EMPTY ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Caricamento e vuoto', subtitle: 'NcSkeleton, NcSkeletonTile, NcEmptyState.'),
                NcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('CONTATTI RECENTI', style: nc.typography.title.copyWith(fontSize: 20))),
                          NcButton(
                            label: 'Ricarica',
                            size: NcButtonSize.small,
                            variant: NcButtonVariant.secondary,
                            icon: Icons.refresh_rounded,
                            onPressed: _loadingContacts ? null : _reloadContacts,
                          ),
                        ],
                      ),
                      const SizedBox(height: NcSpacing.md),
                      if (_loadingContacts)
                        for (var i = 0; i < 3; i++) const NcSkeletonTile()
                      else
                        for (final (name, status) in const [('Ricky', 'Online'), ('Marisol', 'Ultimo accesso 2 h fa'), ('Dex', 'In missione')])
                          NcListTile(
                            icon: Icons.person_outline_rounded,
                            title: name,
                            subtitle: status,
                            trailing: NcIconButton(icon: Icons.call_outlined, tooltip: 'Chiama $name', onPressed: () {}),
                          ),
                    ],
                  ),
                ),
                const SizedBox(height: NcSpacing.md),
                NcCard(
                  child: NcEmptyState(
                    title: 'Garage vuoto',
                    message: 'Non hai ancora nessun veicolo. Visita una concessionaria o completa una missione per ottenerne uno.',
                    actionLabel: 'Trova veicoli',
                    onAction: () => _toast(context),
                  ),
                ),
                _gap,

                // ---------- ADVANCED INPUTS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Input avanzati', subtitle: 'NcSlider, NcStepper, NcSegmented, NcDateField, NcCalendar.'),
                NcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      NcSlider(label: 'Volume radio', value: _volume, divisions: 10, onChanged: (v) => setState(() => _volume = v)),
                      const SizedBox(height: NcSpacing.lg),
                      NcSlider(
                        label: 'Sensibilità mira',
                        value: _sensitivity,
                        min: 1,
                        max: 10,
                        valueLabel: (v) => v.toStringAsFixed(1),
                        onChanged: (v) => setState(() => _sensitivity = v),
                      ),
                      const SizedBox(height: NcSpacing.lg),
                      const NcSlider(label: 'Luminosità (bloccata)', value: 0.5, onChanged: null),
                      const SizedBox(height: NcSpacing.xl),
                      Wrap(
                        spacing: NcSpacing.xl,
                        runSpacing: NcSpacing.lg,
                        crossAxisAlignment: WrapCrossAlignment.end,
                        children: [
                          NcStepper(label: 'Caricatori', value: _ammo, min: 0, max: 10, onChanged: (v) => setState(() => _ammo = v)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('TOTALE', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                              const SizedBox(height: NcSpacing.sm),
                              SizedBox(height: 44, child: Row(mainAxisSize: MainAxisSize.min, children: [NcMoneyCounter(amount: _ammo * 250, style: nc.typography.numeric.copyWith(fontSize: 28))])),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: NcSpacing.xl),
                      Text('PERIODO', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                      const SizedBox(height: NcSpacing.sm),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: NcSegmented<String>(
                          value: _period,
                          onChanged: (v) => setState(() => _period = v),
                          segments: const [('day', 'Giorno'), ('week', 'Settimana'), ('month', 'Mese')],
                        ),
                      ),
                      const SizedBox(height: NcSpacing.md),
                      NcSegmented<String>(
                        expand: true,
                        value: _view,
                        onChanged: (v) => setState(() => _view = v),
                        segments: const [('map', 'Mappa'), ('list', 'Elenco'), ('stats', 'Statistiche'), ('log', 'Diario')],
                      ),
                      const SizedBox(height: NcSpacing.xl),
                      NcDateField(
                        label: 'Data di nascita',
                        value: _birthDate,
                        firstDate: DateTime(1940),
                        lastDate: DateTime.now(),
                        helperText: 'Serve per verificare la maggiore età.',
                        onChanged: (d) => setState(() => _birthDate = d),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: NcSpacing.md),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 380),
                    child: NcCard(
                      accentTop: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          NcCalendar(
                            selected: _meetingDay,
                            firstDate: DateTime.now().subtract(const Duration(days: 1)),
                            onChanged: (d) => setState(() => _meetingDay = d),
                          ),
                          const SizedBox(height: NcSpacing.md),
                          Text(
                            _meetingDay == null ? 'Nessuna data scelta' : 'Incontro al molo: ${ncFormatDate(_meetingDay!)}',
                            textAlign: TextAlign.center,
                            style: nc.typography.caption.copyWith(color: NcColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                _gap,

                // ---------- DESKTOP LAYOUT ----------
                const NcSectionTitle(
                  kicker: 'Componenti',
                  title: 'Layout desktop',
                  subtitle: 'NcSideNav (riducibile), NcBreadcrumbs, NcPagination.',
                ),
                NcCard(
                  padding: EdgeInsets.zero,
                  child: SizedBox(
                    height: 500,
                    child: LayoutBuilder(builder: (context, box) {
                      // Sotto i 640px il menu resta ridotto per lasciare spazio al contenuto.
                      final wide = box.maxWidth >= 640;
                      final navExpanded = wide && _navExpanded;
                      return Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        NcSideNav(
                          expanded: navExpanded,
                          onToggleExpanded: wide ? () => setState(() => _navExpanded = !_navExpanded) : null,
                          selectedIndex: _navIndex,
                          onSelected: (i) => setState(() {
                            _navIndex = i;
                            _page = 1;
                          }),
                          header: const NcBrandMark(label: 'Coast', size: 13),
                          items: const [
                            NcSideNavItem(icon: Icons.map_outlined, label: 'Mappa', section: 'Gioco'),
                            NcSideNavItem(icon: Icons.flag_outlined, label: 'Missioni', badge: '3'),
                            NcSideNavItem(icon: Icons.directions_car_outlined, label: 'Garage'),
                            NcSideNavItem(icon: Icons.home_work_outlined, label: 'Proprietà'),
                            NcSideNavItem(icon: Icons.account_balance_outlined, label: 'Banca', section: 'Conto'),
                            NcSideNavItem(icon: Icons.settings_outlined, label: 'Impostazioni'),
                          ],
                          footer: Row(
                            children: [
                              const NcAvatar(initials: 'NC', size: 36, online: true),
                              if (navExpanded) ...[
                                const SizedBox(width: NcSpacing.md),
                                Expanded(child: Text('Sunset Rider', overflow: TextOverflow.ellipsis, style: nc.typography.subtitle)),
                              ],
                            ],
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(NcSpacing.lg),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                NcBreadcrumbs(items: [
                                  NcBreadcrumb('Home', icon: Icons.home_outlined, onTap: () => setState(() => _navIndex = 0)),
                                  NcBreadcrumb('Gioco', onTap: () => setState(() => _navIndex = 0)),
                                  NcBreadcrumb(const ['Mappa', 'Missioni', 'Garage', 'Proprietà', 'Banca', 'Impostazioni'][_navIndex]),
                                ]),
                                const SizedBox(height: NcSpacing.md),
                                Text(
                                  const ['MAPPA', 'MISSIONI', 'GARAGE', 'PROPRIETÀ', 'BANCA', 'IMPOSTAZIONI'][_navIndex],
                                  style: nc.typography.display.copyWith(fontSize: 30),
                                ),
                                const SizedBox(height: NcSpacing.md),
                                Expanded(
                                  child: ListView(
                                    children: [
                                      for (var i = 0; i < 4; i++)
                                        NcListTile(
                                          icon: Icons.flag_outlined,
                                          title: 'Missione ${(_page - 1) * 4 + i + 1}',
                                          subtitle: 'Pagina $_page',
                                        ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: NcSpacing.sm),
                                LayoutBuilder(
                                  builder: (context, box) => Center(
                                    child: NcPagination(
                                      page: _page,
                                      totalPages: 12,
                                      compact: box.maxWidth < 420,
                                      onChanged: (p) => setState(() => _page = p),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                    }),
                  ),
                ),
                _gap,

                // ---------- CAROUSEL ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Carosello', subtitle: 'NcCarousel: frecce, rombi, scorrimento automatico (si ferma con il mouse sopra).'),
                NcCarousel(
                  height: 240,
                  autoPlay: const Duration(seconds: 4),
                  onPageChanged: (i) => setState(() => _slide = i),
                  children: [
                    for (final (title, sub, bg) in [
                      ('Villa sul lungomare', 'Proprietà · \$2.45M', const NcSunsetBackground(horizon: 0.72) as Widget),
                      ('Motoscafo Coral', 'Barche · \$310K', const _MediaBg(gradient: NcGradients.ocean, icon: Icons.directions_boat_filled_outlined)),
                      ('Distretto delle luci', 'Luogo · aperto fino all\'alba', const _MediaBg(gradient: NcGradients.nightDrive, icon: Icons.nightlife_outlined)),
                      ('Coupé Sunset GT', 'Auto · \$185K', const _MediaBg(gradient: NcGradients.sunset, icon: Icons.directions_car_filled_outlined)),
                    ])
                      NcMediaCard(title: title, subtitle: sub, background: bg, aspectRatio: 100),
                  ],
                ),
                const SizedBox(height: NcSpacing.sm),
                Center(child: Text('Slide ${_slide + 1} di 4', style: nc.typography.caption)),
                const SizedBox(height: NcSpacing.lg),
                NcCarousel(
                  height: 120,
                  viewportFraction: 0.42,
                  loop: false,
                  showArrows: false,
                  children: [
                    for (var i = 0; i < 6; i++)
                      Container(
                        color: nc.raised,
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(const [Icons.two_wheeler, Icons.directions_car, Icons.directions_boat, Icons.flight, Icons.pedal_bike, Icons.local_shipping][i], color: nc.primary, size: 32),
                            const SizedBox(height: NcSpacing.sm),
                            Text(const ['MOTO', 'AUTO', 'BARCHE', 'AEREI', 'BICI', 'CAMION'][i], style: nc.typography.label),
                          ],
                        ),
                      ),
                  ],
                ),
                _gap,

                // ---------- RATING, UPLOAD, TAGS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Altri input', subtitle: 'NcRatingInput, NcImageUpload, NcTagInput.'),
                NcCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('VALUTA LA MISSIONE', style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
                      const SizedBox(height: NcSpacing.sm),
                      Row(
                        children: [
                          NcRatingInput(value: _rating, label: 'Valutazione', onChanged: (v) => setState(() => _rating = v)),
                          const SizedBox(width: NcSpacing.md),
                          Text(
                            _rating == 0 ? 'Nessun voto' : const ['', 'Pessima', 'Così così', 'Buona', 'Ottima', 'Leggendaria'][_rating],
                            style: nc.typography.label.copyWith(fontSize: 15, color: _rating == 0 ? NcColors.textFaint : nc.accent),
                          ),
                        ],
                      ),
                      const SizedBox(height: NcSpacing.md),
                      Row(
                        children: [
                          const NcRatingInput(value: 3, onChanged: null, size: 18),
                          const SizedBox(width: NcSpacing.sm),
                          Expanded(child: Text('Media dei giocatori (sola lettura)', style: nc.typography.caption)),
                        ],
                      ),
                      const SizedBox(height: NcSpacing.xl),
                      NcImageUpload(
                        label: 'Foto del veicolo',
                        images: _images,
                        maxImages: 4,
                        uploadProgress: _uploadProgress,
                        onAdd: _uploadProgress == null ? _fakeUpload : null,
                        onRemove: (i) => setState(() => _images.removeAt(i)),
                      ),
                      const SizedBox(height: NcSpacing.xl),
                      NcTagInput(
                        label: 'Tag della missione',
                        tags: _tags,
                        maxTags: 6,
                        helperText: 'Invio o virgola per aggiungere, Backspace per togliere l\'ultimo.',
                        suggestions: const ['Furtivo', 'Inseguimento', 'Acqua', 'Aereo', 'Squadra', 'Veloce', 'Notturno', 'Spiaggia'],
                        onChanged: (t) => setState(() => _tags = t),
                      ),
                    ],
                  ),
                ),
                _gap,

                // ---------- STATS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Statistiche', subtitle: 'NcStatTile, NcTable, NcLeaderboard.'),
                GridView(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 260,
                    mainAxisExtent: 140,
                    mainAxisSpacing: NcSpacing.md,
                    crossAxisSpacing: NcSpacing.md,
                  ),
                  children: const [
                    NcStatTile(label: 'Patrimonio', value: r'$2.6M', delta: 12, caption: 'questa settimana', icon: Icons.account_balance_wallet_outlined, valueColor: NcColors.money),
                    NcStatTile(label: 'Missioni', value: '47', delta: 3, deltaSuffix: '', caption: 'nuove', icon: Icons.flag_outlined),
                    NcStatTile(label: 'Tempo di gioco', value: '128h', delta: -8.5, caption: 'vs mese scorso', icon: Icons.schedule_outlined),
                    NcStatTile(label: 'Allerta media', value: '1.8', delta: -20, invertDelta: true, caption: 'più tranquillo', icon: Icons.star_outline_rounded),
                  ],
                ),
                const SizedBox(height: NcSpacing.md),
                NcTable(
                  columns: const [
                    NcTableColumn('Data', width: 64),
                    NcTableColumn('Movimento', flex: 3),
                    NcTableColumn('Importo', flex: 2, numeric: true),
                  ],
                  rows: [
                    ['12/11', 'Vendita Pickup Everglade', _amount(42000)],
                    ['11/11', 'Ricompensa missione "Molo"', _amount(25000)],
                    ['10/11', 'Riparazioni garage', _amount(-3200)],
                    ['09/11', 'Affitto villa', _amount(-12500)],
                  ],
                  onRowTap: (i) => NcToast.show(context, app: 'Banca', icon: Icons.receipt_long_outlined, title: 'Dettaglio movimento', message: 'Riga ${i + 1} della tabella.'),
                ),
                const SizedBox(height: NcSpacing.md),
                NcLeaderboard(
                  title: 'Classifica settimanale',
                  rows: [
                    const NcLeaderboardRow(rank: 1, name: 'Marisol', subtitle: '23 missioni', score: r'$3.2M', trend: 1),
                    const NcLeaderboardRow(rank: 2, name: 'Captain Ray', subtitle: '19 missioni', score: r'$2.9M', trend: -1),
                    const NcLeaderboardRow(rank: 3, name: 'Dex', subtitle: '18 missioni', score: r'$2.7M'),
                    NcLeaderboardRow(rank: 4, name: 'Sunset Rider', initials: 'NC', subtitle: '17 missioni', score: r'$2.6M', isMe: true, trend: 3, onTap: () {}),
                    const NcLeaderboardRow(rank: 5, name: 'Nina Coral', subtitle: '15 missioni', score: r'$2.1M', trend: -2),
                  ],
                ),
                _gap,

                // ---------- CONTENT ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Contenuti', subtitle: 'NcMediaCard, NcAccordion.'),
                GridView.extent(
                  maxCrossAxisExtent: 420,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: NcSpacing.md,
                  crossAxisSpacing: NcSpacing.md,
                  childAspectRatio: 16 / 10,
                  children: [
                    NcMediaCard(
                      kicker: 'Proprietà',
                      title: 'Villa sul lungomare',
                      subtitle: '3 camere · piscina · vista tramonto',
                      background: const NcSunsetBackground(horizon: 0.72),
                      badges: const [NcBadge(label: 'Nuovo', solid: true)],
                      trailing: Text(r'$2.45M', style: nc.typography.title.copyWith(fontSize: 22, color: NcColors.money)),
                      accentTop: true,
                      onTap: () {},
                    ),
                    NcMediaCard(
                      kicker: 'Barche',
                      title: 'Motoscafo Coral',
                      subtitle: 'Velocità max 92 nodi',
                      background: const _MediaBg(gradient: NcGradients.ocean, icon: Icons.directions_boat_filled_outlined),
                      badges: const [NcBadge(label: 'Vendita', color: NcColors.oceanTeal, solid: true)],
                      trailing: Text(r'$310K', style: nc.typography.title.copyWith(fontSize: 22, color: NcColors.money)),
                      onTap: () {},
                    ),
                    NcMediaCard(
                      kicker: 'Luogo',
                      title: 'Distretto delle luci',
                      subtitle: 'Locali aperti fino all\'alba',
                      background: const _MediaBg(gradient: NcGradients.nightDrive, icon: Icons.nightlife_outlined),
                      onTap: () {},
                    ),
                  ],
                ),
                const SizedBox(height: NcSpacing.md),
                const NcAccordion(
                  initiallyOpen: {0},
                  items: [
                    NcAccordionItem(
                      icon: Icons.help_outline_rounded,
                      title: 'Come guadagno soldi?',
                      body: 'Completa missioni, vendi veicoli e investi in proprietà. Le missioni secondarie pagano meno ma non alzano il livello di allerta.',
                    ),
                    NcAccordionItem(
                      icon: Icons.directions_car_outlined,
                      title: 'Quanti veicoli posso avere?',
                      body: 'Dipende dai garage che possiedi: ogni proprietà con garage aggiunge da 2 a 10 posti.',
                    ),
                    NcAccordionItem(
                      icon: Icons.groups_outlined,
                      title: 'Posso giocare con gli amici?',
                      body: 'Sì: invitali dal telefono in gioco. La modalità multipiattaforma si attiva nelle impostazioni.',
                    ),
                  ],
                ),
                _gap,

                // ---------- MISSION ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Missione', subtitle: 'NcTimeline, NcChecklist.'),
                LayoutBuilder(
                  builder: (context, box) {
                    final timeline = NcCard(
                      accentTop: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text('IL COLPO AL MOLO', style: nc.typography.title.copyWith(fontSize: 20)),
                          const SizedBox(height: NcSpacing.lg),
                          const NcTimeline(steps: [
                            NcTimelineStep(title: 'Incontra Ricky', description: 'Al bar sulla spiaggia.', time: '21:40', status: NcStepStatus.done),
                            NcTimelineStep(title: 'Recupera l\'auto', description: 'Coupé nel parcheggio sud.', time: '21:55', status: NcStepStatus.done),
                            NcTimelineStep(title: 'Raggiungi il molo', description: 'Prima che arrivi la barca.', status: NcStepStatus.active),
                            NcTimelineStep(title: 'Carica il bottino', description: 'Quattro casse.'),
                            NcTimelineStep(title: 'Fuga', description: 'Perdi la polizia oltre il ponte.'),
                          ]),
                        ],
                      ),
                    );
                    final checklist = NcCard(
                      child: NcChecklist(
                        title: 'Obiettivi',
                        onToggle: (i) => setState(() => _objectives[i] = !_objectives[i]),
                        items: [
                          NcChecklistItem(label: 'Arriva al molo', done: _objectives[0]),
                          NcChecklistItem(label: 'Non farti vedere', done: _objectives[1]),
                          NcChecklistItem(label: 'Carica le casse', done: _objectives[2], detail: '2/4'),
                          NcChecklistItem(label: 'Fuggi senza stelle', done: _objectives[3]),
                          NcChecklistItem(label: 'Finisci in meno di 5 minuti', done: _objectives[4], optional: true, detail: r'+$5,000'),
                        ],
                      ),
                    );
                    if (box.maxWidth < 700) {
                      return Column(children: [timeline, const SizedBox(height: NcSpacing.md), checklist]);
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: timeline),
                        const SizedBox(width: NcSpacing.md),
                        Expanded(child: checklist),
                      ],
                    );
                  },
                ),
                _gap,

                // ---------- TOOLTIP & MENU ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Tooltip e menu', subtitle: 'NcTooltip, NcPopoverMenu. Passa il mouse sulle icone, tocca i tre puntini.'),
                NcCard(
                  child: Row(
                    children: [
                      const NcAvatar(initials: 'RK', size: 44, online: true),
                      const SizedBox(width: NcSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('RICKY', style: nc.typography.title.copyWith(fontSize: 20)),
                            Text('Contatto · online', style: nc.typography.caption),
                          ],
                        ),
                      ),
                      NcTooltip(message: 'Chiama', child: NcIconButton(icon: Icons.call_outlined, onPressed: () {})),
                      NcTooltip(message: 'Invia messaggio', child: NcIconButton(icon: Icons.chat_bubble_outline_rounded, onPressed: () {})),
                      NcPopoverMenu(
                        anchor: NcIconButton(icon: Icons.more_vert_rounded, onPressed: () {}),
                        items: [
                          NcMenuItem(label: 'Segna sulla mappa', icon: Icons.place_outlined, onTap: () => _menuToast(context, 'Posizione segnata')),
                          NcMenuItem(label: 'Condividi contatto', icon: Icons.share_outlined, onTap: () => _menuToast(context, 'Contatto condiviso')),
                          NcMenuItem(label: 'Silenzia', icon: Icons.notifications_off_outlined, onTap: () => _menuToast(context, 'Ricky silenziato')),
                          NcMenuItem(label: 'Blocca', icon: Icons.block_rounded, destructive: true, onTap: () => _menuToast(context, 'Ricky bloccato')),
                        ],
                      ),
                    ],
                  ),
                ),
                _gap,

                // ---------- HUD ----------
                NcSectionTitle(kicker: 'Componenti', title: 'HUD', trailing: NcHeatLevel(level: _heat)),
                NcCard(
                  child: Column(
                    children: [
                      NcStatBar(label: 'Salute', value: _health, color: NcColors.palmGreen),
                      const SizedBox(height: NcSpacing.lg),
                      const NcStatBar(label: 'Armatura', value: 0.45, color: NcColors.oceanTeal),
                      const SizedBox(height: NcSpacing.lg),
                      const NcStatBar(label: 'Stamina', value: 0.7, color: NcColors.gold, segments: 20, height: 5),
                      const SizedBox(height: NcSpacing.xl),
                      Wrap(
                        spacing: NcSpacing.sm,
                        runSpacing: NcSpacing.sm,
                        alignment: WrapAlignment.center,
                        children: [
                          NcButton(label: 'Allerta +', size: NcButtonSize.small, onPressed: () => setState(() => _heat = (_heat + 1).clamp(0, 5))),
                          NcButton(
                            label: 'Allerta −',
                            size: NcButtonSize.small,
                            variant: NcButtonVariant.secondary,
                            onPressed: () => setState(() => _heat = (_heat - 1).clamp(0, 5)),
                          ),
                          NcButton(
                            label: 'Danno',
                            size: NcButtonSize.small,
                            variant: NcButtonVariant.danger,
                            onPressed: () => setState(() => _health = (_health - 0.15).clamp(0, 1)),
                          ),
                          NcButton(
                            label: '+\$10K',
                            size: NcButtonSize.small,
                            variant: NcButtonVariant.outline,
                            onPressed: () => setState(() {
                              _cash += 10000;
                              _health = 1;
                            }),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                _gap,

                // ---------- NOTIFICATIONS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Notifiche'),
                const NcNotification(app: 'Messaggi', title: 'Ricky', message: 'Ci vediamo al molo alle 22. Porta la macchina veloce.', time: '2 min'),
                const SizedBox(height: NcSpacing.md),
                const NcNotification(
                  app: 'Banca',
                  title: 'Bonifico ricevuto',
                  message: r'+$25,000 accreditati sul tuo conto.',
                  icon: Icons.account_balance_outlined,
                  color: NcColors.money,
                ),
                const SizedBox(height: NcSpacing.md),
                NcButton(label: 'Mostra toast', variant: NcButtonVariant.secondary, icon: Icons.notifications_none_rounded, onPressed: () => _toast(context)),
                _gap,

                // ---------- CONTROLS ----------
                const NcSectionTitle(kicker: 'Componenti', title: 'Controlli'),
                NcCard(
                  padding: const EdgeInsets.symmetric(horizontal: NcSpacing.md, vertical: NcSpacing.xs),
                  child: Column(
                    children: [
                      NcListTile(
                        icon: Icons.notifications_none_rounded,
                        title: 'Notifiche',
                        subtitle: 'Messaggi e chiamate',
                        trailing: NcSwitch(value: _notifications, onChanged: (v) => setState(() => _notifications = v)),
                      ),
                      const Divider(),
                      NcListTile(
                        icon: Icons.radio_outlined,
                        iconColor: NcColors.oceanTeal,
                        title: 'Radio in auto',
                        subtitle: 'Synthwave FM 88.8',
                        trailing: NcSwitch(value: _radio, onChanged: (v) => setState(() => _radio = v)),
                      ),
                      const Divider(),
                      const NcListTile(
                        icon: Icons.people_outline_rounded,
                        iconColor: NcColors.gold,
                        title: 'Contatti',
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            NcAvatar(initials: 'RK', size: 32, online: true),
                            SizedBox(width: NcSpacing.sm),
                            NcAvatar(initials: 'JS', size: 32),
                            SizedBox(width: NcSpacing.sm),
                            NcAvatar(initials: 'MV', size: 32, shape: NcAvatarShape.circle),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _amount(int v) => Text(
        '${v < 0 ? '−' : '+'}\$${NcMoneyCounter.format(v.abs())}',
        style: context.nc.typography.label.copyWith(
          fontSize: 15,
          letterSpacing: 0.4,
          color: v < 0 ? NcColors.danger : NcColors.money,
        ),
      );

  void _menuToast(BuildContext context, String title) =>
      NcToast.show(context, app: 'Contatti', icon: Icons.person_outline_rounded, title: title, message: 'Azione dal menu contestuale.');

  void _toast(BuildContext context) => NcToast.show(
        context,
        app: 'Messaggi',
        title: 'Nuova missione',
        message: 'Raggiungi il punto segnato sulla mappa prima del tramonto.',
        icon: Icons.flag_outlined,
      );
}

/// Sfondo per le media card della demo: gradiente + grande icona sbiadita.
class _MediaBg extends StatelessWidget {
  const _MediaBg({required this.gradient, required this.icon});

  final Gradient gradient;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Align(
        alignment: const Alignment(0.7, -0.4),
        child: Icon(icon, size: 120, color: Colors.white.withValues(alpha: 0.18)),
      ),
    );
  }
}

class _RadioSheet extends StatefulWidget {
  const _RadioSheet({required this.initial});
  final String initial;

  @override
  State<_RadioSheet> createState() => _RadioSheetState();
}

class _RadioSheetState extends State<_RadioSheet> {
  late String _station = widget.initial;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (id, name, desc) in const [
          ('synth', 'Synthwave FM 88.8', 'Retrowave e outrun'),
          ('latin', 'Radio Calle Ocho', 'Reggaeton e salsa'),
          ('talk', 'Coast Talk 101', 'Notizie e chiacchiere'),
          ('off', 'Spenta', null),
        ])
          NcRadio<String>(
            value: id,
            groupValue: _station,
            onChanged: (v) => setState(() => _station = v),
            label: name,
            description: desc,
          ),
        const SizedBox(height: NcSpacing.xl),
        NcButton(label: 'Fatto', expand: true, onPressed: () => Navigator.of(context).pop()),
      ],
    );
  }
}

class _Palette extends StatelessWidget {
  const _Palette();

  static const _swatches = <(String, Color)>[
    ('Night', NcColors.night),
    ('Dusk', NcColors.dusk),
    ('Panel', NcColors.panel),
    ('Line', NcColors.line),
    ('Rose', NcColors.rose),
    ('Rose Deep', NcColors.roseDeep),
    ('Gold', NcColors.gold),
    ('Text', NcColors.text),
    ('Ocean Teal', NcColors.oceanTeal),
    ('Palm Green', NcColors.palmGreen),
    ('Sunset', NcColors.sunsetOrange),
    ('Danger', NcColors.danger),
  ];

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return GridView.extent(
      maxCrossAxisExtent: 120,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: NcSpacing.md,
      crossAxisSpacing: NcSpacing.sm,
      childAspectRatio: 0.85,
      children: [
        for (final (name, color) in _swatches)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: NcRadii.smAll,
                    border: Border.all(color: nc.line),
                  ),
                ),
              ),
              const SizedBox(height: NcSpacing.xs),
              Text(name.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis, style: nc.typography.label.copyWith(fontSize: 12, color: NcColors.textMuted)),
            ],
          ),
      ],
    );
  }
}
