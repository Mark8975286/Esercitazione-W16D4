# Fase 2 – Importazione e trasformazione con Power Query

## 2.1 Importazione

I dati provengono dal database di esempio Chinook, scaricato dal sito
https://chinook.demodb.dev/downloads/ in formato CSV, un file per ogni tabella.
Il dataset descrive un negozio di musica digitale: vendite, brani, album,
artisti, generi, clienti e dipendenti.

In Power BI Desktop, tramite Recupera dati → Testo/CSV, sono state importate
9 tabelle: Invoice, InvoiceLine, Track, Album, Artist, Genre, MediaType,
Customer ed Employee.

Sono state escluse le tabelle Playlist e PlaylistTrack: descrivono come il
negozio organizza i brani nelle playlist e non riguardano le vendite.
Inoltre PlaylistTrack crea una relazione molti-a-molti con Track, che nel
modello a stella rischierebbe di duplicare i valori delle vendite.
I file sono comunque presenti nella cartella data del repository.

Le query sono state rinominate togliendo il prefisso "chinook "
(es. "chinook Invoice" → "Invoice") per avere nomi di tabella più leggibili
nel modello e nei report.

## 2.2 Struttura e tipi di dato

Al primo caricamento la colonna UnitPrice di InvoiceLine mostrava il valore
99 invece di 0.99. Il motivo è che i file CSV usano il punto come separatore
decimale, mentre Power BI, con le impostazioni italiane, lo interpretava come
separatore delle migliaia. Il problema è stato risolto impostando, in
File → Opzioni → File corrente → Impostazioni internazionali, le
impostazioni locali di importazione su Inglese (Stati Uniti), e reimportando
la tabella.

Power Query ha rilevato automaticamente InvoiceDate (Invoice) e BirthDate e
HireDate (Employee) come Data/ora, ma l'orario era sempre 00:00 e quindi non
informativo. Le colonne sono state convertite in Data con un passaggio
aggiuntivo. Modificando direttamente il passaggio automatico di conversione
comparivano invece valori Error; aggiungendo un passaggio separato la
conversione è avvenuta correttamente.

Gli altri tipi sono stati verificati colonna per colonna e risultano coerenti
con il contenuto: gli ID sono numeri interi, i prezzi numeri decimali, i nomi
testo. PostalCode e Phone sono correttamente di tipo testo: non servono per
calcoli e possono contenere lettere, spazi o simboli.

## 2.3 Valori mancanti e duplicati

Per il controllo sono stati attivati, nella scheda Visualizza di Power Query,
Qualità colonne e Distribuzione colonne, con la profilatura basata
sull'intero set di dati.

Valori mancanti rilevati:
- Invoice: BillingState 49%, BillingPostalCode 7%
- Customer: Company 83%, Fax 80%, State 49%, PostalCode 7%, Phone 2%
- Track: Composer 32%
- Employee: ReportsTo 12%
- InvoiceLine, Album, Artist, Genre, MediaType: nessun valore mancante

Questi valori mancanti non sono errori di caricamento:
- State e BillingState sono vuoti per i clienti di Paesi che nel dataset non
  riportano stato o provincia (es. Norvegia);
- Company, Fax, Phone e PostalCode sono campi facoltativi dell'anagrafica
  (es. Company è vuota per i clienti privati);
- Composer non è indicato per circa un brano su tre nella sorgente;
- ReportsTo è vuoto solo per il General Manager, che non ha un responsabile.
Per questo nessuna riga è stata eliminata: si tratta di vendite e clienti
reali, e rimuoverli avrebbe alterato i totali.

In nessuna tabella sono stati rilevati valori Error.

Duplicati: in ogni tabella la colonna ID (chiave primaria) ha un numero di
valori distinti uguale al numero di valori univoci e al numero di righe
(es. InvoiceLineId: 2.240 distinti, 2.240 univoci). Non ci sono quindi
righe duplicate. Le chiavi esterne, come InvoiceId e TrackId in InvoiceLine,
si ripetono correttamente, perché una fattura contiene più brani e un brano
può essere venduto più volte.

Altre verifiche:
- in InvoiceLine la colonna Quantity vale sempre 1: ogni riga corrisponde
  alla vendita di un singolo brano;
- le fatture coprono il periodo dal 01/01/2021 al 22/12/2025.

## 2.4 Colonne rimosse e aggiunte

Per ogni tabella è stato valutato se le colonne fossero utili alle analisi
richieste (vendite, prodotti, clienti, tempo). Sono state rimosse le colonne
duplicate, quelle non utili all'analisi e i dati personali non necessari,
secondo il principio di minimizzazione dei dati.

Invoice – mantenute InvoiceId, CustomerId, InvoiceDate
- Rimosse BillingAddress, BillingCity, BillingState, BillingCountry,
  BillingPostalCode: duplicano l'indirizzo già presente in Customer, collegata
  tramite CustomerId.
- Rimossa Total: è un valore calcolato (somma di UnitPrice × Quantity delle
  righe della fattura). Usandola nei filtri per genere o brano darebbe
  risultati errati, perché una fattura può contenere brani di generi diversi.
  Le vendite vengono quindi calcolate da InvoiceLine.

