with movies as (
    select * from {{ ref('base_NETFLIXDBT_RAW_MOVIES') }}
)

select
    movieid,
    f.value::string as genre
from movies,
lateral flatten(input => split(genres, '|')) f