with ratings as (
    select * from {{ ref('base_NETFLIXDBT_RAW_RATING') }}
)

select
    userid,
    count(movieid) as total_ratings,
    avg(rating) as avg_rating_given,
    to_timestamp(min(timestamp)) as first_rating_at,
    to_timestamp(max(timestamp)) as last_rating_at,
    datediff(
            'day', 
            to_timestamp(min(timestamp)), 
            to_timestamp(max(timestamp))
        ) as tenure_days
from ratings
group by 1