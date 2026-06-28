-- Schéma de la base de données PHPhilm
-- Injecté automatiquement au premier démarrage du conteneur MySQL

CREATE DATABASE IF NOT EXISTS phphilm_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE phphilm_db;

-- Table users
CREATE TABLE users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50) NOT NULL UNIQUE,
    email       VARCHAR(120) NOT NULL UNIQUE,
    password    VARCHAR(255) NOT NULL,
    role        VARCHAR(20) NOT NULL DEFAULT 'user',
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table movies
CREATE TABLE movies (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(150) NOT NULL,
    description TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table showtimes (séances)
CREATE TABLE showtimes (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    movie_id    INT NOT NULL,
    date        DATE NOT NULL,
    time        TIME NOT NULL,
    room        VARCHAR(20) DEFAULT NULL,
    total_seats INT DEFAULT 120,
    price       DECIMAL(5,2) DEFAULT 10.00,

    FOREIGN KEY (movie_id) REFERENCES movies(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table bookings (réservations)
CREATE TABLE bookings (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    showtime_id INT NOT NULL,
    seats       TINYINT UNSIGNED NOT NULL DEFAULT 1,
    created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)     REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Données de test
INSERT INTO movies (title, description) VALUES
('Dune: Part Two',  'Suite de l''épopée de science-fiction'),
('Oppenheimer',     'Biopic sur le physicien et la bombe atomique'),
('Poor Things',     'Comédie dramatique surréaliste');

INSERT INTO showtimes (movie_id, date, time, room, total_seats, price) VALUES
(1, '2025-03-10', '20:30:00', 'Salle Principale', 140, 12.50),
(1, '2025-03-11', '18:15:00', 'Salle 2',           80, 11.00),
(2, '2025-03-12', '21:00:00', 'Salle Principale',  120, 13.00),
(3, '2025-03-13', '19:45:00', 'Salle 3',            60, 10.00),
(1, '2025-03-15', '20:30:00', 'Salle 1',           140, 12.50),
(1, '2025-03-16', '18:00:00', 'Salle 2',            80, 11.00),
(2, '2025-03-17', '21:00:00', 'Salle Principale',  120, 13.00),
(3, '2025-03-18', '19:45:00', 'Salle 3',           100, 10.00);

-- Compte admin de test (password: admin123 hashé en bcrypt)
INSERT INTO users (username, email, password, role) VALUES
('admin', 'admin@phpilm.local', '$2y$10$IvH//sXTanXZ0PKjy/YMCe4WzhjsbvuL9qEC/3hCZ4RyT4hMj2hw2', 'admin');
