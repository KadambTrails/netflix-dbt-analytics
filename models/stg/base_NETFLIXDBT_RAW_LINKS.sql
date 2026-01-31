with source as (
        select * from {{ source('NETFLIXDBT', 'RAW_LINKS') }}
  ),
  renamed as (
      select
          {{ adapter.quote("MOVIEID") }},
        {{ adapter.quote("IMDBID") }},
        {{ adapter.quote("TMDBID") }}

      from source
  )
  select * from renamed
    