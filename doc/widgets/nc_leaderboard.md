# NcLeaderboard

> Dati · `lib/src/widgets/nc_data.dart` · [indice](../README.md) · [English](../en/widgets/nc_leaderboard.md)

Contenitore per una lista di `NcLeaderboardRow` con divisori.

### Quando usarlo
Per classifiche.

### Esempio
```dart
NcLeaderboard(
  title: 'Classifica settimanale',
  rows: const [
    NcLeaderboardRow(rank: 1, name: 'Marisol', score: r'$3.2M', trend: 1),
    NcLeaderboardRow(rank: 4, name: 'Tu', score: r'$2.6M', isMe: true),
  ],
)
```

### Note
- Primi tre: posizione oro, argento, bronzo; il primo ha il rombo. La riga `isMe` è evidenziata con la barra rosa e l'etichetta `NcStrings.you`.

## Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`rows`** | `List<NcLeaderboardRow>` | _obbligatorio_ | Righe: ogni riga è una lista di celle (`String` o `Widget`). |
| `title` | `String?` | — | Titolo. |


## Tipi e funzioni collegati

### `NcLeaderboardRow`

Riga di classifica: posizione, avatar, nome, sottotitolo, punteggio.
I primi tre hanno la posizione colorata (oro, argento, bronzo).

#### Parametri

| Parametro | Tipo | Default | Descrizione |
|---|---|---|---|
| **`rank`** | `int` | _obbligatorio_ | Posizione in classifica (da 1). |
| **`name`** | `String` | _obbligatorio_ | Nome. |
| **`score`** | `String` | _obbligatorio_ | Già formattato (es. "12,450", "$3.2M"). |
| `subtitle` | `String?` | — | Sottotitolo. |
| `initials` | `String?` | — | Iniziali mostrate se non c'è un'immagine. |
| `image` | `ImageProvider?` | — | Immagine (asset, rete, memoria…). |
| `isMe` | `bool` | `false` | Evidenzia la riga dell'utente. |
| `trend` | `int?` | — | Posizioni guadagnate (+) o perse (−) rispetto all'ultima volta. |
| `onTap` | `VoidCallback?` | — | Chiamato al tocco. |


---
_Pagina generata da `tool/docgen` a partire dal codice e da `doc_src/widgets.md`: per modificarla cambia questi file e rigenera._
