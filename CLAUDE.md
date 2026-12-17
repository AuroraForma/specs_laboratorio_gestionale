# Regole dell'ufficio sviluppo software (esempio: ACME Srl, azienda inventata)

- Scriviamo in italiano, frasi brevi, unità di misura del Sistema Internazionale.
- Il documento che consegniamo è una **specifica dei requisiti software**.
- Il template è `template.typ`: si usano le sue funzioni, non si modifica mai.
- I requisiti funzionali si scrivono come **user story**, con un codice (US1,
  US2…) e la forma «come <ruolo> · voglio <cosa> · per <perché>». Ogni storia
  ha almeno un **criterio di accettazione** «dato · quando · allora», con un
  valore misurabile o un sì/no verificabile.
- I requisiti non funzionali (tempi, funzionamento senza rete, sicurezza, dati,
  dispositivi) hanno un codice RNF1, RNF2… e si scrivono «dato · quando ·
  allora», con un numero.
- La specifica dice sempre: chi usa il sistema (ruoli), quali dati si importano
  e da dove, con quali sistemi si collega, cosa è fuori perimetro.
- I PDF vanno in `pdf/` e portano la versione nel nome: `specifica_v1.0.pdf`.
- Nei documenti si usano i dati reali presi dalle fonti (persone, clienti,
  codici).
