

-- ===========================
-- COUNTRY TABLE
-- ===========================
drop table if exists country cascade;

create table country (
	code char(3) primary key,
	name varchar(100) not null
);

-- ===========================
-- LOCATION TABLE
-- ===========================
drop table if exists location cascade;

create table location (
	name varchar(100) primary key,
	country_code char(3) not null,
	
	constraint fk_location_country
		foreign key (country_code)
		references country(code)
		on delete restrict
		on update cascade
);

-- ===========================
-- STAGE TABLE
-- Professor’s suggestion: use 'day' as natural primary key instead of synthetic 'stage_id'
-- ===========================
drop table if exists stage cascade;

create table stage (
	day date primary key,
	start_location varchar(100) not null,
	finish_location varchar(100) not null,
	type varchar(100) not null,
	length_km numeric(6,2) not null,
	
	constraint fk_stage_start
		foreign key (start_location)
		references location(name)
		on delete restrict
		on update cascade,
		
	constraint fk_stage_finish
		foreign key (finish_location)
		references location(name)
		on delete restrict
		on update cascade
);

-- ===========================
-- TEAM TABLE
-- ===========================
drop table if exists team cascade;

create table team (
	team_name varchar(100) primary key not null,
	team_country_code char(3) not null,
	
	constraint fk_team_country
		foreign key (team_country_code)
		references country(code)
		on delete restrict
		on update cascade
);

-- ===========================
-- RIDER TABLE
-- ===========================
drop table if exists rider cascade;

create table rider (
	bib int primary key not null,
	rider_name varchar(100) not null,
	dob date not null,
	team_name varchar(100) not null,
	rider_country_code char(3),
	
	constraint fk_rider_team
		foreign key (team_name)
		references team(team_name)
		on delete cascade
		on update cascade,
	
	constraint fk_rider_country
		foreign key (rider_country_code)
		references country(code)
		on delete restrict
		on update cascade
);

-- ===========================
-- PARTICIPATION TABLE
-- Updated: replace stage_id with day
-- ===========================
drop table if exists participation cascade;

create table participation (
	bib int not null,
	day date not null,
	rank int not null check (rank > 0),
	time int not null check (time >= 0),
	bonus int not null default 0 check (bonus >= 0),
	penalty int not null default 0 check (penalty >= 0),

	constraint pk_participation primary key (bib, day),
	
	constraint fk_participation_rider
		foreign key (bib)
		references rider(bib)
		on delete cascade
		on update cascade,
		
	constraint fk_participation_stage
		foreign key (day)
		references stage(day)
		on delete cascade
		on update cascade
);

-- ===========================
-- EXIT TABLE
-- Updated: replace stage_id with day
-- ===========================
drop table if exists exit cascade;

create table exit (
	bib int primary key,
	day date not null,
	reason varchar(100),
	
	constraint fk_exit_rider
		foreign key (bib)
		references rider(bib)
		on delete cascade
		on update cascade,
		
	constraint fk_exit_stage
		foreign key (day)
		references stage(day)
		on delete cascade
		on update cascade
);
