// Genera la documentazione dei widget in doc/.
//
// Uso (dalla cartella neon_coast_ui):
//   dart run tool/docgen/bin/docgen.dart            -> scrive doc/
//   dart run tool/docgen/bin/docgen.dart --check    -> elenca i parametri senza descrizione
//
// Le tabelle dei parametri vengono lette dal codice (lib/src/**), quindi
// restano allineate. Esempi, note e categorie vengono da doc_src/widgets.md.

import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';

// ---------------------------------------------------------------------------
// Modello
// ---------------------------------------------------------------------------

class Param {
  Param(this.name, this.type, this.required, this.defaultValue, this.doc, this.named);
  final String name;
  final String type;
  final bool required;
  final String? defaultValue;
  String doc;
  final bool named;

  /// Da dove viene la descrizione: 'code' (commento nel codice) o 'common' (elenco ricorrente).
  String docSource = '';
}

class Symbol {
  Symbol(this.name, this.kind, this.file, this.doc);
  final String name;

  /// widget | class | function | static
  final String kind;
  final String file;
  final String doc;

  /// Costruttori (nome -> parametri); per le funzioni un solo elemento ''.
  final Map<String, List<Param>> signatures = {};
}

// ---------------------------------------------------------------------------
// Lettura del codice
// ---------------------------------------------------------------------------

String docOf(Comment? c) {
  if (c == null) return '';
  final lines = c.tokens.map((t) => t.lexeme.replaceFirst(RegExp(r'^///\s?'), '')).toList();
  // I riferimenti dartdoc [Nome] diventano `Nome` in Markdown.
  return lines.join('\n').trim().replaceAllMapped(RegExp(r'\[([A-Za-z_][\w.]*)\](?!\()'), (m) => '`${m[1]}`');
}

/// Prima frase (fino al primo punto seguito da spazio o fine riga).
String firstSentence(String doc) {
  final flat = doc.split(RegExp(r'\n\s*\n')).first.replaceAll('\n', ' ').trim();
  final m = RegExp(r'^.*?\.(?=\s|$)').firstMatch(flat);
  return (m?.group(0) ?? flat).trim();
}

