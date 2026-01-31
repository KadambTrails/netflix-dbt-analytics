with scores as (
    select * from {{ ref('base_NETFLIXDBT_RAW_GENOMESCORES') }}
),
tags as (
    select * from {{ ref('base_NETFLIXDBT_RAW_GENOMETAGS') }}
)

select
    s.movieid,
    t.tag,
    s.relevance
from scores s
join tags t on s.tagid = t.tagid
where s.relevance > 0.8  