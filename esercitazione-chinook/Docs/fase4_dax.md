## 4.1 Misura Fatturato

Fatturato = SUMX(InvoiceLine, InvoiceLine[UnitPrice] * InvoiceLine[Quantity])

Scelta: SUMX calcola il prodotto prezzo × quantità riga per riga, poi somma.
Il valore totale letto in Power BI è 2.328,60.

## 4.2 Misura Brani venduti

Brani venduti = SUM(InvoiceLine[Quantity])

Risultato letto in Power BI: 2.240, uguale al numero di righe di InvoiceLine,
perché Quantity vale sempre 1.

## 4.3 Misura Prezzo medio (con VAR e DIVIDE)

Prezzo medio = VAR totale = [Fatturato]
VAR brani = [Brani venduti]
RETURN DIVIDE(totale, brani)

Le variabili VAR evitano di ripetere il calcolo e rendono la formula leggibile.
DIVIDE gestisce il caso di denominatore zero. Risultato: 1,04.

## 4.4 Misura con CALCULATE

Fatturato 2024 = CALCULATE([Fatturato], YEAR(Calendario[Date]) = 2024)

CALCULATE cambia il contesto del calcolo: prende la misura Fatturato e la
applica solo alle date del 2024, usando la relazione tra Calendario e Invoice.
Risultato letto in Power BI: 477,53.

## 4.5 Time Intelligence

Fatturato anno precedente = CALCULATE([Fatturato], SAMEPERIODLASTYEAR(Calendario[Date]))

SAMEPERIODLASTYEAR sposta il periodo selezionato di un anno indietro, usando
la tabella Calendario marcata come tabella delle date.

Verifica in una tabella con Calendario[Anno] sulle righe:

| Anno | Fatturato | Fatturato anno precedente |
|---|---|---|
| 2021 | 449,46 | (vuoto, nessun dato del 2020) |
| 2022 | 481,45 | 449,46 |
| 2023 | 469,58 | 481,45 |
| 2024 | 477,53 | 469,58 |
| 2025 | 450,58 | 477,53 |
| Totale | 2.328,60 | 1.878,02 (somma 2021–2024) |

Il fatturato di ogni anno, in "anno precedente", coincide con quello dell'anno prima,
e la somma delle annate è uguale al totale del modello.

## 4.6 Misura clienti

Clienti attivi = DISTINCTCOUNT(Invoice[CustomerId])

La misura conta i clienti diversi presenti nelle fatture. Nel modello risultano 59 clienti attivi, e il numero coincide con le righe della tabella Customer: ogni cliente ha almeno un acquisto.