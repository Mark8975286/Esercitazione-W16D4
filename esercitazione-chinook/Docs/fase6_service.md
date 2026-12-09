# Fase 6 – Power BI Service (teoria)

## 6.1 Power BI Desktop e Power BI Service

Power BI Desktop è l'applicazione installata sul computer. Serve a importare i dati, costruire il modello, scrivere le misure DAX e creare i visual. Il lavoro si salva in un file .pbix.

Power BI Service è la piattaforma online. Serve a pubblicare i report, condividerli con altre persone, organizzarli in aree di lavoro e programmarne l'aggiornamento.

## 6.2 Aree di lavoro (workspace)

Un workspace è uno spazio condiviso nel Service che raccoglie report, set di dati e dashboard. Serve a tenere ordinati i contenuti e a dare accesso a un gruppo di persone con ruoli diversi, ad esempio chi può modificare e chi può solo visualizzare.

## 6.3 Pubblicazione di un file PBIX

Dal Desktop, con il pulsante Pubblica nella scheda Home, si sceglie il workspace di destinazione. Power BI carica nel Service il report e il modello contenuti nel file .pbix.

Il file caricato non si aggiorna da solo: per i dati aggiornati si configura un aggiornamento pianificato nel Service, che legge di nuovo la fonte.

## 6.4 Import e DirectQuery

Con la modalità Import i dati vengono copiati nel modello di Power BI e restano lì fino al successivo aggiornamento. Le interazioni con il report sono rapide, ma i dati sono aggiornati solo fino all'ultimo refresh.

Con la modalità DirectQuery il modello non copia i dati: ogni interazione con il report invia una query alla fonte. I dati sono più aggiornati, ma le prestazioni dipendono dalla fonte.

Il progetto usa la modalità Import, perché i dati Chinook sono file CSV caricati nel modello.

## 6.5 Condivisione

Un report pubblicato in un workspace può essere condiviso dando accesso al workspace, oppure condividendo il singolo report con un link o con un elenco di utenti. L'accesso dipende dai ruoli assegnati e dalle licenze degli utenti.