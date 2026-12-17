// template.typ — template di esempio, NEUTRO (azienda inventata: ACME Srl).
// In aula si usa «il vostro template», preparato prima del corso.
//
// Funzioni per i documenti:
//   specifica(...)        apre il documento: frontespizio, storico, indice, intestazione
//   requisito(...)        un requisito con codice e criterio «dato · quando · allora»
//   storia(...)           una user story «come · voglio · per» con i criteri di accettazione
//   da-decidere(...)      un valore ancora aperto, ben visibile
//   nota(...)             riquadro: tipo "info", "attenzione", "positivo", "critico"
//   tabella(...)          tabella con l'intestazione aziendale
//   figura(...)           immagine con didascalia (o un riquadro vuoto da riempire)
//   glossario(...)        termini e significati
//   firme(...)            spazi per le firme di approvazione
// Funzione per i documenti finti delle esercitazioni:
//   documento(...)

// ── Colori e font ────────────────────────────────────────────────────────────
#let rosso = rgb("#C8102E")
#let rosso-scuro = rgb("#9E0C24")
#let chiaro = rgb("#FDEEE6")
#let grigio = luma(100)
#let linea = luma(210)
#let font = ("Helvetica Neue", "Helvetica", "Arial")

#let logo = box(fill: rosso, inset: (x: 7pt, y: 4pt), radius: 2pt,
  text(fill: white, weight: "bold", tracking: 1.5pt, size: 11pt)[ACME])

// ── Tabella ──────────────────────────────────────────────────────────────────
// tabella(("Dato", "Valore"), [Lunghezza], [12 m], [Portata], [50 kg/m])
#let tabella(intestazioni, colonne: auto, ..celle) = {
  let n = intestazioni.len()
  set par(justify: false)
  block(width: 100%, breakable: true, table(
    columns: if colonne == auto { (1fr,) * n } else { colonne },
    stroke: (x, y) => (bottom: if y == 0 { 1pt + rosso } else { .5pt + linea }),
    fill: (x, y) => if y == 0 { chiaro } else if calc.even(y) { luma(248) },
    inset: (x: 7pt, y: 6pt),
    align: left + horizon,
    table.header(..intestazioni.map(t => text(weight: "bold", fill: rosso-scuro, size: 9pt, t))),
    ..celle.pos().map(c => text(size: 9.5pt, c)),
  ))
}

