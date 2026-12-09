-- assert_invoice_total_matches_lines.sql
-- Test singolare: per ogni fattura, il totale registrato (Total)
-- deve essere uguale alla somma di unit_price * quantity delle sue righe.
-- Il test restituisce le fatture in cui i due valori NON coincidono:
-- 0 righe = test superato.
-- Total è letto dalla sorgente grezza perché in stg_invoice non è incluso.

with righe as (
    select
        invoice_id,
        sum(unit_price * quantity) as totale_righe
    from {{ ref('stg_invoice_line') }}
    group by invoice_id
)

select
    i.InvoiceId,
    i.Total,
    r.totale_righe
from {{ source('chinook', 'Invoice') }} as i
left join righe as r
    on i.InvoiceId = r.invoice_id
where r.totale_righe is null
   or abs(i.Total - r.totale_righe) > 0.01