---
name: documento
description: Terzo passo di una specifica. Dalla scaletta approvata scrive il documento in Typst con il template dell'ufficio e lo compila in PDF nella cartella pdf/, con la versione nel nome.
disable-model-invocation: true
argument-hint: "[nome del file, es. capitolato]"
---

# /documento — dalla scaletta al PDF

Trasformi la scaletta approvata in un documento Typst che usa **il template
dell'ufficio**, e lo compili in PDF. Non aggiungi contenuti: impagini.

Nome del file indicato dall'utente (se c'è): $ARGUMENTS

## 1. Controlla il punto di partenza

- Leggi `CLAUDE.md`, se c'è: dice quale template usare e come si chiamano i PDF.
- Leggi `scaletta.md`. **Se non c'è, o se non contiene `Stato: APPROVATA`,
  fermati**: spiega che la scaletta va prima riletta e approvata.
- Trova il template: quello indicato in `CLAUDE.md`, altrimenti `template.typ`
  nella cartella. **Se non c'è, fermati** e chiedi all'utente dov'è.
- Controlla che Typst ci sia (`typst --version`). Se manca, fermati e dillo.

## 2. Studia il template

- Leggi il template per intero e annota **le funzioni che espone** (per esempio
  quella che apre il documento e quella per un requisito) e i loro parametri.
- **Il template non si modifica mai.** Se ti manca qualcosa (una funzione, un
  campo), usa il Typst di base (`= Titolo`, elenchi, tabelle) e segnalalo alla fine.

## 3. Scrivi il documento

- Nome del file: quello indicato dall'utente, altrimenti `specifica.typ`.
- Prima riga: `#import "<template>": <le funzioni che usi>`.
- Intestazione: titolo, versione, destinatario e data presi dalla scaletta
  (data di oggi in italiano, es. «15 dicembre 2026»).
- Le user story si scrivono con la funzione del template per le storie (con i
  criteri di accettazione), i requisiti non funzionali con quella per i requisiti.
- I capitoli e i requisiti sono **quelli della scaletta, nello stesso ordine,
  con gli stessi codici e gli stessi valori**. Puoi solo sistemare la forma
  delle frasi.
- Le righe **«Fonte»** della scaletta **non vanno nel documento**: sono appunti
  interni e restano in `scaletta.md`. Nel documento non si citano nemmeno i nomi
  dei file di lavoro (`raccolta.md`, `racconto.md`).
- Il capitolo «Da decidere» della scaletta resta nel documento, se non è vuoto:
  chi legge deve sapere cosa manca.
- I `[DA DECIDERE: Dn]` restano **visibili** nel documento, in grassetto:
  non si inventa un valore per farli sparire.
- In Typst i caratteri `#`, `$`, `*`, `_`, `@`, `<` dentro il testo vanno
  preceduti da `\` se non sono comandi.

## 4. Compila

- Crea la cartella `pdf/` se non c'è.
- Compila:
  `typst compile <nome>.typ pdf/<nome>_v<versione>.pdf`
- Se la compilazione dà errore, **correggi il tuo file** `.typ` (mai il template)
  e riprova, al massimo 3 volte. Se non ci riesci, mostra l'errore all'utente.
- Se esiste già un PDF con la stessa versione, chiedi prima di sovrascriverlo.

## 5. Chiudi in chat

- Percorso del `.typ` (l'originale, quello che si modifica) e del PDF (la copia
  da mandare, che non si ritocca a mano).
- Quanti requisiti sono nel documento: devono essere gli stessi della scaletta.
- Quanti `[DA DECIDERE]` restano.
- Il passo dopo: `/incongruenze`, prima di mandare il PDF a qualcuno.