/// Descrizioni per i parametri ricorrenti, usate se il codice non ne ha.
const commonDocs = <String, String>{
  'child': 'Contenuto.',
  'label': 'Testo dell\'etichetta.',
  'hint': 'Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto.',
  'helperText': 'Testo d\'aiuto sotto il controllo.',
  'errorText': 'Messaggio d\'errore: se presente il controllo diventa rosso.',
  'onChanged': 'Chiamato quando l\'utente cambia il valore. `null` = disabilitato.',
  'onTap': 'Chiamato al tocco.',
  'onPressed': 'Chiamato alla pressione. `null` = disabilitato.',
  'value': 'Valore corrente.',
  'icon': 'Icona.',
  'title': 'Titolo.',
  'subtitle': 'Sottotitolo.',
  'message': 'Testo del messaggio.',
  'description': 'Testo secondario sotto l\'etichetta.',
  'items': 'Voci da mostrare.',
  'controller': 'Controller del testo, se vuoi leggerlo o modificarlo da fuori.',
  'initialValue': 'Valore iniziale (e valore ripristinato da `reset`).',
  'onSaved': 'Chiamato da `FormState.save()` con il valore corrente.',
  'autovalidateMode': 'Quando validare automaticamente (vedi `AutovalidateMode`).',
  'validator': 'Restituisce un messaggio d\'errore o `null` se il valore è valido.',
  'isRequired': 'Se `true` il campo vuoto è un errore; il messaggio è `NcStrings.requiredField`.',
  'keyboardType': 'Tipo di tastiera su mobile.',
  'obscure': 'Nasconde il testo (password).',
  'onSubmitted': 'Chiamato quando l\'utente conferma con Invio.',
  'autofocus': 'Prende il focus appena compare.',
  'size': 'Dimensione in pixel logici.',
  'color': 'Colore principale; default dal tema.',
  'padding': 'Spazio interno.',
  'tooltip': 'Testo mostrato al passaggio del mouse e letto dagli screen reader.',
  'image': 'Immagine (asset, rete, memoria…).',
  'initials': 'Iniziali mostrate se non c\'è un\'immagine.',
  'min': 'Valore minimo.',
  'max': 'Valore massimo.',
  'context': '`BuildContext` da cui aprire l\'overlay.',
  'builder': 'Costruisce il contenuto.',
  'firstDate': 'Prima data selezionabile.',
  'lastDate': 'Ultima data selezionabile.',
  'selected': 'Indice o valore selezionato.',
  'expand': 'Occupa tutta la larghezza disponibile.',
  'style': 'Stile del testo; default dal tema.',
  'textAlign': 'Allineamento del testo.',
  'trailing': 'Widget a destra.',
  'leading': 'Widget a sinistra.',
  'onClose': 'Se presente mostra la X; chiamato alla chiusura.',
  'actionLabel': 'Testo del bottone d\'azione.',
  'onAction': 'Chiamato premendo il bottone d\'azione.',
  'duration': 'Durata.',
  'confirmLabel': 'Testo del bottone di conferma. Default `NcStrings.confirm`.',
  'cancelLabel': 'Testo del bottone di annullamento. Default `NcStrings.cancel`.',
  'names': 'Nomi di mesi e giorni. Default da `NcStrings`.',
  'format': 'Converte il valore in testo.',
  'text': 'Testo.',
  'gradient': 'Gradiente; default quello del tema.',
  'kicker': 'Etichetta piccola sopra il titolo.',
  'online': 'Mostra il pallino verde "online".',
  'time': 'Ora mostrata in alto a destra. Default `NcStrings.notificationNow`.',
  'app': 'Nome dell\'app mittente. Default `NcStrings.notificationApp`.',
  'width': 'Larghezza.',
  'height': 'Altezza.',
  'level': 'Livello attuale.',
  'amount': 'Importo.',
  'currency': 'Simbolo della valuta.',
  'segments': 'Numero di segmenti.',
  'steps': 'Passi da mostrare.',
  'tags': 'Tag correnti.',
  'images': 'Immagini già caricate.',
  'options': 'Opzioni, nell\'ordine di visualizzazione.',
  'spans': 'Pezzi di testo: normali (`NcSpan`) o link (`NcSpan.link`).',
  'separator': 'Carattere tra le opzioni.',
  'underline': 'Sottolinea sempre (non solo al passaggio del mouse).',
  'columns': 'Colonne.',
  'rows': 'Righe: ogni riga è una lista di celle (`String` o `Widget`).',
  'onRowTap': 'Chiamato al tocco di una riga con il suo indice.',
  'highlightRow': 'Indice della riga da evidenziare.',
  'rank': 'Posizione in classifica (da 1).',
  'name': 'Nome.',
  'score': 'Punteggio già formattato.',
  'flex': 'Peso della colonna nella larghezza.',
  'numeric': 'Allinea a destra (numeri, prezzi).',
  'currentIndex': 'Indice della voce attiva.',
  'onSelected': 'Chiamato con l\'indice della voce scelta.',
  'selectedIndex': 'Indice della voce attiva.',
  'page': 'Pagina corrente (da 1).',
  'totalPages': 'Numero totale di pagine.',
  'blur': 'Intensità della sfocatura dello sfondo (0 = nessuna).',
  'elevated': 'Ombra scura morbida sotto il pannello.',
  'borderRadius': 'Raggio degli angoli.',
  'glow': 'Alone colorato (visibile solo con `NcTheme.glowIntensity` > 0).',
  'accentTop': 'Barra colorata in alto.',
  'accentColor': 'Colore della barra in alto; default il primario del tema.',
  'gradientBorder': 'Bordo con il gradiente del tema.',
  'solid': 'Riempimento pieno invece che trasparente.',
  'ring': 'Bordo attorno all\'avatar.',
  'shape': 'Forma: quadrata o tonda.',
  'variant': 'Variante visiva.',
  'loading': 'Mostra lo spinner e disattiva il bottone.',
  'actions': 'Bottoni o azioni.',
  'onToggle': 'Chiamato con l\'indice dell\'elemento toccato.',
  'onRemove': 'Chiamato con l\'indice dell\'elemento da rimuovere.',
  'divisions': 'Numero di scatti; `null` = continuo.',
  'step': 'Incremento di ogni pressione.',
  'length': 'Numero di caselle.',
  'boxSize': 'Altezza delle caselle (si restringono se manca spazio).',
  'onCompleted': 'Chiamato quando tutte le caselle sono piene.',
  'suggestions': 'Suggerimenti proposti mentre si scrive.',
  'onSuggestionSelected': 'Chiamato quando si sceglie un suggerimento.',
  'maxSuggestions': 'Numero massimo di suggerimenti mostrati.',
  'horizon': 'Altezza dell\'orizzonte (0 in alto, 1 in basso).',
  'palms': 'Disegna le palme.',
  'dim': 'Velo scuro sopra l\'illustrazione (0..1) per leggere meglio il testo.',
  'showValue': 'Mostra il valore in percentuale.',
  'showPercent': 'Mostra la percentuale.',
  'header': 'Contenuto in alto.',
  'footer': 'Contenuto in fondo.',
  'compact': 'Versione più compatta.',
  'dismissible': 'Si chiude toccando fuori.',
  'scrollable': 'Contenuto alto: il pannello può occupare quasi tutto lo schermo.',
  'preferBelow': 'Preferisce comparire sotto l\'elemento.',
  // Parametri di funzioni e metodi statici (non hanno un campo documentato).
  'displayFamily': 'Famiglia del font per titoli e bottoni, registrata nel pubspec dell\'app.',
  'bodyFamily': 'Famiglia del font per il testo, registrata nel pubspec dell\'app.',
  'displayFont': 'Applica un font ai titoli, es. `(s) => GoogleFonts.barlowCondensed(textStyle: s)`. Ha la precedenza su `displayFamily`.',
  'bodyFont': 'Applica un font al testo. Ha la precedenza su `bodyFamily`.',
  'strings': 'Testi dei widget per tutta l\'app (vedi `NcStrings`).',
  'override': 'Sostituisce l\'intera `NcTheme` (colori, gradienti, glow…).',
  'intensity': 'Forza dell\'alone; ≤ 0 non disegna nulla.',
  'd': 'Data da formattare.',
  're': 'Espressione regolare che il valore deve soddisfare.',
  'validators': 'Validatori da applicare in ordine; vince il primo errore.',
  'initialDate': 'Data selezionata all\'apertura.',
  'destructive': 'Azione distruttiva: barra e bottone di conferma rossi.',
};

