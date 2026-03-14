{% set congigs = [
    {
        "table" : "AIRBNB.SILVER.SILVER_BOOKINGS",
        "columns" : "SILVER_bookings.*",
        "alias" : "SILVER_bookings"
    },
    {
        "table" : "AIRBNB.SILVER.SILVER_LISTINGS",
        "columns" : "SILVER_listings.HOST_ID, SILVER_listings.property_type, SILVER_listings.room_type, SILVER_listings.city, SILVER_listings.country, SILVER_listings.accommodates, SILVER_listings.bedrooms, SILVER_listings.bathrooms, SILVER_listings.price_per_night, SILVER_listings.price_per_night_tag",
        "alias" : "SILVER_listings",
        "join_condition" : "SILVER_bookings.listing_id = SILVER_listings.listing_id"
    },
    {
        "table" : "AIRBNB.SILVER.SILVER_HOSTS",
        "columns" : "SILVER_hosts.HOST_NAME, SILVER_hosts.HOST_SINCE, SILVER_hosts.IS_SUPERHOST, SILVER_hosts.RESPONSE_RATE, SILVER_hosts.CREATED_AT AS HOST_CREATED_AT",
        "alias" : "SILVER_hosts",
        "join_condition" : "SILVER_listings.HOST_ID = SILVER_hosts.host_id"
    }
] %}

SELECT  
{% for config in congigs %}
    {{ config.columns }}{% if not loop.last %},{% endif %}
{% endfor %}
FROM 
{% for config in congigs %}
{% if loop.first %}
{{config['table']}} AS {{config['alias']}}
{% else %}
LEFT JOIN {{config['table']}} AS {{config['alias']}} ON {{config['join_condition']}}
{% endif %}
{% endfor %}

