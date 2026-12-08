# NcTextFormField

> Form · `lib/src/widgets/nc_form_fields.dart` · [indice](../README.md) · [English](../en/widgets/nc_text_form_field.md)

`NcTextField` dentro un `Form`: validazione, `onSaved`, `reset`.

### Quando usarlo
Come `NcTextField`, ma dentro un `Form`: validazione, `onSaved` e `reset`.

### Esempio
```dart
final formKey = GlobalKey<FormState>();

Form(
  key: formKey,
  child: Column(children: [
    NcTextFormField(
      label: 'Email',
      isRequired: true,
      validator: NcValidators.compose([
        NcValidators.email(tr('invalid_email')),
      ]),
      onSaved: (v) => data.email = v,
    ),
    NcButton(label: 'Salva', onPressed: () {
      if (formKey.currentState!.validate()) formKey.currentState!.save();
    }),
  ]),
);
```

### Note
- Il messaggio di `isRequired` è `NcStrings.requiredField` e segue la lingua corrente anche dopo che l'errore è comparso.
- `validator` riceve il valore solo se il campo non è vuoto oppure se non è obbligatorio.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `controller` | `TextEditingController?` | — | Controller del testo, se vuoi leggerlo o modificarlo da fuori. |
| `initialValue` | `String?` | — | Valore iniziale (e valore ripristinato da `reset`). |
| `label` | `String?` | — | Testo dell'etichetta. |
| `hint` | `String?` | — | Testo segnaposto quando il campo è vuoto. Default da `NcStrings` dove previsto. |
| `helperText` | `String?` | — | Testo d'aiuto sotto il controllo. |
| `icon` | `IconData?` | — | Icona. |
| `obscure` | `bool` | `false` | Nasconde il testo (password). |
| `keyboardType` | `TextInputType?` | — | Tipo di tastiera su mobile. |
| `isRequired` | `bool` | `false` | Se `true` il campo vuoto è un errore; il messaggio è `NcStrings.requiredField`. |
| `validator` | `FormFieldValidator<String>?` | — | Restituisce un messaggio d'errore o `null` se il valore è valido. |
| `onSaved` | `FormFieldSetter<T>?` | — | Chiamato da `FormState.save()` con il valore corrente. |
| `autovalidateMode` | `AutovalidateMode?` | — | Quando validare automaticamente (vedi `AutovalidateMode`). |
| `onChanged` | `ValueChanged<String>?` | — | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `onSubmitted` | `ValueChanged<String>?` | — | Chiamato quando l'utente conferma con Invio. |


## Tipi e funzioni collegati

### `NcValidators`

Validatori pronti. Il messaggio lo passi tu, così arriva dalle tue
traduzioni o da dove preferisci.

#### `NcValidators.email(…)`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`message`** _(posizionale)_ | `String` | _obbligatorio_ | Testo del messaggio. |

#### `NcValidators.minLength(…)`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`min`** _(posizionale)_ | `int` | _obbligatorio_ | Valore minimo. |
| **`message`** _(posizionale)_ | `String` | _obbligatorio_ | Testo del messaggio. |

#### `NcValidators.pattern(…)`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`re`** _(posizionale)_ | `RegExp` | _obbligatorio_ | Espressione regolare che il valore deve soddisfare. |
| **`message`** _(posizionale)_ | `String` | _obbligatorio_ | Testo del messaggio. |

#### `NcValidators.compose(…)`

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`validators`** _(posizionale)_ | `List<FormFieldValidator<T>>` | _obbligatorio_ | Validatori da applicare in ordine; vince il primo errore. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