InvoiceLine – nessuna colonna rimossa
- Tutte necessarie: InvoiceLineId, InvoiceId e TrackId sono chiavi;
  UnitPrice è il prezzo effettivamente pagato al momento della vendita.
- Quantity è mantenuta anche se vale sempre 1, perché fa parte della formula
  dell'incasso (UnitPrice × Quantity) e rende il calcolo corretto anche in
  caso di acquisti multipli.

Track – rimosse Bytes e Composer
- Bytes (dimensione del file) non serve all'analisi delle vendite.
- Composer non è richiesto dalle analisi ed è vuoto nel 32% dei casi.
- Mantenuta Milliseconds per analizzare la durata dei brani.
- Mantenuta UnitPrice: è il prezzo di listino, diverso dal prezzo di vendita
  presente in InvoiceLine.

Customer – rimosse Address, State, PostalCode, Phone, Fax, Email
- Non servono all'analisi e sono dati personali o di contatto; per l'analisi
  geografica bastano City e Country.
- Nella colonna Company le celle vuote sono state sostituite con null.
- Aggiunta la colonna condizionale "Tipo cliente": Privato se Company è
  null, altrimenti Azienda. Permette di segmentare i clienti.
- Company è stata mantenuta per analizzare gli acquisti delle singole aziende.

Employee – mantenute EmployeeId, FirstName, LastName, Title, ReportsTo
- Rimossi i dati personali (BirthDate, Address, City, State, Country,
  PostalCode, Phone, Fax, Email).
- Rimossa HireDate: tutte le assunzioni (2002–2004) sono precedenti al
  periodo delle vendite (2021–2025), quindi non è utile per questa analisi.
- La tabella serve per analizzare le vendite per venditore, tramite il
  collegamento Customer.SupportRepId → Employee.EmployeeId.

Album, Artist, Genre, MediaType – nessuna colonna rimossa
- Contengono solo chiavi e nomi descrittivi, tutti necessari.

## 2.5 Ridenominazioni

Tabelle: le query sono state rinominate togliendo il prefisso "chinook "
(es. "chinook Invoice" → "Invoice").

Colonne: quattro tabelle avevano una colonna chiamata "Name" e due una
colonna "Title" (Album e Employee). Nei report questi nomi sarebbero stati
ambigui, quindi sono stati resi univoci:
- Track.Name → TrackName
- Artist.Name → ArtistName
- Genre.Name → GenreName
- MediaType.Name → MediaTypeName
- Album.Title → AlbumTitle
(Employee.Title, che indica il ruolo del dipendente, è rimasta invariata.)

## Riepilogo
Dopo la pulizia il modello contiene 9 tabelle con tipi di dato verificati,
nessun valore Error, nessun duplicato sulle chiavi primarie e solo le
colonne necessarie all'analisi.


3.1 Tabelle dei fatti e dimensionali

La tabella dei fatti è InvoiceLine: ogni riga rappresenta un brano venduto
all'interno di una fattura e contiene le misure dell'analisi (UnitPrice,
Quantity). Le altre tabelle sono dimensioni, perché descrivono il contesto
delle vendite: Track (il brano), Album, Artist, Genre e MediaType (le
caratteristiche del brano), Customer (il cliente), Employee (il venditore)
e Invoice (la fattura, con data e cliente).

Invoice è trattata come dimensione e non come fatto: non contiene importi
da sommare, perché il Total è stato escluso per evitare doppi conteggi.
È collegata a InvoiceLine dal lato "uno" della relazione, perché una fattura
contiene più righe.

La catena Track → Album → Artist è uno snowflake: una dimensione collegata ad
altre dimensioni. È una scelta accettabile, perché conserva la struttura
originale del database senza duplicare i nomi degli artisti in ogni brano.

## 3.2 Chiavi primarie ed esterne

Le chiavi primarie sono: InvoiceLineId, InvoiceId, TrackId, AlbumId, ArtistId,
GenreId, MediaTypeId, CustomerId, EmployeeId.
Le chiavi esterne collegano il fatto alle dimensioni: InvoiceLine.InvoiceId,
InvoiceLine.TrackId, Invoice.CustomerId, Customer.SupportRepId, Track.AlbumId,
Track.GenreId, Track.MediaTypeId, Album.ArtistId.

## 3.3 Struttura

Il modello segue uno schema a stella con tabella dei fatti InvoiceLine.
Le relazioni sono tutte molti a uno, con direzione del filtro singola, dal
lato dimensione verso il fatto. Fa eccezione la catena Track → Album → Artist,
che è uno snowflake.

## 3.4 Tabella calendario

La tabella Calendario è creata con CALENDAR dal 01/01/2021 al 31/12/2025,
che coprono l'intero periodo delle fatture. È contrassegnata come tabella
delle date sulla colonna Date e collegata a Invoice.InvoiceDate.

## 3.5 Cardinalità e direzione dei filtri

Tutte le relazioni sono verificate: il lato "uno" è sempre la dimensione o il
calendario, il lato "molti" è sempre la tabella che contiene la chiave esterna.
La direzione del filtro è singola, dalla dimensione verso il fatto, per evitare
ambiguità e doppi conteggi.

