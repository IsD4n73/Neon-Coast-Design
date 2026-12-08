# NcMoneyCounter

> HUD · `lib/src/widgets/nc_hud.dart` · [indice](../README.md) · [English](../en/widgets/nc_money_counter.md)

Contatore di denaro animato che "scorre" verso il nuovo valore.

### Quando usarlo
Per importi che cambiano: il numero scorre fino al nuovo valore.

### Esempio
```dart
NcMoneyCounter(amount: cash)
NcMoneyCounter.format(2450000) // "2,450,000"
```

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`amount`** | `int` | _obbligatorio_ | Importo. |
| `currency` | `String` | `r'$'` | Simbolo della valuta. |
| `style` | `TextStyle?` | — | Stile del testo; default dal tema. |
| `duration` | `Duration` | `const Duration(milliseconds: 900)` | Durata. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