// API di analyzer 14: FormalParameter è sealed (Regular/Field/Super), il
// valore di default sta in defaultClause, il tipo direttamente sul parametro.
Param readParam(FormalParameter p, Map<String, (String, String)> fields) {
  final name = p.name?.lexeme ?? '?';
  final def = p.defaultClause?.value.toSource();
  var type = p.type?.toSource() ?? '';
  if (p.functionTypedSuffix != null) type = '$type Function${p.functionTypedSuffix!.toSource()}'.trim();
  var doc = '';
  switch (p) {
    case FieldFormalParameter():
    case SuperFormalParameter():
      final f = fields[name];
      if (type.isEmpty) type = f?.$1 ?? '';
      doc = f?.$2 ?? '';
    case RegularFormalParameter():
      if (type.isEmpty) type = 'dynamic';
  }
  return Param(name, type, p.isRequired, def, doc, p.isNamed);
}

/// Tipi dei parametri `super.x` dei FormField, che non sono nel file.
const superTypes = {
  'onSaved': 'FormFieldSetter<T>?',
  'autovalidateMode': 'AutovalidateMode?',
  'initialValue': 'T?',
  'enabled': 'bool',
};

List<Symbol> readFile(File file, String relPath) {
  final unit = parseFile(path: file.absolute.path, featureSet: FeatureSet.latestLanguageVersion()).unit;
  final out = <Symbol>[];

  for (final d in unit.declarations) {
    if (d is ClassDeclaration) {
      final name = d.namePart.typeName.lexeme;
      if (name.startsWith('_')) continue;
      final ext = d.extendsClause?.superclass.toSource() ?? '';
      if (ext.startsWith('State<') || ext.startsWith('FormFieldState')) continue;
      final isWidget = ext.contains('Widget') || ext.startsWith('FormField') || ext.contains('InheritedWidget');
      final isStaticHolder = d.abstractKeyword != null;
      final sym = Symbol(name, isWidget ? 'widget' : (isStaticHolder ? 'static' : 'class'), relPath, docOf(d.documentationComment));

      final fields = <String, (String, String)>{};
      for (final m in d.body.members) {
        if (m is FieldDeclaration && !m.isStatic) {
          for (final v in m.fields.variables) {
            fields[v.name.lexeme] = (m.fields.type?.toSource() ?? '', docOf(m.documentationComment));
          }
        }
      }
      for (final m in d.body.members) {
        if (m is ConstructorDeclaration) {
          final cname = m.name?.lexeme ?? '';
          if (cname.startsWith('_')) continue;
          final params = m.parameters.parameters.map((p) => readParam(p, fields)).where((p) => p.name != 'key').toList();
          for (final p in params) {
            if (p.type.isEmpty && superTypes.containsKey(p.name)) {
              // ignore: invalid_use_of_visible_for_testing_member
            }
          }
          sym.signatures[cname] = [
            for (final p in params)
              p.type.isEmpty && superTypes.containsKey(p.name)
                  ? Param(p.name, superTypes[p.name]!, p.required, p.defaultValue, p.doc, p.named)
                  : p,
          ];
        } else if (m is MethodDeclaration && m.isStatic && !m.name.lexeme.startsWith('_') && isStaticHolder) {
          sym.signatures[m.name.lexeme] = (m.parameters?.parameters ?? []).map((p) => readParam(p, {})).toList();
        }
      }
      // Classi statiche con soli campi (NcColors, NcSpacing…): non sono widget, saltiamo.
      if (isStaticHolder && sym.signatures.isEmpty) continue;
      out.add(sym);
    } else if (d is FunctionDeclaration) {
      final name = d.name.lexeme;
      if (name.startsWith('_')) continue;
      final sym = Symbol(name, 'function', relPath, docOf(d.documentationComment));
      sym.signatures[''] = (d.functionExpression.parameters?.parameters ?? [])
          .map((p) => readParam(p, {}))
          .toList();
      out.add(sym);
    }
  }
  return out;
}

