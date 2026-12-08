# NcImageUpload

> Moduli · `lib/src/widgets/nc_rich_inputs.dart` · [indice](../README.md) · [English](../en/widgets/nc_image_upload.md)

Caricamento immagini senza dipendenze: il widget mostra anteprime e
stati, mentre la scelta del file la fa la tua app in `onAdd`
(con image_picker, file_picker, la fotocamera…).

### Quando usarlo
Per caricare una o più immagini. La libreria non sceglie i file: lo fa la tua app in `onAdd` (con `image_picker`, `file_picker`, la fotocamera…), così non ci sono dipendenze.

### Esempio
```dart
NcImageUpload(
  label: 'Foto del veicolo',
  images: images,
  maxImages: 4,
  uploadProgress: progress, // null quando non sta caricando
  onAdd: () async {
    final file = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (file != null) upload(file);
  },
  onRemove: (i) => setState(() => images.removeAt(i)),
)
```

### Testi
`NcStrings.addImage`, `addImageHint`, `uploading`, `remove`, `maxItems`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`images`** | `List<ImageProvider>` | _obbligatorio_ | Immagini già caricate. |
| **`onAdd`** | `VoidCallback?` | _obbligatorio_ | Chiamato toccando l'area di caricamento; null = disabilitato. |
| `onRemove` | `ValueChanged<int>?` | — | Chiamato con l'indice dell'elemento da rimuovere. |
| `maxImages` | `int` | `6` | Numero massimo di immagini (contando quella in caricamento). |
| `uploadProgress` | `double?` | — | 0..1 mentre un'immagine è in caricamento; null = nessun caricamento. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `errorText` | `String?` | — | Messaggio d'errore: se presente il controllo diventa rosso. |
| `tileSize` | `double` | `104` | Lato delle anteprime quadrate. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
