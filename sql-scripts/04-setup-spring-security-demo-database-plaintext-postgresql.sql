-- Conectarse a la base de datos (en psql)
-- \c employee_directory;

DROP TABLE IF EXISTS authorities CASCADE;
DROP TABLE IF EXISTS users CASCADE;

--
-- Table structure for table users
--

CREATE TABLE users (
                       username VARCHAR(50) PRIMARY KEY,
                       password VARCHAR(50) NOT NULL,
                       enabled BOOLEAN NOT NULL
);

--
-- Inserting data for table users
--

INSERT INTO users (username, password, enabled)
VALUES
    ('john',  '{noop}test123', true),
    ('mary',  '{noop}test123', true),
    ('susan', '{noop}test123', true);

--
-- Table structure for table authorities
--

CREATE TABLE authorities (
                             username VARCHAR(50) NOT NULL,
                             authority VARCHAR(50) NOT NULL,
                             CONSTRAINT authorities_unique UNIQUE (username, authority),
                             CONSTRAINT authorities_user_fk
                                 FOREIGN KEY (username)
                                     REFERENCES users (username)
);

--
-- Inserting data for table authorities
--

INSERT INTO authorities (username, authority)
VALUES
    ('john',  'ROLE_EMPLOYEE'),
    ('mary',  'ROLE_EMPLOYEE'),
    ('mary',  'ROLE_MANAGER'),
    ('susan', 'ROLE_EMPLOYEE'),
    ('susan', 'ROLE_MANAGER'),
    ('susan', 'ROLE_ADMIN');