// ── Il documento: frontespizio, storico, indice, intestazione ────────────────
// I parametri autore, approvato, storico e indice sono facoltativi: senza
// storico il documento parte con il riquadro del titolo, senza frontespizio.
// storico: ((versione: "1.0", data: "...", autore: "...", modifiche: [...]), ...)
#let specifica(progetto: "", versione: "", destinatario: "", data: "",
  autore: "", approvato: "", storico: (), indice: auto, tipo: "Specifica dei requisiti",
  body) = {
  set document(title: progetto)
  set text(font: font, size: 10pt, lang: "it")
  set par(justify: true, leading: .7em)
  set heading(numbering: "1.")
  show heading.where(level: 1): it => block(above: 1.4em, below: .9em,
    text(size: 13pt, weight: "bold", fill: rosso-scuro, it))
  show heading.where(level: 2): it => block(above: 1.1em, below: .7em,
    text(size: 11pt, weight: "bold", it))
  show figure.caption: it => text(size: 8.5pt, fill: grigio, it)
  show outline.entry.where(level: 1): it => strong(it)

  let con-frontespizio = storico.len() > 0
  let mostra-indice = if indice == auto { con-frontespizio } else { indice }

  set page(paper: "a4", margin: (x: 2cm, top: 2.6cm, bottom: 2.2cm),
    header: context if not con-frontespizio or counter(page).get().first() > 1 {
      grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
        logo, text(size: 8pt, fill: luma(90))[#progetto · v#versione])
    },
    footer: context grid(columns: (1fr, auto),
      text(size: 7.5pt, fill: luma(120))[ACME Srl · documento riservato · per #destinatario],
      text(size: 7.5pt, fill: luma(120))[pag. #counter(page).display() di #counter(page).final().first()]))

  if con-frontespizio {
    // frontespizio
    logo
    v(5cm)
    text(size: 9pt, fill: rosso, weight: "bold")[#tipo]
    v(4pt)
    text(size: 26pt, weight: "bold")[#progetto]
    v(10pt)
    line(length: 4cm, stroke: 2pt + rosso)
    v(14pt)
    grid(columns: (3.2cm, 1fr), row-gutter: 7pt,
      text(fill: grigio)[Versione], [#versione],
      text(fill: grigio)[Data], [#data],
      text(fill: grigio)[Destinatario], [#destinatario],
      ..if autore != "" { (text(fill: grigio)[Redatto da], [#autore]) },
      ..if approvato != "" { (text(fill: grigio)[Approvato da], [#approvato]) },
    )
    v(1fr)
    text(size: 10pt, weight: "bold", fill: rosso-scuro)[Storico delle revisioni]
    v(4pt)
    tabella(("Versione", "Data", "Autore", "Modifiche"), colonne: (2cm, 3.6cm, 3.4cm, 1fr),
      ..storico.map(r => (r.versione, r.data, r.at("autore", default: ""), r.modifiche)).flatten())
    pagebreak()
  } else {
    block(width: 100%, fill: chiaro, inset: 12pt, radius: 3pt, {
      text(size: 8pt, tracking: 1.5pt, fill: rosso)[#upper(tipo)]
      v(2pt)
      text(size: 18pt, weight: "bold")[#progetto]
      v(2pt)
      text(size: 9pt, fill: luma(70))[Versione #versione · #data · per #destinatario]
    })
    v(10pt)
  }

  if mostra-indice {
    outline(title: text(size: 13pt, fill: rosso-scuro)[Indice], indent: 1.2em)
    pagebreak()
  }
  body
}

// ── Un requisito: codice, titolo e criterio «dato, quando, allora» ───────────
#let requisito(codice, titolo, dato: "", quando: "", allora: "") = block(
  width: 100%, breakable: false, stroke: (left: 3pt + rosso), inset: (left: 10pt, y: 6pt), below: 10pt, {
    text(weight: "bold", fill: rosso)[#codice] + h(6pt) + text(weight: "bold")[#titolo]
    v(4pt)
    grid(columns: (52pt, 1fr), row-gutter: 5pt,
      text(fill: grigio)[Dato], dato,
      text(fill: grigio)[Quando], quando,
      text(fill: grigio)[Allora], allora)
  })

// ── Una user story: chi, cosa, perché, e i criteri di accettazione ─────────
// storia("US1", [Chiudere un intervento],
//   come: [tecnico], voglio: [firmare il rapportino sul telefono], per: [non usare la carta],
//   criteri: (([il tecnico ha finito il lavoro], [il cliente firma], [il PDF parte entro 5 min]),))
#let storia(codice, titolo, come: "", voglio: "", per: "", criteri: ()) = block(
  width: 100%, breakable: false, stroke: (left: 3pt + rosso), inset: (left: 10pt, y: 6pt), below: 10pt, {
    text(weight: "bold", fill: rosso)[#codice] + h(6pt) + text(weight: "bold")[#titolo]
    v(4pt)
    block(fill: chiaro, inset: (x: 8pt, y: 6pt), radius: 2pt, width: 100%,
      grid(columns: (52pt, 1fr), row-gutter: 5pt,
        text(fill: grigio)[Come], come,
        text(fill: grigio)[Voglio], voglio,
        text(fill: grigio)[Per], per))
    if criteri.len() > 0 {
      v(4pt)
      text(size: 8.5pt, weight: "bold", fill: rosso-scuro)[Criteri di accettazione]
      for (i, c) in criteri.enumerate() {
        v(3pt)
        grid(columns: (18pt, 52pt, 1fr), row-gutter: 4pt,
          text(fill: grigio, size: 9pt)[#(i + 1).], text(fill: grigio)[Dato], c.at(0),
          [], text(fill: grigio)[Quando], c.at(1),
          [], text(fill: grigio)[Allora], c.at(2))
      }
    }
  })

// ── Un valore ancora da decidere: resta visibile nel PDF ─────────────────────
// da-decidere("D3")  oppure  da-decidere("D3", [pendenza massima del tratto])
#let da-decidere(codice, testo: none) = box(
  fill: rgb("#FFF3C4"), inset: (x: 4pt, y: 2pt), outset: (y: 1pt), radius: 2pt,
  text(weight: "bold", fill: rgb("#7A5A00"))[DA DECIDERE: #codice#if testo != none [ · #testo]])

// ── Note ─────────────────────────────────────────────────────────────────────
#let _note = (
  info: (rgb("#1F5FA8"), rgb("#EAF1FA"), "Nota"),
  attenzione: (rgb("#B26A00"), rgb("#FFF4E0"), "Attenzione"),
  positivo: (rgb("#2E7D32"), rgb("#EAF5EA"), "Conferma"),
  critico: (rosso, chiaro, "Critico"),
)
// nota(tipo: "attenzione", titolo: "Pendenza")[Il verbale indica 9°, la procedura ne ammette 6°.]
#let nota(tipo: "info", titolo: none, corpo) = {
  let (colore, sfondo, predefinito) = _note.at(tipo)
  block(width: 100%, breakable: false, fill: sfondo, stroke: (left: 3pt + colore),
    inset: (x: 10pt, y: 8pt), radius: (right: 3pt), below: 10pt, {
      text(weight: "bold", fill: colore, size: 9.5pt)[#if titolo == none { predefinito } else { titolo }]
      v(3pt)
      corpo
    })
}

// ── Figura con didascalia ────────────────────────────────────────────────────
// figura("immagini/pianta.png", [Pianta dell'area])  oppure  figura(none, [Pianta])
// Con none disegna un riquadro vuoto, da sostituire con l'immagine vera.
#let figura(immagine, didascalia, larghezza: 100%, altezza: 5cm) = figure(
  if immagine == none {
    block(width: larghezza, height: altezza, fill: luma(246), stroke: (paint: luma(190), dash: "dashed"),
      radius: 3pt, align(center + horizon, text(fill: grigio, size: 9pt)[Immagine da inserire]))
  } else {
    box(stroke: .5pt + linea, image(immagine, width: larghezza))
  },
  caption: didascalia,
)

// ── Glossario ────────────────────────────────────────────────────────────────
// glossario(("Collo", [una cassa piena]), ("Baia", [zona di carico]))
#let glossario(..voci) = grid(columns: (3.5cm, 1fr), row-gutter: 8pt, column-gutter: 10pt,
  ..voci.pos().map(((termine, significato)) => (text(weight: "bold")[#termine], significato)).flatten())

// ── Firme di approvazione ────────────────────────────────────────────────────
// firme("Redatto da", "Approvato da", "Per accettazione del cliente")
#let firme(..ruoli) = block(breakable: false, above: 1.5em, grid(
  columns: (1fr,) * ruoli.pos().len(), column-gutter: 16pt,
  ..ruoli.pos().map(r => {
    text(size: 8.5pt, fill: grigio)[#r]
    v(1.4cm)
    line(length: 100%, stroke: .5pt + luma(120))
    text(size: 7.5pt, fill: grigio)[Nome, data e firma]
  })))

// ── Documenti finti per le esercitazioni (verbali, offerte, bandi) ──────────
// Stessa grafica della specifica; il marchio in alto si cambia con `marchio`
// e `colore` (un bando ha l'ente, non ACME). In alto a destra, piccola, la
// dicitura che il documento è finto: non va mai tolta.
#let fittizio = text(size: 7pt, fill: luma(110))[Documento fittizio per esercitazione – AuroraForma]

#let documento(tipo: "", titolo: "", sotto: "", marchio: "ACME", colore: rosso,
  fondo: chiaro, piede: "", body) = {
  set document(title: titolo)
  set text(font: font, size: 10pt, lang: "it")
  set par(justify: true, leading: .7em)
  let segno = box(fill: colore, inset: (x: 7pt, y: 4pt), radius: 2pt,
    text(fill: white, weight: "bold", tracking: 1.2pt, size: 10pt, marchio))
  set page(paper: "a4", margin: (x: 2cm, top: 2.6cm, bottom: 2.2cm),
    header: grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
      segno, fittizio),
    footer: context grid(columns: (1fr, auto),
      text(size: 7.5pt, fill: luma(120), piede),
      text(size: 7.5pt, fill: luma(120))[pag. #counter(page).display() di #counter(page).final().first()]))
  show heading.where(level: 1): it => block(above: 1.3em, below: .8em,
    text(size: 12pt, weight: "bold", fill: colore, it))
  show heading.where(level: 2): it => block(above: 1em, below: .6em,
    text(size: 10.5pt, weight: "bold", it))
  block(width: 100%, fill: fondo, inset: 12pt, radius: 3pt, {
    text(size: 8pt, tracking: 1.5pt, fill: colore, upper(tipo))
    v(2pt)
    text(size: 17pt, weight: "bold", titolo)
    v(2pt)
    text(size: 9pt, fill: luma(70), sotto)
  })
  v(8pt)
  body
}