// ---------------------------------------------------------------------------
// Note scritte a mano: doc_src/widgets.md
//
//   ## NomePagina | Categoria | SimboloExtra1, SimboloExtra2
//   testo markdown libero (esempi, note)…
// ---------------------------------------------------------------------------

class PageSpec {
  PageSpec(this.name, this.category, this.extras, this.body);
  final String name;
  final String category;
  final List<String> extras;
  final String body;
}

List<PageSpec> readSpecs(String src) {
  final specs = <PageSpec>[];
  final parts = src.split(RegExp(r'^## ', multiLine: true)).skip(1);
  for (final part in parts) {
    final nl = part.indexOf('\n');
    final head = part.substring(0, nl).split('|').map((s) => s.trim()).toList();
    final extras = head.length > 2 && head[2].isNotEmpty ? head[2].split(',').map((s) => s.trim()).toList() : <String>[];
    specs.add(PageSpec(head[0], head.length > 1 ? head[1] : 'Altro', extras, part.substring(nl + 1).trim()));
  }
  return specs;
}


// ---------------------------------------------------------------------------
// Traduzioni inglesi: doc_src/api.en.md
//
//   @@ NcButton            -> descrizione della classe
//   @@ NcButton.label      -> descrizione di un parametro (dal codice)
//   @@ *.label             -> descrizione ricorrente (al posto di commonDocs)
//   @@ NcThemeData.dark.strings -> parametro di un costruttore con nome / metodo statico
// ---------------------------------------------------------------------------

Map<String, String> readTranslations(String src) {
  final out = <String, String>{};
  for (final part in src.split(RegExp(r'^@@ ', multiLine: true)).skip(1)) {
    final nl = part.indexOf('\n');
    final key = (nl < 0 ? part : part.substring(0, nl)).trim();
    out[key] = nl < 0 ? '' : part.substring(nl + 1).trim();
  }
  return out;
}

