CREATE TABLE IF NOT EXISTS registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    usn VARCHAR(30) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    department VARCHAR(80) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    address TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_registration_email (email),
    UNIQUE KEY uq_registration_usn (usn)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(60) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    genre VARCHAR(100) NOT NULL,
    duration VARCHAR(30) NOT NULL,
    language VARCHAR(50) NOT NULL,
    certificate VARCHAR(10) NOT NULL DEFAULT 'UA',
    description TEXT NOT NULL,
    poster_url VARCHAR(500) NOT NULL,
    release_label VARCHAR(80) NOT NULL DEFAULT 'Now Showing',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    registration_id INT NOT NULL,
    movie_id INT NOT NULL,
    theatre VARCHAR(150) NOT NULL,
    show_date DATE NOT NULL,
    show_time VARCHAR(20) NOT NULL,
    seat_no VARCHAR(8) NOT NULL,
    ticket_price DECIMAL(8,2) NOT NULL DEFAULT 180.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_booking_registration FOREIGN KEY (registration_id) REFERENCES registrations(id) ON DELETE CASCADE,
    CONSTRAINT fk_booking_movie FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE RESTRICT,
    UNIQUE KEY uq_show_seat (movie_id, theatre, show_date, show_time, seat_no)
) ENGINE=InnoDB;

INSERT INTO movies (title, genre, duration, language, certificate, description, poster_url, release_label) VALUES
('Kantara: A Legend', 'Action • Drama • Thriller', '2h 28m', 'Kannada', 'UA', 'A gripping cinematic story inspired by folklore, tradition and the bond between people and their land.', 'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg', 'Now Showing'),
('The Dark Knight', 'Action • Crime', '2h 32m', 'English', 'UA', 'A city is pushed to its limits when a mysterious criminal challenges its heroes and institutions.', 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg', 'Now Showing'),
('Inception', 'Sci-Fi • Action', '2h 28m', 'English', 'UA', 'A skilled team enters the world of dreams in a high-stakes mission where reality is never simple.', 'https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg', 'Now Showing'),
('Interstellar', 'Adventure • Sci-Fi', '2h 49m', 'English', 'UA', 'Explorers travel beyond familiar boundaries in a mission to secure a future for humanity.', 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6Meyc8PL.jpg', 'Coming Soon')
ON DUPLICATE KEY UPDATE title = VALUES(title);
