with movies as (select * from {{ ref('base_NETFLIXDBT_RAW_MOVIES') }} ),
final as (
    select
        movieId,
        title,
        genres,
        regexp_substr(title, '\\((\\d{4})\\)', 1, 1, 'e')::int as release_year,
        trim(regexp_replace(title, '\\(\\d{4}\\)', '')) as clean_movie_title
    from movies
)

select * from final