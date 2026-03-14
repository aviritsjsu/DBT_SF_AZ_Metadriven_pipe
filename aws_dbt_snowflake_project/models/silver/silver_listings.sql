{{config(materialized = 'incremental', unique_key = 'listing_id')}}

SELECT listing_id,HOST_ID, property_type, room_type, city , country,
accommodates, bedrooms, bathrooms, price_per_night,
{{tag('price_per_night')}} AS price_per_night_tag,
CREATED_AT
from 
{{ ref('bronze_listings') }}