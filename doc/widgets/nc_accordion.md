# NcAccordion

> Contenitori e contenuti · `lib/src/widgets/nc_data.dart` · [indice](../README.md) · [English](../en/widgets/nc_accordion.md)

Sezioni che si aprono e si chiudono. La sezione aperta ha la barra
primaria a sinistra.

### Quando usarlo
Per FAQ e dettagli opzionali: mostra solo i titoli e apre il contenuto a richiesta.

### Esempio
```dart
NcAccordion(
  initiallyOpen: const {0},
  items: const [
    NcAccordionItem(title: 'Come guadagno soldi?', body: 'Completa missioni…', icon: Icons.help_outline),
    NcAccordionItem(title: 'Dettagli', child: MyDetails()),
  ],
)
```

### Comportamento
- Una sezione aperta alla volta; con `allowMultiple: true` più sezioni.
- La sezione aperta ha la barra rosa a sinistra; l'icona + ruota in ×. Lo stato "espanso" è annunciato agli screen reader.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`items`** | `List<NcAccordionItem>` | _obbligatorio_ | Voci da mostrare. |
| `allowMultiple` | `bool` | `false` | Permette più sezioni aperte insieme. |
| `initiallyOpen` | `Set<int>` | `const {}` | Indici delle sezioni aperte all'inizio. |


## Tipi e funzioni collegati

### `NcAccordionItem`

Voce di `NcAccordion`.

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `body` | `String?` | — | Testo della sezione aperta; in alternativa child. |
| `child` | `Widget?` | — | Contenuto. |
| `icon` | `IconData?` | — | Icona. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
