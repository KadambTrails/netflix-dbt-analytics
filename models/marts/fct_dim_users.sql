{%
    set labels = [
        {"label":"Cinephile", "min_ratings":100, "min_tenure":365},
        {"label":"Casual Viewer", "min_ratings":20, "min_tenure":90},
        {"label":"Newcomer", "min_ratings":5, "min_tenure":30}
    ]
%}

{%

    set user_behaviour = [
        {"label":"Critical Reviewer", "min_rating":0.0, "max_rating":2.5},
        {"label":"Balanced Viewer", "min_rating":2.5, "max_rating":4.0},
        {"label":"Positive Reviewer", "min_rating":4.0, "max_rating":5.0}
    ]
%}


with user_stats as (select * from {{ ref('int_user_behavior_summary') }}),
final as (
    select
        us.*,
        case
            {% for label in labels %}
                when us.total_ratings >= {{ label.min_ratings }} and us.tenure_days >= {{ label.min_tenure }} 
                then '{{ label.label }}'
            {% endfor %}
            else 'Occasional Viewer'
        end as user_segment,
        case {% for behaviour in user_behaviour %}
            when us.avg_rating_given between {{ behaviour.min_rating }} and {{ behaviour.max_rating }} 
            then '{{ behaviour.label }}'
            {% endfor %}
            else 'Neutral Viewer'
        end as user_behaviour_label
    from user_stats us
)

select * from final order by avg_rating_given asc 