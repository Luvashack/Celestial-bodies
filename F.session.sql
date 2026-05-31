CREATE DATABASE universe;
\c universe

CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    age INT NOT NULL,
    distance_from_earth NUMERIC,
    has_life BOOLEAN NOT NULL,
    description TEXT
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    galaxy_id INT NOT NULL,
    temperature INT,
    is_spherical BOOLEAN NOT NULL,
    description TEXT,
    FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    star_id INT NOT NULL,
    radius INT,
    has_life BOOLEAN NOT NULL,
    description TEXT,
    FOREIGN KEY (star_id) REFERENCES star(star_id)
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    planet_id INT NOT NULL,
    diameter INT,
    is_spherical BOOLEAN NOT NULL,
    description TEXT,
    FOREIGN KEY (planet_id) REFERENCES planet(planet_id)
);

CREATE TABLE comet (
    comet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    speed INT NOT NULL,
    is_periodic BOOLEAN NOT NULL,
    description TEXT
);

INSERT INTO galaxy (name, age, distance_from_earth, has_life, description) VALUES
('Milky Way', 13000, 0, TRUE, 'Nossa galaxia'),
('Andromeda', 10000, 2537000, FALSE, 'Vizinha'),
('Triangulum', 12000, 3000000, FALSE, 'Pequena'),
('Whirlpool', 9000, 23000000, FALSE, 'Formato espiral'),
('Sombrero', 11000, 29000000, FALSE, 'Muito brilhante'),
('Pinwheel', 8000, 21000000, FALSE, 'Grande');

INSERT INTO star (name, galaxy_id, temperature, is_spherical, description) VALUES
('Sun', 1, 5500, TRUE, 'Nossa estrela'),
('Sirius', 1, 9900, TRUE, 'Muito brilhante'),
('Betelgeuse', 1, 3500, TRUE, 'Gigante vermelha'),
('Rigel', 2, 12000, TRUE, 'Azul'),
('Vega', 3, 9600, TRUE, 'Branca'),
('Polaris', 4, 6000, TRUE, 'Estrela do norte');

INSERT INTO planet (name, star_id, radius, has_life, description) VALUES
('Earth', 1, 6371, TRUE, 'Nosso planeta'),
('Mars', 1, 3389, FALSE, 'Planeta vermelho'),
('Venus', 1, 6051, FALSE, 'Muito quente'),
('Jupiter', 1, 69911, FALSE, 'Gigante gasoso'),
('Saturn', 1, 58232, FALSE, 'Tem aneis'),
('Neptune', 1, 24622, FALSE, 'Muito frio'),
('PlanetA', 2, 5000, FALSE, 'Ficticio'),
('PlanetB', 3, 7000, FALSE, 'Ficticio'),
('PlanetC', 4, 8000, FALSE, 'Ficticio'),
('PlanetD', 5, 9000, FALSE, 'Ficticio'),
('PlanetE', 6, 10000, FALSE, 'Ficticio'),
('PlanetF', 2, 11000, FALSE, 'Ficticio');

INSERT INTO moon (name, planet_id, diameter, is_spherical, description) VALUES
('Moon', 1, 3474, TRUE, 'Lua da Terra'),
('Phobos', 2, 22, FALSE, 'Lua de Marte'),
('Deimos', 2, 12, FALSE, 'Lua de Marte'),
('Io', 4, 3643, TRUE, 'Lua de Jupiter'),
('Europa', 4, 3121, TRUE, 'Possivel vida'),
('Ganymede', 4, 5268, TRUE, 'Maior lua'),
('Callisto', 4, 4820, TRUE, 'Craterada'),
('Titan', 5, 5150, TRUE, 'Atmosfera densa'),
('Rhea', 5, 1527, TRUE, 'Lua gelada'),
('Iapetus', 5, 1469, TRUE, 'Estranha'),
('Triton', 6, 2706, TRUE, 'Lua de Netuno'),
('MoonA', 7, 1000, TRUE, 'Ficticia'),
('MoonB', 8, 1100, TRUE, 'Ficticia'),
('MoonC', 9, 1200, TRUE, 'Ficticia'),
('MoonD', 10, 1300, TRUE, 'Ficticia'),
('MoonE', 11, 1400, TRUE, 'Ficticia'),
('MoonF', 12, 1500, TRUE, 'Ficticia'),
('MoonG', 7, 1600, TRUE, 'Ficticia'),
('MoonH', 8, 1700, TRUE, 'Ficticia'),
('MoonI', 9, 1800, TRUE, 'Ficticia');

INSERT INTO comet (name, speed, is_periodic, description) VALUES
('Halley', 70000, TRUE, 'Famoso'),
('Hale-Bopp', 50000, FALSE, 'Brilhante'),
('Encke', 60000, TRUE, 'Curto periodo');