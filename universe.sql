DROP DATABASE IF EXISTS universe;
CREATE DATABASE universe;

\connect universe

CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  galaxy_type VARCHAR(50) NOT NULL,
  age_in_millions_of_years INT NOT NULL,
  distance_from_earth NUMERIC(15,2),
  has_life BOOLEAN NOT NULL,
  description TEXT
);

CREATE TABLE star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  star_type VARCHAR(50) NOT NULL,
  age_in_millions_of_years INT NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  mass NUMERIC(12,2)
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  star_id INT NOT NULL REFERENCES star(star_id),
  planet_type VARCHAR(50) NOT NULL,
  age_in_millions_of_years INT NOT NULL,
  has_life BOOLEAN NOT NULL,
  distance_from_star NUMERIC(12,2)
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  diameter_km INT NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  description TEXT
);

CREATE TABLE comet (
  comet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL UNIQUE,
  period_years INT NOT NULL,
  is_active BOOLEAN NOT NULL,
  description TEXT
);

INSERT INTO galaxy (name, galaxy_type, age_in_millions_of_years, distance_from_earth, has_life, description) VALUES
('Milky Way', 'Spiral', 13600, 0, TRUE, 'Home galaxy of Earth'),
('Andromeda', 'Spiral', 10000, 2537000, FALSE, 'Nearest major galaxy'),
('Triangulum', 'Spiral', 12000, 3000000, FALSE, 'Member of Local Group'),
('Whirlpool', 'Spiral', 8000, 23000000, FALSE, 'Interacting grand design galaxy'),
('Sombrero', 'Elliptical', 13000, 29000000, FALSE, 'Bright central bulge'),
('Black Eye', 'Spiral', 11000, 17000000, FALSE, 'Known for dark dust band');

INSERT INTO star (name, galaxy_id, star_type, age_in_millions_of_years, is_spherical, mass) VALUES
('Sun', 1, 'G-Type', 4600, TRUE, 1.00),
('Sirius', 1, 'A-Type', 242, TRUE, 2.06),
('Betelgeuse', 1, 'Red Supergiant', 10, TRUE, 16.50),
('Rigel', 1, 'Blue Supergiant', 8, TRUE, 21.00),
('Andromeda Star A', 2, 'Yellow Dwarf', 5000, TRUE, 1.20),
('Triangulum Star A', 3, 'Red Dwarf', 3000, TRUE, 0.60);

INSERT INTO planet (name, star_id, planet_type, age_in_millions_of_years, has_life, distance_from_star) VALUES
('Mercury', 1, 'Terrestrial', 4500, FALSE, 57.9),
('Venus', 1, 'Terrestrial', 4500, FALSE, 108.2),
('Earth', 1, 'Terrestrial', 4500, TRUE, 149.6),
('Mars', 1, 'Terrestrial', 4500, FALSE, 227.9),
('Jupiter', 1, 'Gas Giant', 4500, FALSE, 778.5),
('Saturn', 1, 'Gas Giant', 4500, FALSE, 1434.0),
('Uranus', 1, 'Ice Giant', 4500, FALSE, 2871.0),
('Neptune', 1, 'Ice Giant', 4500, FALSE, 4495.0),
('Kepler-X1', 2, 'Exoplanet', 2000, FALSE, 300.0),
('Kepler-X2', 2, 'Exoplanet', 1800, FALSE, 500.0),
('Andromeda Prime', 5, 'Terrestrial', 2500, FALSE, 180.0),
('Triangulum Prime', 6, 'Rocky', 1500, FALSE, 120.0);

INSERT INTO moon (name, planet_id, diameter_km, is_spherical, description) VALUES
('Moon', 3, 3474, TRUE, 'Earth natural satellite'),
('Phobos', 4, 22, FALSE, 'Moon of Mars'),
('Deimos', 4, 12, FALSE, 'Moon of Mars'),
('Io', 5, 3643, TRUE, 'Moon of Jupiter'),
('Europa', 5, 3122, TRUE, 'Moon of Jupiter'),
('Ganymede', 5, 5268, TRUE, 'Moon of Jupiter'),
('Callisto', 5, 4821, TRUE, 'Moon of Jupiter'),
('Amalthea', 5, 167, FALSE, 'Moon of Jupiter'),
('Titan', 6, 5150, TRUE, 'Moon of Saturn'),
('Enceladus', 6, 504, TRUE, 'Moon of Saturn'),
('Mimas', 6, 396, TRUE, 'Moon of Saturn'),
('Rhea', 6, 1528, TRUE, 'Moon of Saturn'),
('Iapetus', 6, 1469, TRUE, 'Moon of Saturn'),
('Titania', 7, 1578, TRUE, 'Moon of Uranus'),
('Oberon', 7, 1523, TRUE, 'Moon of Uranus'),
('Umbriel', 7, 1169, TRUE, 'Moon of Uranus'),
('Ariel', 7, 1158, TRUE, 'Moon of Uranus'),
('Triton', 8, 2707, TRUE, 'Moon of Neptune'),
('Nereid', 8, 340, FALSE, 'Moon of Neptune'),
('Proteus', 8, 420, FALSE, 'Moon of Neptune');

INSERT INTO comet (name, period_years, is_active, description) VALUES
('Halley', 76, TRUE, 'Most famous periodic comet'),
('Hale-Bopp', 2533, TRUE, 'Bright comet observed in 1997'),
('Encke', 3, TRUE, 'Short period comet');