/// Chiave della traduzione di un parametro: Simbolo[.costruttore].parametro
String paramKey(Symbol s, String ctor, Param p) => [s.name, if (ctor.isNotEmpty) ctor, p.name].join('.');

// ---------------------------------------------------------------------------
// Scrittura
// ---------------------------------------------------------------------------

class Labels {
  const Labels({
    required this.params,
    required this.param,
    required this.type,
    required this.description,
    required this.required,
    required this.positional,
    required this.none,
    required this.related,
    required this.constructor,
    required this.index,
    required this.otherLang,
    required this.footer,
    required this.indexTitle,
    required this.indexIntro,
    required this.includes,
    required this.indexFooter,
    required this.otherLangIndex,
  });
  final String params, param, type, description, required, positional, none, related, constructor, index, otherLang;
  final String footer, indexTitle, indexIntro, includes, indexFooter, otherLangIndex;
}

const it = Labels(
  params: 'Parametri',
  param: 'Parametro',
  type: 'Tipo',
  description: 'Descrizione',
  required: '_obbligatorio_',
  positional: '_(posizionale)_',
  none: '_Nessun parametro._',
  related: 'Tipi e funzioni collegati',
  constructor: 'Costruttore',
  index: 'indice',
  otherLang: 'English',
  footer: '_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._',
  indexTitle: 'Neon Coast UI · Documentazione dei widget',
  indexIntro: 'Una pagina per widget: a cosa serve, esempio, parametri (letti dal codice), comportamento e testi usati.\n'
      'Per token, tema e testi dall\'esterno vedi il [README del package](../README.md).',
  includes: 'Include',
  indexFooter: '_Rigenerare con `dart run tool/docgen/bin/docgen.dart` dalla cartella del package._',
  otherLangIndex: '[English version](en/README.md)',
);

const en = Labels(
  params: 'Parameters',
  param: 'Parameter',
  type: 'Type',
  description: 'Description',
  required: '_required_',
  positional: '_(positional)_',
  none: '_No parameters._',
  related: 'Related types and functions',
  constructor: 'Constructor',
  index: 'index',
  otherLang: 'Italiano',
  footer: '_Page generated by `tool/docgen` from the code, `doc_src/widgets.en.md` and `doc_src/api.en.md`: edit those files and regenerate._',
  indexTitle: 'Neon Coast UI · Widget documentation',
  indexIntro: 'One page per widget: what it is for, an example, parameters (read from the code), behaviour and the texts it uses.\n'
      'For tokens, theme and external texts see the [package README](../../README.en.md).',
  includes: 'Includes',
  indexFooter: '_Regenerate with `dart run tool/docgen/bin/docgen.dart` from the package folder._',
  otherLangIndex: '[Versione italiana](../README.md)',
);

String fileNameOf(String symbol) =>
    symbol.replaceAllMapped(RegExp(r'(?<=[a-z0-9])([A-Z])'), (m) => '_${m[1]}').toLowerCase();

String esc(String s) => s.replaceAll('|', r'\|').replaceAll('\n', ' ');

class Writer {
  Writer(this.l, this.tr);
  final Labels l;

  /// null = italiano (testi dal codice); altrimenti le traduzioni.
  final Map<String, String>? tr;

  String classDoc(Symbol s) => tr == null ? s.doc : (tr![s.name] ?? '');

  String paramDoc(Symbol s, String ctor, Param p) {
    if (tr == null) return p.doc;
    return tr![paramKey(s, ctor, p)] ?? (p.docSource == 'common' ? tr!['*.${p.name}'] : null) ?? '';
  }

