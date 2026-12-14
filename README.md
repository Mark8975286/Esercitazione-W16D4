# Esercitazione dbt e Power BI - dataset Chinook

Analisi delle vendite del dataset Chinook, con modelli dbt per la preparazione dei dati e un report Power BI.

## Contenuto del repository

Tutti i file si trovano nella cartella esercitazione-chinook.

- esercitazione-chinook/DBT/: modelli di staging (stg_invoice, stg_invoice_line, stg_track), file YAML con sorgenti e test generici, e un test singolare nella cartella tests/. I modelli sono scritti e descritti, ma non eseguiti.
- esercitazione-chinook/PowerBi/chinook.pbix: report Power BI con modello dati a stella, misure DAX, visual Python e pagine di analisi (panoramica, vendite, clienti, documentazione).
- esercitazione-chinook/Docs/: documentazione delle fasi in formato Markdown (fase1_dbt.md, fase2_power_query.md, fase4_dax.md, fase5_python.md, fase6_service.md).

## Dati

I dati sono importati nel file chinook.pbix in modalità Import. La cartella dei file CSV originali non è inclusa nel repository.

## Indicatori principali

- Fatturato: 2.328,60
- Brani venduti: 2.240
- Prezzo medio: 1,04
- Clienti attivi: 59
