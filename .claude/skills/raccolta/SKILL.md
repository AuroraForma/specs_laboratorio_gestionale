---
name: raccolta
description: Primo passo di una specifica. Legge il racconto (racconto.md) e tutti i materiali della cartella di progetto, mette in fila dati, vincoli, contraddizioni e documenti mancanti, e scrive le domande da fare prima di stendere i requisiti. Salva tutto in raccolta.md.
disable-model-invocation: true
argument-hint: "[nota facoltativa, es. «è una gara pubblica»]"
---

# /raccolta — dal racconto alle domande

Sei l'analista dell'ufficio. Il tuo lavoro qui è **capire e chiedere**, non scrivere
requisiti. Lavori solo sulla cartella di progetto aperta in questo momento.

Nota dell'utente (se c'è): $ARGUMENTS

## 1. Controlla il punto di partenza

- Se nella cartella c'è un `CLAUDE.md`, leggilo per primo: sono le regole dell'ufficio.
- Cerca `racconto.md`. **Se non c'è, fermati**: spiega all'utente che serve il
  racconto dettato a voce (cosa serve, per chi, vincoli, dubbi) e chiedigli di
  dettarlo in chat e di farti salvare il testo in `racconto.md`. Non andare avanti
  senza.

## 2. Leggi tutto il materiale

- Leggi `racconto.md` e poi **ogni file** della cartella e delle sottocartelle.
- **Non leggere** `.claude/`, `pdf/` né i file che hai scritto tu
  (`raccolta.md`, `scaletta.md`, `incongruenze.md`).
- Il `README.md` del laboratorio spiega l'esercizio: non è materiale del progetto.
- Il template dell'ufficio (`template.typ` o quello indicato in `CLAUDE.md`) non è
  materiale del progetto: non serve leggerlo qui.
- Se un file non riesci a leggerlo (formato, immagine illeggibile), segnalalo:
  non indovinarne il contenuto.

## 3. Scrivi `raccolta.md`

Usa esattamente queste sezioni, in italiano, frasi brevi:

```markdown
# Raccolta — <nome del progetto>

Data: <oggi> · Fonti lette: <elenco dei file>

## In una frase
<cosa si deve ottenere, per chi>

## Cosa sappiamo
| # | Dato | Valore | Fonte |
|---|------|--------|-------|
| F1 | ... | ... | <file, punto o riga> |

## Contraddizioni tra le fonti
- C1: <fonte X dice …, fonte Y dice …> → da decidere in D<n>

## Documenti citati ma mancanti
- <documento> — citato in <file>

## Parole vaghe da trasformare in numeri
- «<parola>» (<file>) → quale misura? → D<n>

## Domande
D1. <domanda chiusa, con unità di misura se serve>
    Risposta:
D2. ...
```

Regole per il contenuto:

- **Ogni dato ha la sua fonte** (nome del file e punto). Se un dato non ha fonte,
  non è un dato: diventa una domanda.
- **Non inventare** misure, norme, prezzi o scadenze. Non risolvere le
  contraddizioni: mettile in fila e falle diventare domande.
- **Domande utili**: una cosa per domanda, la risposta deve poter essere un numero,
  un sì/no o una scelta tra opzioni che proponi tu. Ordinale per importanza.
  Al massimo 12: se ne servono di più, tieni le più importanti e dillo.
- Pensa anche a cosa **manca del tutto** e serve per questo tipo di documento:
  per esempio sicurezza e norme, tempi, chi fa cosa, cosa è escluso, come si
  verifica il risultato.

## 4. Chiudi in chat

Scrivi all'utente, in poche righe:

- quanti file hai letto, quante contraddizioni e quante domande hai trovato;
- le **3 domande più importanti**, copiate per esteso;
- come rispondere: in chat (e tu riporti le risposte in `raccolta.md`) oppure
  scrivendole direttamente sotto ogni «Risposta:» nel file;
- il passo dopo: quando le risposte ci sono, `/scaletta`.

Se l'utente risponde in chat, **riporta ogni risposta sotto la sua domanda** in
`raccolta.md` e conferma quali domande restano aperte.
