DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;
 
\c universe

CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_types TEXT NOT NULL,
    age_in_millions_of_years INT NOT NULL,
    has_life BOOLEAN NOT NULL
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_id INT REFERENCES galaxy(galaxy_id) NOT NULL,
    temperature_kelvin INT NOT NULL,
    is_spherical BOOLEAN NOT NULL
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    star_id INT REFERENCES star(star_id) NOT NULL,
    distance_from_earth NUMERIC(10, 2) NOT NULL,
    has_life BOOLEAN NOT NULL
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    planet_id INT REFERENCES planet(planet_id) NOT NULL,
    radius_km INT NOT NULL,
    is_spherical BOOLEAN NOT NULL
);

CREATE TABLE space_mission (
    space_mission_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    launch_year INT NOT NULL
);

INSERT INTO galaxy (name, galaxy_types, age_in_millions_of_years, has_life) VALUES
('Milky Way', 'Spiral', 13600, TRUE),
('Andromeda', 'Spiral', 10000, FALSE),
('Triangulum', 'Spiral', 12000, FALSE),
('Sombrero', 'Lenticular', 13200, FALSE),
('Centaurus A', 'Elliptical', 11000, FALSE),
('Whirlpool', 'Spiral', 400, FALSE);

INSERT INTO star (name, galaxy_id, temperature_kelvin, is_spherical) VALUES
('Sun', 1, 5778, TRUE),
('Sirius', 1, 9940, TRUE),
('Alpha Centauri A', 1, 5790, TRUE),
('Betelgeuse', 1, 3500, TRUE),
('Vega', 1, 9602, TRUE),
('Rigel', 1, 12100, TRUE);

INSERT INTO planet (name, star_id, distance_from_earth, has_life) VALUES
('Mercury', 1, 0.61, FALSE),
('Venus', 1, 0.28, FALSE),
('Earth', 1, 0.00, TRUE),
('Mars', 1, 0.52, FALSE),
('Jupiter', 1, 4.20, FALSE),
('Saturn', 1, 8.00, FALSE),
('Uranus', 1, 18.20, FALSE),
('Neptune', 1, 29.00, FALSE),
('Sirius Prime', 2, 8.60, FALSE),
('Alpha Planet', 3, 4.37, FALSE),
('Betelgeuse b', 4, 642.50, FALSE),
('Vega Prime', 5, 25.00, FALSE);

INSERT INTO moon (name, planet_id, radius_km, is_spherical) VALUES
('Moon', 3, 1737, TRUE),
('Phobos', 4, 11, FALSE),
('Deimos', 4, 6, FALSE),
('Io', 5, 1821, TRUE),
('Europa', 5, 1560, TRUE),
('Ganymede', 5, 2634, TRUE),
('Callisto', 5, 2410, TRUE),
('Titan', 6, 2574, TRUE),
('Rhea', 6, 763, TRUE),
('Iapetus', 6, 734, TRUE),
('Dione', 6, 561, TRUE),
('Tethys', 6, 531, TRUE),
('Enceladus', 6, 252, TRUE),
('Mimas', 6, 198, TRUE),
('Ariel', 7, 578, TRUE),
('Umbriel', 7, 584, TRUE),
('Titania', 7, 788, TRUE),
('Oberon', 7, 761, TRUE),
('Miranda', 7, 235, TRUE),
('Triton', 8, 1353, TRUE);

INSERT INTO space_mission (name, launch_year) VALUES
('Apollo 11', 1969),
('Voyager 1', 1977),
('James Webb', 2021);