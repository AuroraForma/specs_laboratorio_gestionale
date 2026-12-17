# Laboratorio: la specifica di un gestionale

Laboratorio dei corsi [AuroraForma](https://auroraforma.it): dal materiale sparso di un
progetto alla **specifica dei requisiti software**, in PDF, con Claude Code e
[Typst](https://typst.app). Il progetto è un gestionale per il servizio di assistenza
sui nastri trasportatori di ACME Srl.

**Tutto è inventato**: aziende, persone, indirizzi, numeri e documenti. I domini email
sono `.example`.

## Cosa c'è

```
CLAUDE.md                 le regole dell'ufficio software di ACME
template.typ              il template dei documenti (con user story e requisiti)
.claude/skills/           i quattro passi: raccolta, scaletta, documento, incongruenze
fonti/
  01-richiesta/           la richiesta dell'assistenza
  02-riunioni-e-appunti/  trascrizione della riunione, appunti dei tecnici
  03-condizioni-e-listino/
  04-dati-attuali/        l'Excel degli interventi, l'export del vecchio programma,
                          un rapportino di carta, la foto di una targhetta
  05-amministrazione/     cosa serve per le fatture
  06-clienti/             un reclamo
  07-fornitori-e-consulenti/  un'offerta di software pronto, un parere privacy
```

Le fonti non sono d'accordo tra loro, apposta: il laboratorio serve a farlo emergere.

## Cosa serve

- [Claude Code](https://claude.com/claude-code)
- [Typst](https://github.com/typst/typst#installation) 0.14 o successivo
- facoltativo: un dettatore (per esempio Wispr Flow), per raccontare il progetto a voce

## I passi

Aprite un terminale in questa cartella e lanciate `claude`.

1. **Il racconto.** Dettate in chat il racconto qui sotto, con parole vostre, e chiedete
   di salvarlo in `racconto.md`.
2. **`/raccolta`**: legge il racconto e tutte le fonti e scrive `raccolta.md`: cosa
   sappiamo, cosa non torna, cosa manca, le domande. Rispondete alle domande in chat.
3. **`/scaletta specifica dei requisiti software`**: scrive `scaletta.md` con le user
   story (come · voglio · per, criteri dato · quando · allora) e i requisiti non
   funzionali. Rileggetela, correggetela, poi dite che è approvata.
4. **`/documento specifica`**: scrive `specifica.typ` con il template e lo compila in
   `pdf/specifica_v1.0.pdf`.
5. **`/incongruenze`**: confronta il documento con tutto il resto e scrive
   `incongruenze.md`. Si correggono solo i punti che approvate voi.

## Il racconto da dettare

> Allora, il progetto è il gestionale per l'assistenza sui nastri, per il nostro
> servizio assistenza, me l'ha chiesto Marta Galli. In pratica oggi fanno tutto
> con un Excel condiviso, i rapportini di carta e il telefono, e perdono le
> chiamate, i rapportini arrivano in ufficio dopo una settimana e Sara in
> amministrazione ricopia tutto a mano per fare le fatture.
>
> Gli impianti sono più di duecento, sono nel vecchio programma ma l'elenco è
> sporco, ci sono doppioni e i clienti scritti in tutti i modi. I codici cliente
> giusti ce li ha la contabilità.
>
> Le cose principali sono: l'elenco degli impianti con lo storico, le chiamate
> dei clienti con chi ci va e quando, un'app per i tecnici per fare il
> rapportino e farlo firmare al cliente sul telefono, le manutenzioni
> programmate, due visite l'anno, e alla fine del mese un file per la
> contabilità con ore, viaggio e ricambi.
>
> I tecnici sono otto, o nove, non ricordo. Luca dice che in tanti stabilimenti
> il telefono non prende, quindi l'app deve funzionare anche senza rete, ma
> questo lo devo capire bene. Vogliono anche fare le foto, ma alcuni clienti non
> vogliono.
>
> Sui fermi impianto le condizioni dicono otto ore, ma Marta mi ha detto che ad
> alcuni clienti hanno promesso meno, a voce. Marta vorrebbe anche vedere dove
> sono i tecnici sulla mappa, e lì non sono sicuro che si possa fare, ho chiesto
> alla consulente privacy.
>
> Roberto, il direttore, ha detto venticinquemila euro e niente abbonamenti, e
> lo vuole pronto per fine marzo. Ho visto anche un software già pronto, Servio,
> ci hanno mandato un'offerta, però è in abbonamento e non va senza rete.
>
> Deve essere semplice, soprattutto per i tecnici. Il magazzino ricambi per ora
> no. E i clienti che vedono i loro interventi, magari più avanti.
