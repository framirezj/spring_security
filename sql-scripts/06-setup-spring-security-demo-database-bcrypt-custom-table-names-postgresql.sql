-- Conectarse a la base de datos (en psql)
-- \c employee_directory;


-- ELIMINARE LAS TABLAS ANTERIORES QUE SON LAS POR EFECTO E SPRING SECURITY

DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS members CASCADE;

--
-- Table structure for table members
--

CREATE TABLE members (
                         user_id VARCHAR(50) PRIMARY KEY,
                         pw CHAR(68) NOT NULL,
                         active BOOLEAN NOT NULL
);

--
-- Inserting data for table members
-- Passwords encrypted with BCrypt
--

INSERT INTO members (user_id, pw, active)
VALUES
    ('john',  '{bcrypt}$2a$10$qeS0HEh7urweMojsnwNAR.vcXJeXR1UcMRZ2WcGQl9YeuspUdgF.q', true),
    ('mary',  '{bcrypt}$2a$10$qeS0HEh7urweMojsnwNAR.vcXJeXR1UcMRZ2WcGQl9YeuspUdgF.q', true),
    ('susan', '{bcrypt}$2a$10$qeS0HEh7urweMojsnwNAR.vcXJeXR1UcMRZ2WcGQl9YeuspUdgF.q', true);

--
-- Table structure for table roles
--

CREATE TABLE roles (
                       user_id VARCHAR(50) NOT NULL,
                       role VARCHAR(50) NOT NULL,
                       CONSTRAINT roles_unique UNIQUE (user_id, role),
                       CONSTRAINT roles_member_fk
                           FOREIGN KEY (user_id)
                               REFERENCES members (user_id)
);

--
-- Inserting data for table roles
--

INSERT INTO roles (user_id, role)
VALUES
    ('john',  'ROLE_EMPLOYEE'),
    ('mary',  'ROLE_EMPLOYEE'),
    ('mary',  'ROLE_MANAGER'),
    ('susan', 'ROLE_EMPLOYEE'),
    ('susan', 'ROLE_MANAGER'),
    ('susan', 'ROLE_ADMIN');
