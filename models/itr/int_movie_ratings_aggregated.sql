with ratings as (select * from {{ref('base_NETFLIXDBT_RAW_RATING')}}),
aggregated as (
    select
        movieId,
        count(*) as total_ratings,
        avg(rating) as average_rating,
        min(rating) as min_rating,
        max(rating) as max_rating
    from ratings
    group by movieId
)

select * from aggregated