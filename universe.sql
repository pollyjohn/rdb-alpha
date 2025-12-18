CREATE TABLE galaxy (
  galaxy_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  has_black_hole BOOLEAN NOT NULL,
  distance_from_earth NUMERIC NOT NULL,
  age_in_billions_years INT
);

CREATE TABLE  star (
  star_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
  is_active BOOLEAN NOT NULL,
  temperature INT NOT NULL,
  mass_index NUMERIC  
);

CREATE TABLE planet (
  planet_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  star_id INT NOT NULL REFERENCES star(star_id),
  has_life BOOLEAN NOT NULL,
  is_spherical BOOLEAN NOT NULL,
  diameter_km INT
);

CREATE TABLE moon (
  moon_id SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  planet_id INT NOT NULL REFERENCES planet(planet_id),
  is_invisible BOOLEAN NOT NULL,
  gravity_index NUMERIC,
  discovery_year INT
  );


CREATE TABLE constellation (
  constellation_id  SERIAL PRIMARY KEY,
  name VARCHAR(50) UNIQUE NOT NULL,
  number_of_stars INT NOT NULL
);

INSERT INTO galaxy (name, description, has_black_hole, 
distance_from_earth, age_in_billions_years) VALUES
('Milky way', 'Our home galaxy', true, 0, 13),
('Andromeda', 'Closest large galaxy', true, 2.5, 10),
('Sombrero', 'Looks like a hat', true, 29, 13),
('Triangulum', 'third largest in local group', false, 3, 12),
('Whirlpool', 'Classic spiral galalxy', true, 23, 12),
('Bodes Galaxy', 'High surface brightness', true, 12, 13);

INSERT INTO star (name, galaxy_id, is_active, temperature, mass_index) VALUES
('Sun', 1, true, 5778, 1.0),
('Sirius', 1, true, 9940, 2.0),
('Alpha Centauri', 1, true, 5790, 1.1),
('Betelgeuse', 1, true, 3500, 11.6),
('Rigel', 1, true, 12100, 21.0),
('Vega', 1, true, 9602, 2.1);

INSERT INTO planet (name, star_id, has_life, is_spherical, diameter_km) VALUES
('Earth', 1, true, true, 12742), ('Mars', 1, false, true, 6779),
('Jupiter', 1, false, true, 139820), ('Venus', 1, false, true, 12104),
('Saturn', 1, false, true, 116460), ('Mercury', 1, false, true, 4879),
('Uranus', 1, false, true, 50724), ('Neptune', 1, false, true, 49244),
('Proxima b', 3, false, true, 13000), ('Kepler-186f', 6, false, true, 14000),
('Osiris', 5, false, true, 150000), ('Corot-7b', 2, false, true, 20000);

INSERT INTO moon (name, planet_id, is_invisible, gravity_index, discovery_year) VALUES
('Moon', 1, true, 1.6, -10000), ('Phobos', 2, true, 0.005, 1877),
('Deimos', 2, true, 0.003, 1877), ('Io', 3, true, 1.7, 1610),
('Europa', 3, true, 1.3, 1610), ('Ganymede', 3, true, 1.4, 1610),
('Callisto', 3, true, 1.2, 1610), ('Titan', 5, true, 1.3, 1655),
('Enceladus', 5, true, 0.1, 1789), ('Mimas', 5, true, 0.06, 1789),
('Triton', 8, true, 0.7, 1846), ('Titania', 7, true, 0.3, 1787),
('Oberon', 7, true, 0.3, 1787), ('Umbriel', 7, true, 0.2, 1851),
('Ariel', 7, true, 0.2, 1851), ('Miranda', 7, true, 0.07, 1948),
('Proteus', 8, false, 0.07, 1989), ('Nereid', 8, false, 0.07, 1949),
('Charon', 3, true, 0.2, 1978), ('Styx', 3, false, 0.01, 2012);

INSERT INTO constellation (name, number_of_stars) VALUES
('Orion', 81), ('Ursa Major', 22), ('Cassiopeia', 53);