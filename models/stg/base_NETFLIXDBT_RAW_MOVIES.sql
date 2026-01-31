with source as (
        select * from {{ source('NETFLIXDBT', 'RAW_MOVIES') }}
  ),
  renamed as (
      select
          {{ adapter.quote("MOVIEID") }},
        {{ adapter.quote("TITLE") }},
        {{ adapter.quote("GENRES") }}

      from source
  )
  select * from renamed
    