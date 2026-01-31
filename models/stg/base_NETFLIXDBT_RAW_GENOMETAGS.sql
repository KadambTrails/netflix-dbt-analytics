with source as (
        select * from {{ source('NETFLIXDBT', 'RAW_GENOMETAGS') }}
  ),
  renamed as (
      select
          {{ adapter.quote("TAGID") }},
        {{ adapter.quote("TAG") }}

      from source
  )
  select * from renamed
    