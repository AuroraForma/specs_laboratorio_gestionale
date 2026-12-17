---
name: scaletta
description: Secondo passo di una specifica. Da raccolta.md (con le risposte) costruisce la scaletta del documento, con requisiti numerati e misurabili, ognuno con la sua fonte. La salva in scaletta.md, da approvare prima di scrivere il documento.
disable-model-invocation: true
argument-hint: "[tipo di documento, es. «capitolato» o «specifica dei requisiti»]"
---

# /scaletta — dalle risposte ai requisiti

Costruisci la **scaletta** del documento: capitoli e requisiti, nient'altro. Il
documento impaginato si fa dopo, con `/documento`, e solo se la scaletta è
approvata.

Tipo di documento indicato dall'utente (se c'è): $ARGUMENTS

## 1. Controlla il punto di partenza

- Leggi `CLAUDE.md` (regole dell'ufficio), se c'è.
- Leggi `raccolta.md`. **Se non c'è, fermati** e suggerisci `/raccolta`.
- Conta le domande senza risposta. Se sono più della metà, fermati: elenca le
  domande aperte più importanti e chiedi all'utente di rispondere prima.
  Altrimenti vai avanti: le domande aperte diventano segnaposto (vedi sotto).
- Puoi rileggere le fonti citate in `raccolta.md` per controllare un dato.

## 2. Scegli il tipo di documento

In quest'ordine: quello indicato dall'utente → quello scritto in `CLAUDE.md` →
quello che si capisce dal racconto. Scrivilo in testa alla scaletta.

## 3. Scrivi `scaletta.md`

```markdown
# Scaletta — <tipo di documento>: <nome del progetto>

Stato: DA APPROVARE
Versione: 1.0
Destinatario: <ragione sociale del cliente>

## 1. Oggetto
<2-3 frasi: cosa, per chi, dove>

## 2. Utenti e ruoli
- <ruolo>: <chi è, cosa fa nel sistema> (Fonte: …)

## 3. Requisiti funzionali (user story)
### 3.1 <area, es. Chiamate e interventi>
- US1 · <titolo breve>
  - Come: <ruolo>
  - Voglio: <cosa>
  - Per: <perché>
  - Criterio 1 — Dato: <situazione> · Quando: <azione> · Allora: <risultato verificabile, con un numero se serve>
  - Fonte: <F3 in raccolta.md / risposta a D2 / file e punto>

## 4. Requisiti non funzionali
- RNF1 · <titolo breve>
  - Dato: … · Quando: … · Allora: <con un numero e l'unità>
  - Fonte: …

## 5. Dati e collegamenti
- <dato da importare o sistema da collegare>: da dove, in che formato, chi lo fornisce (Fonte: …)

## 6. Fuori perimetro
- <cosa NON è compreso, con la fonte>

## 7. Da decidere
- [DA DECIDERE: D5] <domanda ancora aperta, e quali requisiti tocca>

## 8. Glossario
- <termine>: <significato in questo documento>
```

Regole per i requisiti:

- **Numerati in ordine**: user story US1, US2…; non funzionali RNF1, RNF2…; i numeri non si riusano.
- **Una storia, un bisogno**: se una storia ha due «voglio», dividila.
- **Misurabili**: nell'«Allora» di ogni criterio c'è un numero con l'unità di misura, un sì/no
  verificabile o un riferimento preciso (una norma citata nelle fonti).
- **Parole vietate** senza un numero accanto: adeguato, idoneo, circa, veloce,
  semplice, robusto, a regola d'arte, ove possibile, facile, silenzioso, semplice, intuitivo, subito, in tempo reale, user friendly. Se nella
  fonte c'è solo la parola vaga, il requisito prende il segnaposto
  `[DA DECIDERE: Dn]` al posto del valore.
- **Ogni requisito ha la sua fonte.** Se una cosa ti sembra utile ma non ha fonte,
  non metterla tra i requisiti: proponila in chat.
- Le **contraddizioni** di `raccolta.md` si scrivono col valore deciso nella
  risposta. Se la risposta non c'è, `[DA DECIDERE: Dn]`.
- Niente norme, cifre o scadenze che non siano nelle fonti o nelle risposte.

## 4. Chiudi in chat

- Quanti requisiti, quanti `[DA DECIDERE]`.
- Chiedi all'utente di **rileggere la scaletta riga per riga**: è il punto in cui
  si corregge, perché dopo costa di più.
- Spiega come si approva: si cambia la riga `Stato: DA APPROVARE` in
  `Stato: APPROVATA` (a mano, oppure chiedendolo a te). Poi `/documento`.

Se l'utente chiede modifiche, applicale a `scaletta.md` e lascia lo stato
`DA APPROVARE`. Scrivi `APPROVATA` **solo** se l'utente lo dice esplicitamente.
