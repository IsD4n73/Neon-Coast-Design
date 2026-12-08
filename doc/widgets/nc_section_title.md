# NcSectionTitle

> Testo e marchio · `lib/src/widgets/nc_text.dart` · [indice](../README.md) · [English](../en/widgets/nc_section_title.md)

Titolo di sezione: kicker col rombo e titolo condensato maiuscolo.

### Quando usarlo
Per aprire una sezione di pagina: kicker con il rombo, titolo condensato maiuscolo, sottotitolo opzionale e un widget a destra.

### Esempio
```dart
NcSectionTitle(
  kicker: 'Garage',
  title: 'I tuoi veicoli',
  subtitle: '4 posti liberi',
  trailing: NcButton(label: 'Aggiungi', size: NcButtonSize.small, onPressed: () {}),
)
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `kicker` | `String?` | — | Etichetta piccola sopra il titolo. |
| `trailing` | `Widget?` | — | Widget a destra. |
| `subtitle` | `String?` | — | Sottotitolo. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
