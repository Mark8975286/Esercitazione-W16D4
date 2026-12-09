-- stg_invoice_line.sql
-- Staging della tabella InvoiceLine: righe di vendita (un brano per riga)
-- Tutte le colonne sono mantenute: chiavi (invoice_line_id, invoice_id, track_id)
-- e valori necessari al calcolo dell'incasso (unit_price, quantity)
-- unit_price: convertito in decimale con 2 cifre, è il prezzo pagato al momento della vendita
-- quantity: nel dataset vale sempre 1, ma è mantenuta perché fa parte
--           della formula dell'incasso (unit_price * quantity)

select
    InvoiceLineId                      as invoice_line_id,
    InvoiceId                          as invoice_id,
    TrackId                            as track_id,
    cast(UnitPrice as decimal(10,2))   as unit_price,
    Quantity                           as quantity
from {{ source('chinook', 'InvoiceLine') }}