  String table(Symbol s, String ctor, List<Param> params) {
    if (params.isEmpty) return '${l.none}\n';
    final b = StringBuffer('| ${l.param} | ${l.type} | Default | ${l.description} |\n|---|---|---|---|\n');
    for (final p in params) {
      final name = p.required ? '**`${p.name}`**' : '`${p.name}`';
      final def = p.required ? l.required : (p.defaultValue == null ? '—' : '`${esc(p.defaultValue!)}`');
      final pos = p.named ? '' : ' ${l.positional}';
      b.writeln('| $name$pos | `${esc(p.type)}` | $def | ${esc(paramDoc(s, ctor, p))} |');
    }
    return b.toString();
  }

  String section(Symbol s, {required bool main}) {
    final b = StringBuffer();
    if (!main) {
      b.writeln('### `${s.name}`\n');
      final d = classDoc(s);
      if (d.isNotEmpty) b.writeln('$d\n');
    }
    for (final e in s.signatures.entries) {
      final title = switch (s.kind) {
        'function' => l.params,
        'static' => '`${s.name}.${e.key}(…)`',
        _ => e.key.isEmpty ? l.params : '${l.constructor} `${s.name}.${e.key}`',
      };
      b.writeln('${main ? '##' : '####'} $title\n');
      b.writeln(table(s, e.key, e.value));
    }
    return b.toString();
  }
}

/// Scrive pagine e indice di una lingua. [base] è la cartella di destinazione
/// (doc/ o doc/en/), [otherBase] il percorso relativo verso l'altra lingua.
void writeLanguage({
  required Directory base,
  required List<PageSpec> specs,
  required Map<String, Symbol> symbols,
  required Writer w,
  required String otherPagesPrefix,
}) {
  final pages = Directory('${base.path}/widgets')..createSync(recursive: true);
  for (final f in pages.listSync().whereType<File>()) {
    f.deleteSync();
  }
  final byCategory = <String, List<PageSpec>>{};
  for (final sp in specs) {
    final s = symbols[sp.name]!;
    final file = '${fileNameOf(sp.name)}.md';
    byCategory.putIfAbsent(sp.category, () => []).add(sp);
    final b = StringBuffer()
      ..writeln('# ${sp.name}\n')
      ..writeln('> ${sp.category} · `${s.file}` · [${w.l.index}](../README.md) · [${w.l.otherLang}]($otherPagesPrefix$file)\n');
    final d = w.classDoc(s);
    if (d.isNotEmpty) b.writeln('$d\n');
    b
      ..writeln(sp.body)
      ..writeln()
      ..writeln(w.section(s, main: true));
    if (sp.extras.isNotEmpty) {
      b.writeln('## ${w.l.related}\n');
      for (final x in sp.extras) {
        b.writeln(w.section(symbols[x]!, main: false));
      }
    }
    b.writeln('---\n${w.l.footer}');
    File('${pages.path}/$file').writeAsStringSync(b.toString());
  }

  final idx = StringBuffer()
    ..writeln('# ${w.l.indexTitle}\n')
    ..writeln('${w.l.otherLangIndex}\n')
    ..writeln('${w.l.indexIntro}\n');
  for (final e in byCategory.entries) {
    idx
      ..writeln('## ${e.key}\n')
      ..writeln('| Widget | ${w.l.description} |\n|---|---|');
    for (final sp in e.value) {
      final s = symbols[sp.name]!;
      final more = sp.extras.isEmpty ? '' : ' ${w.l.includes} ${sp.extras.map((x) => '`$x`').join(', ')}.';
      idx.writeln('| [`${sp.name}`](widgets/${fileNameOf(sp.name)}.md) | ${esc(firstSentence(w.classDoc(s)))}$more |');
    }
    idx.writeln();
  }
  idx.writeln('---\n${w.l.indexFooter}');
  File('${base.path}/README.md').writeAsStringSync(idx.toString());
}

void main(List<String> args) {
  final check = args.contains('--check');
  final dump = args.contains('--dump-en');
  final root = Directory.current;
  final lib = Directory('${root.path}/lib/src');
  final symbols = <String, Symbol>{};
  for (final f in lib.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
    final rel = f.path.substring(root.path.length + 1).replaceAll('\\', '/');
    for (final s in readFile(f, rel)) {
      symbols[s.name] = s;
    }
  }

  // Descrizioni ricorrenti per i parametri senza documentazione.
  for (final s in symbols.values) {
    for (final ps in s.signatures.values) {
      for (final p in ps) {
        if (p.doc.isNotEmpty) {
          p.docSource = 'code';
        } else if (commonDocs[p.name]?.isNotEmpty ?? false) {
          p.doc = commonDocs[p.name]!;
          p.docSource = 'common';
        }
      }
    }
  }

  final specsIt = readSpecs(File('${root.path}/doc_src/widgets.md').readAsStringSync());
  final enSpecFile = File('${root.path}/doc_src/widgets.en.md');
  final enApiFile = File('${root.path}/doc_src/api.en.md');
  final specsEn = enSpecFile.existsSync() ? readSpecs(enSpecFile.readAsStringSync()) : <PageSpec>[];
  final trEn = enApiFile.existsSync() ? readTranslations(enApiFile.readAsStringSync()) : <String, String>{};
  final documented = {for (final sp in specsIt) ...[sp.name, ...sp.extras]};

  // Testi italiani da tradurre, nel formato di doc_src/api.en.md.
  if (dump) {
    final b = StringBuffer();
    final common = <String>{};
    for (final sp in specsIt) {
      for (final n in [sp.name, ...sp.extras]) {
        final s = symbols[n]!;
        b.writeln('@@ $n\n${s.doc}\n');
        for (final e in s.signatures.entries) {
          for (final p in e.value) {
            if (p.docSource == 'code') b.writeln('@@ ${paramKey(s, e.key, p)}\n${p.doc}\n');
            if (p.docSource == 'common') common.add(p.name);
          }
        }
      }
    }
    for (final c in common.toList()..sort()) {
      b.writeln('@@ *.$c\n${commonDocs[c]}\n');
    }
    stdout.write(b.toString());
    return;
  }

  if (check) {
    var missing = 0;
    void report(String msg) {
      stdout.writeln(msg);
      missing++;
    }

    for (final sp in specsIt) {
      for (final n in [sp.name, ...sp.extras]) {
        final s = symbols[n];
        if (s == null) {
          report('NON TROVATO: $n');
          continue;
        }
        if (s.doc.isEmpty) report('SENZA DOC CLASSE: $n');
        if (trEn[n]?.isEmpty ?? true) report('EN MANCA CLASSE: $n');
        for (final e in s.signatures.entries) {
          for (final p in e.value) {
            if (p.doc.isEmpty) report('SENZA DOC: ${paramKey(s, e.key, p)}');
            final enDoc = Writer(en, trEn).paramDoc(s, e.key, p);
            if (enDoc.isEmpty) report('EN MANCA: ${paramKey(s, e.key, p)}${p.docSource == 'common' ? '  (o *.${p.name})' : ''}');
          }
        }
      }
    }
    for (final s in symbols.values.where((s) => s.kind == 'widget' || s.kind == 'function' || s.kind == 'static')) {
      if (!documented.contains(s.name)) report('SENZA PAGINA: ${s.name} (${s.file})');
    }
    final itNames = specsIt.map((s) => '${s.name}|${s.extras.join(',')}').toList();
    final enNames = specsEn.map((s) => '${s.name}|${s.extras.join(',')}').toList();
    for (final n in itNames.where((n) => !enNames.contains(n))) {
      report('EN MANCA PAGINA (o extra diversi): $n');
    }
    for (final n in enNames.where((n) => !itNames.contains(n))) {
      report('EN PAGINA IN PIÙ: $n');
    }
    stdout.writeln('Totale problemi: $missing');
    return;
  }

  writeLanguage(
    base: Directory('${root.path}/doc'),
    specs: specsIt,
    symbols: symbols,
    w: Writer(it, null),
    otherPagesPrefix: '../en/widgets/',
  );
  stdout.writeln('Italiano: ${specsIt.length} pagine in doc/');
  if (specsEn.isNotEmpty) {
    writeLanguage(
      base: Directory('${root.path}/doc/en'),
      specs: specsEn,
      symbols: symbols,
      w: Writer(en, trEn),
      otherPagesPrefix: '../../widgets/',
    );
    stdout.writeln('English: ${specsEn.length} pagine in doc/en/');
  }
}
