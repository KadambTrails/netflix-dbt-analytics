select a.genre, avg(b.average_rating) average_rating, max(b.average_rating) max_rating,sum(b.total_ratings) total_ratings
from {{ ref('int_movie_genres_flattened')}} a 
join {{ref('int_movie_ratings_aggregated')}} b on a.movieId = b.movieId
group by a.genre