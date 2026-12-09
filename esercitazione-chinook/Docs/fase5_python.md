## 5.1 Configurazione di Python

Python è fornito dalla distribuzione Anaconda, che include pandas e matplotlib.
Percorso dell'interprete: C:\Users\maste\anaconda3\python.exe
Verifica: python -c "import pandas, matplotlib; print('ok')" restituisce ok.

## 5.2 Visual Python – Vendite

Ho inserito un visual Python nella Vista report, con Anno (tabella Calendario) e Fatturato nell'area Valori. Lo script ordina i dati per anno e disegna un grafico a barre con matplotlib: una barra per ciascun anno, dal 2021 al 2025.

Il grafico riporta gli stessi valori della tabella di verifica del punto 4.5 (per esempio circa 450 nel 2021 e circa 481 nel 2022), con titolo "Fatturato per anno" e asse delle ordinate in euro.

## 5.3 Visual Python – Prodotti

Ho inserito un secondo visual Python con GenreName (tabella Genre) e Brani venduti (misura) nell'area Valori. Lo script ordina i generi per numero di brani venduti e disegna un grafico a barre orizzontali con matplotlib, con il genere più venduto in alto.

Dal grafico si vede che Rock è il genere con più brani venduti, seguito da Latin e Metal. I generi con meno brani venduti compaiono in fondo alla lista.

## 5.4 Visual Python – Clienti

Ho inserito un visual Python con Country (tabella Customer) e Fatturato nell'area Valori. Lo script ordina i paesi per fatturato, prende i primi dieci e disegna un grafico a barre verticali con matplotlib. Le etichette dei paesi sono inclinate per restare leggibili.

Dal grafico si vede che gli Stati Uniti sono il paese con il fatturato più alto, seguiti da Canada e Francia.

## 5.5 Visual Python – Tempo

Ho inserito un visual Python con Anno (tabella Calendario), Fatturato e Fatturato anno precedente nell'area Valori. Lo script ordina i dati per anno e disegna due linee con matplotlib: una per l'anno corrente e una per l'anno precedente, con un punto per ogni anno.

Nel 2021 la linea dell'anno precedente non compare, perché nel modello non ci sono dati del 2020. Dal grafico si vede che la linea dell'anno precedente, spostata di un anno, ricalca quella dell'anno corrente, come previsto dalla misura SAMEPERIODLASTYEAR.