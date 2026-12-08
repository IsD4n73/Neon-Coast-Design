# NcTextField

> Moduli · `lib/src/widgets/nc_text_field.dart` · [indice](../README.md) · [English](../en/widgets/nc_text_field.md)

Campo di testo squadrato: fondo scuro, bordo che diventa primario al focus,
testo d'aiuto o d'errore sotto.

### Quando usarlo
Per l'inserimento di testo libero. Dentro un `Form` usa `NcTextFormField`.

### Esempio
```dart
NcTextField(
  label: 'Nome in codice',
  hint: 'Es. Sunset Rider',
  icon: Icons.badge_outlined,
  helperText: 'Visibile agli altri giocatori.',
  onChanged: (v) => name = v,
)
```

### Comportamento
- Bordo rosa da 2 px al focus, rosso con `errorText` (che sostituisce `helperText`).

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `controller` | `TextEditingController?` | — | Controller del testo, se vuoi leggerlo o modificarlo da fuori. |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `helperText` | `String?` | — | Testo d'aiuto sotto il controllo. |
| `icon` | `IconData?` | — | Icona. |
| `obscure` | `bool` | `false` | Nasconde il testo (password). |
| `errorText` | `String?` | — | Messaggio d'errore: se presente il controllo diventa rosso. |
| `onChanged` | `ValueChanged<String>?` | — | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `onSubmitted` | `ValueChanged<String>?` | — | Chiamato quando l'utente conferma con Invio. |
| `keyboardType` | `TextInputType?` | — | Tipo di tastiera su mobile. |
| `autofocus` | `bool` | `false` | Prende il focus appena compare. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
