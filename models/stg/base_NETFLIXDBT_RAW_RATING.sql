with source as (
        select * from {{ source('NETFLIXDBT', 'RAW_RATING') }}
  ),
  renamed as (
      select
          {{ adapter.quote("USERID") }},
        {{ adapter.quote("MOVIEID") }},
        {{ adapter.quote("RATING") }},
        {{ adapter.quote("TIMESTAMP") }}

      from source
  )
  select * from renamed
    