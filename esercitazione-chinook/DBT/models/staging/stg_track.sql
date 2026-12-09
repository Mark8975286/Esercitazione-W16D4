sql
-- stg_track.sql
-- Staging della tabella Track: catalogo dei brani
-- Bytes escluso: dimensione del file, non utile all'analisi
-- Composer escluso: non richiesto dall'analisi e vuoto in circa un terzo dei brani

select
    TrackId                            as track_id,
    Name                               as track_name,
    AlbumId                            as album_id,
    GenreId                            as genre_id,
    MediaTypeId                        as media_type_id,
    Milliseconds                       as milliseconds,
    cast(UnitPrice as decimal(10,2))   as list_price
from {{ source('chinook', 'Track') }}