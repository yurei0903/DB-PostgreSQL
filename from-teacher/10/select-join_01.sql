SET
  search_path TO w10;

SELECT
  character_id,
  characters.name,
  level,
  jobs.job_id,
  jobs.name,
  attack_gain
FROM
  characters
  INNER JOIN jobs ON characters.job_id = jobs.job_id;
