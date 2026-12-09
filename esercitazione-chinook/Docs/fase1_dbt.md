# Fase 1 – Utilizzo di dbt

## 1.1 Il ruolo di dbt in una pipeline dati

Una pipeline dati porta i dati dalle sorgenti (gestionali, siti, file)
fino ai report, attraverso tre fasi: Extract (estrazione dalle sorgenti),
Load (caricamento dei dati grezzi in un data warehouse) e Transform
(pulizia e preparazione per l'analisi).

dbt (data build tool) si occupa solo della fase di Transform: non estrae
e non carica i dati, ma trasforma con query SQL i dati grezzi già presenti
nel data warehouse, creando tabelle e viste pulite e pronte per l'analisi.
Si colloca quindi tra il caricamento dei dati e gli strumenti di Business
Intelligence come Power BI.

Rispetto a una pulizia fatta solo in Power Query, dbt offre alcuni vantaggi:
- le trasformazioni sono file SQL versionati con Git, quindi ogni modifica
  è tracciata;
- i dati trasformati restano nel database e possono essere riutilizzati da
  più report e da più persone;
- la qualità dei dati è verificata con test automatici, ripetibili ogni
  volta che i dati vengono aggiornati;
- la documentazione è scritta insieme al codice.

Nel caso Chinook, la pulizia descritta nella Fase 2 (scelta delle colonne,
ridenominazioni, conversione dei tipi) potrebbe essere svolta in dbt nei
modelli di staging, lasciando a Power BI il compito di modellare e
visualizzare dati già puliti.

## 1.2 Modelli di staging

Sono stati progettati tre modelli di staging, uno per ciascuna delle tabelle
principali: stg_invoice_line, stg_invoice e stg_track (cartella
dbt/models/staging). Le tabelle grezze sono dichiarate come sorgente nel file
_sources.yml.

Ogni modello è una query SELECT che applica le stesse scelte fatte in Power
Query nella Fase 2:
- selezione delle sole colonne utili (es. in stg_invoice sono escluse le
  colonne Billing e Total, in stg_track Bytes e Composer);
- ridenominazione delle colonne in snake_case (es. InvoiceId → invoice_id);
- conversione dei tipi (es. InvoiceDate in data, UnitPrice in decimale con
  2 cifre).
In stg_track il prezzo è rinominato list_price, per distinguere il prezzo di
listino dal prezzo pagato (unit_price in stg_invoice_line).

Esempio – stg_invoice.sql:

    select
        InvoiceId                    as invoice_id,
        CustomerId                   as customer_id,
        cast(InvoiceDate as date)    as invoice_date
    from {{ source('chinook', 'Invoice') }}

## 1.3 Controlli di qualità

I controlli sono definiti come test dbt: query che cercano righe non valide;
il test è superato se ne trovano zero.

Test generici (file _stg_models.yml):
- unique e not_null sulle chiavi primarie dei tre modelli (invoice_line_id,
  invoice_id, track_id): nessun duplicato e nessuna chiave vuota;
- relationships su stg_invoice_line.invoice_id: ogni riga di vendita deve
  appartenere a una fattura esistente in stg_invoice.

Test singolare (file tests/assert_invoice_total_matches_lines.sql):
- per ogni fattura, il totale registrato (Total) deve essere uguale alla
  somma di unit_price * quantity delle sue righe. Il test segnala anche le
  fatture senza righe di vendita.

## 1.4 Organizzazione e riutilizzo delle trasformazioni

dbt organizza le trasformazioni in modelli: ogni modello è un file .sql con
una sola SELECT, e i modelli sono divisi in livelli (es. staging per la
pulizia di base, poi modelli successivi per unire e aggregare i dati).

Il riutilizzo avviene tramite due funzioni:
- source() indica una tabella grezza caricata dall'esterno;
- ref() indica un altro modello dbt.
Scrivendo ref('stg_invoice_line') invece del nome fisso di una tabella, un
modello o un test riutilizza il lavoro già fatto da un altro modello. dbt usa
questi riferimenti per costruire il grafo delle dipendenze (lineage) e per
eseguire i modelli nell'ordine corretto.

Inoltre:
- ogni trasformazione è scritta una sola volta e riutilizzata da tutti i
  modelli, test e report che ne hanno bisogno;
- i file sono versionati con Git, quindi ogni modifica è tracciata;
- descrizioni e test sono scritti nei file .yml accanto al codice, e dbt può
  generare automaticamente la documentazione (dbt docs).

## Nota
I modelli e i test sono stati progettati ma non eseguiti: la traccia richiede
la progettazione e un esempio di modello dbt.

dbt organizza le trasformazioni in modelli: ogni modello è un file .sql con
una sola SELECT, e i modelli sono divisi in livelli (es. staging per la
pulizia di base, poi modelli successivi per unire e aggregare i dati).

Il riutilizzo avviene tramite due funzioni:
- source() indica una tabella grezza caricata dall'esterno;
- ref() indica un altro modello dbt.
Scrivendo ref('stg_invoice_line') invece del nome fisso di una tabella, un
modello o un test riutilizza il lavoro già fatto da un altro modello. dbt usa
questi riferimenti per costruire il grafo delle dipendenze (lineage) e per
eseguire i modelli nell'ordine corretto.

Inoltre:
- ogni trasformazione è scritta una sola volta e riutilizzata da tutti i
  modelli, test e report che ne hanno bisogno;
- i file sono versionati con Git, quindi ogni modifica è tracciata;
- descrizioni e test sono scritti nei file .yml accanto al codice, e dbt può
  generare automaticamente la documentazione (dbt docs).

## Nota
I modelli e i test sono stati progettati ma non eseguiti: la traccia richiede
la progettazione e un esempio di modello dbt.