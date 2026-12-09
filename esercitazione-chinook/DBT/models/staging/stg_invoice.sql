sql
-- stg_invoice.sql
-- Staging della tabella Invoice: testata delle fatture
-- Colonne Billing escluse: duplicano l'indirizzo presente in Customer
-- Total escluso: valore calcolato dalle righe di InvoiceLine

select
    InvoiceId                    as invoice_id,
    CustomerId                   as customer_id,
    cast(InvoiceDate as date)    as invoice_date
from {{ source('chinook', 'Invoice') }}