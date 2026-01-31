select mv.*, rt.total_ratings, rt.average_rating, rt.min_rating, rt.max_rating
from {{ ref('int_movies_parsed') }} mv 
left join {{ ref('int_movie_ratings_aggregated') }} rt 
on mv.movieId = rt.movieId
order by release_year desc, average_rating desc