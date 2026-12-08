# NcOtpField

> Moduli · `lib/src/widgets/nc_otp_field.dart` · [indice](../README.md) · [English](../en/widgets/nc_otp_field.md)

Caselle per un codice di conferma (OTP). Un unico campo invisibile riceve
l'input, così incolla, cancella e tastiera numerica funzionano normalmente.

### Quando usarlo
Per codici di conferma (SMS, email, 2FA).

### Esempio
```dart
NcOtpField(
  autofocus: true,
  errorText: wrong ? 'Codice non valido.' : null,
  onCompleted: (code) => verify(code),
)
```

### Comportamento
- Un solo campo invisibile riceve l'input: funzionano incolla, cancella, tastiera numerica e il riempimento automatico dei codici SMS (`AutofillHints.oneTimeCode`).
- Accetta solo cifre. Le caselle si restringono se lo spazio non basta.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| `length` | `int` | `6` | Numero di caselle. |
| `onChanged` | `ValueChanged<String>?` | — | Chiamato quando l'utente cambia il valore. `null` = disabilitato. |
| `onCompleted` | `ValueChanged<String>?` | — | Chiamato quando tutte le caselle sono piene. |
| `errorText` | `String?` | — | Messaggio d'errore: se presente il controllo diventa rosso. |
| `autofocus` | `bool` | `false` | Prende il focus appena compare. |
| `controller` | `TextEditingController?` | — | Controller del testo, se vuoi leggerlo o modificarlo da fuori. |
| `boxSize` | `double` | `48` | Altezza delle caselle (si restringono se manca spazio). |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
