CREATE TABLE dim_country (
  country_id SERIAL PRIMARY KEY,
  code CHAR(3) UNIQUE NOT NULL,
  name VARCHAR(100) NOT NULL
);


CREATE TABLE dim_team (
  team_id SERIAL PRIMARY KEY,
  team_name VARCHAR(100) UNIQUE NOT NULL,
  country_id INT NOT NULL,
  FOREIGN KEY (country_id) REFERENCES dim_country(country_id)
);

CREATE TABLE dim_rider (
  rider_id SERIAL PRIMARY KEY,
  bib INT UNIQUE NOT NULL,
  rider_name VARCHAR(100) NOT NULL,
  dob DATE NOT NULL,
  team_id INT NOT NULL,
  country_id INT NOT NULL,
  exit_stage_id INT,         -- ถ้ามี exit
  exit_reason VARCHAR(100),  -- ถ้ามี exit
  FOREIGN KEY (team_id) REFERENCES dim_team(team_id),
  FOREIGN KEY (country_id) REFERENCES dim_country(country_id)
);



CREATE TABLE dim_stage (
  stage_id SERIAL PRIMARY KEY,
  day DATE NOT NULL,
  start_location VARCHAR(100) NOT NULL,
  finish_location VARCHAR(100) NOT NULL,
  type VARCHAR(100) NOT NULL,
  length_km NUMERIC(6,2) NOT NULL
);


CREATE TABLE fact_results (
  result_id SERIAL PRIMARY KEY,
  rider_id INT NOT NULL,
  team_id INT NOT NULL,
  stage_id INT NOT NULL,
  time INT NOT NULL,
  bonus INT NOT NULL DEFAULT 0,
  penalty INT NOT NULL DEFAULT 0,
  rank INT NOT NULL CHECK (rank > 0),
  FOREIGN KEY (rider_id) REFERENCES dim_rider(rider_id),
  FOREIGN KEY (team_id) REFERENCES dim_team(team_id),
  FOREIGN KEY (stage_id) REFERENCES dim_stage(stage_id)
);


INSERT INTO dim_country (code, name)
SELECT code, name FROM country;


INSERT INTO dim_team (team_name, country_id)
SELECT t.team_name, c.country_id
FROM team t
JOIN dim_country c ON t.team_country_code = c.code;


INSERT INTO dim_stage (day, start_location, finish_location, type, length_km)
SELECT day, start_location, finish_location, type, length_km FROM stage;


-- เตรียม temp exit เพื่อ join bib กับ stage/เหตุผลที่ออก (อาจ exit ได้หรือไม่ได้)
CREATE TEMP TABLE rider_exit AS
SELECT r.bib, e.stage_id AS exit_stage_id, e.reason AS exit_reason
FROM rider r
LEFT JOIN exit e ON r.bib = e.bib;

INSERT INTO dim_rider (bib, rider_name, dob, team_id, country_id, exit_stage_id, exit_reason)
SELECT 
  r.bib, r.rider_name, r.dob, t.team_id, c.country_id, rx.exit_stage_id, rx.exit_reason
FROM rider r
JOIN dim_team t ON r.team_name = t.team_name
JOIN dim_country c ON r.rider_country_code = c.code
LEFT JOIN rider_exit rx ON r.bib = rx.bib;


INSERT INTO fact_results (rider_id, team_id, stage_id, time, bonus, penalty, rank)
SELECT 
  dr.rider_id,
  dt.team_id,
  ds.stage_id,
  p.time,
  p.bonus,
  p.penalty,
  p.rank
FROM participation p
JOIN dim_rider dr ON p.bib = dr.bib
JOIN dim_stage ds ON p.stage_id = ds.stage_id
JOIN dim_team dt ON dr.team_id = dt.team_id;




