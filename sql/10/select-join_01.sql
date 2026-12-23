SELECT
    character_id,
    characters.name, -- ◀ 注目
    level,
    jobs.job_id, -- ◀ 注目
    jobs.name, -- ◀ 注目
    attack_gain
FROM
    characters
    INNER JOIN jobs ON characters.job_id = jobs.job_id;

-- ◀ 注目