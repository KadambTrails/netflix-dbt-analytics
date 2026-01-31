with source as (
        select * from {{ source('NETFLIXDBT', 'RAW_TAGS') }}
  ),
  renamed as (
      select
          {{ adapter.quote("USERID") }},
        {{ adapter.quote("MOVIEID") }},
        {{ adapter.quote("TAG") }},
        {{ adapter.quote("TIMESTAMP") }}

      from source
  )
  select * from renamed
    