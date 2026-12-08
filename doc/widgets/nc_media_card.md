# NcMediaCard

> Contenitori e contenuti · `lib/src/widgets/nc_content.dart` · [indice](../README.md) · [English](../en/widgets/nc_media_card.md)

Card con immagine a tutta superficie e testo sovrapposto in basso
(veicoli, proprietà, luoghi). Al passaggio del mouse l'immagine si
ingrandisce leggermente.

### Quando usarlo
Per elementi visivi (veicoli, proprietà, luoghi) con immagine a tutta superficie e testo sovrapposto.

### Esempio
```dart
NcMediaCard(
  kicker: 'Proprietà',
  title: 'Villa sul lungomare',
  subtitle: '3 camere · piscina',
  image: const AssetImage('assets/villa.jpg'),
  badges: const [NcBadge(label: 'Nuovo', solid: true)],
  trailing: Text(r'$2.45M'),
  onTap: openVilla,
)
```

### Note
- Al posto di `image` puoi passare `background`: qualsiasi widget (gradiente, `NcSunsetBackground`, video…).
- Un velo scuro in basso garantisce la leggibilità del testo.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`title`** | `String` | _obbligatorio_ | Titolo. |
| `image` | `ImageProvider?` | — | Immagine (asset, rete, memoria…). |
| `background` | `Widget?` | — | Alternativa all'immagine: qualsiasi widget (gradiente, illustrazione). |
| `subtitle` | `String?` | — | Sottotitolo. |
| `kicker` | `String?` | — | Etichetta piccola sopra il titolo. |
| `trailing` | `Widget?` | — | In basso a destra, ad esempio il prezzo. |
| `badges` | `List<Widget>` | `const []` | In alto a sinistra, ad esempio NcBadge. |
| `aspectRatio` | `double` | `16 / 10` | Proporzione larghezza/altezza della card. |
| `accentTop` | `bool` | `false` | Barra colorata in alto. |
| `onTap` | `VoidCallback?` | — | Chiamato al tocco. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
