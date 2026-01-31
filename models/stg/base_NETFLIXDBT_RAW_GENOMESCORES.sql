with source as (
        select * from {{ source('NETFLIXDBT', 'RAW_GENOMESCORES') }}
  ),
  renamed as (
      select
          {{ adapter.quote("MOVIEID") }},
        {{ adapter.quote("TAGID") }},
        {{ adapter.quote("RELEVANCE") }}

      from source
  )
  select * from renamed
    