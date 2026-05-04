{{config(materialized='view')}}

WITH src_players AS(
    SELECT * FROM {{source('kaggle','players')}}
),

renamed_casted AS(
    SELECT
        nflid AS player_id,
        height,
        weight,
        birthdate,
        collegename,
        position,
        displayname AS name
    FROM src_players
)

SELECT * FROM renamed_casted