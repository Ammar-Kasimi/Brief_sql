CREATE TABLE BDE(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
fname 	VARCHAR(20),
lname 	VARCHAR(20),
email 	VARCHAR(30),
role VARCHAR(30),
join_date 	DATE
) ENGINE=InnoDB;

CREATE TABLE evenements(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
event_date DATE ,
budget INT ,
sponsored_event INT,
name 	VARCHAR(20),
FOREIGN KEY(sponsored_event) REFERENCES sponsors(id)
) ENGINE=InnoDB;

CREATE TABLE student(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
fname 	VARCHAR(20),
lname 	VARCHAR(20),
email 	VARCHAR(30),
statuss VARCHAR(20)
FOREIGN KEY(participates) REFERENCES evenements(id)

) ENGINE=InnoDB;

CREATE TABLE sponsors(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
name 	VARCHAR(20),
email 	VARCHAR(30),
telephone VARCHAR(20),
montant INT
) ENGINE=InnoDB;

CREATE TABLE activities(
id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
name VARCHAR(20),
location 	VARCHAR(20),
ttime TIME,
members INT,
FOREIGN KEY(members) REFERENCES BDE(id)
) ENGINE=InnoDB;




INSERT INTO BDE (fname, lname, email, role, join_date) VALUES 
('Yassine', 'Benali', 'yassine.b@school.ma', 'président', '2023-09-01'),
('Salma', 'Idrissi', 'salma.i@school.ma', 'membre actif', '2023-09-02'),
('Omar', 'Fassi', 'omar.f@school.ma', 'trésorier', '2023-09-05'),
('Hajar', 'Tazi', 'hajar.t@school.ma', 'secrétaire', '2023-09-10'),
('Mehdi', 'Alaoui', 'mehdi.a@school.ma', 'membre actif', '2023-09-12'),
('Noura', 'Chraibi', 'noura.c@school.ma', 'membre actif', '2023-09-15'),
('Anas', 'Berrada', 'anas.b@school.ma', 'membre actif', '2023-10-01'),
('Fatima', 'Zahra', 'fatima.z@school.ma', 'membre actif', '2023-10-05'),
('Karim', 'Amrani', 'karim.a@school.ma', 'membre actif', '2023-10-10'),
('Sofia', 'Elouazzani', 'sofia.e@school.ma', 'membre actif', '2023-10-12'),
('Rachid', 'Hassani', 'rachid.h@school.ma', 'membre actif', '2023-10-15'),
('Kenza', 'Bouzid', 'kenza.b@school.ma', 'membre actif', '2023-10-20');


INSERT INTO student (fname, lname, email, statuss) VALUES 
('Ahmed', 'Mansouri', 'ahmed.m@std.ma', 'étudiant actif'),
('Sara', 'Bennani', 'sara.b@std.ma', 'étudiant actif'),
('Youssef', 'Naciri', 'youssef.n@std.ma', 'étudiant actif'),
('Lina', 'Ouazzani', 'lina.o@std.ma', 'diplômé'),
('Amine', 'Kabbaj', 'amine.k@std.ma', 'étudiant actif'),
('Rania', 'Jebbar', 'rania.j@std.ma', 'étudiant actif'),
('Hamza', 'Lotfi', 'hamza.l@std.ma', 'invité'),
('Meryem', 'Sefrioui', 'meryem.s@std.ma', 'étudiant actif'),
('Walid', 'Daoudi', 'walid.d@std.ma', 'invité'),
('Zineb', 'Filali', 'zineb.f@std.ma', 'étudiant actif'),
('Othmane', 'Rami', 'othmane.r@std.ma', 'étudiant actif'),
('Kawtar', 'Benjelloun', 'kawtar.b@std.ma', 'étudiant actif'),
('Nabil', 'Saadi', 'nabil.s@std.ma', 'diplômé'),
('Houda', 'Mokhtar', 'houda.m@std.ma', 'étudiant actif'),
('Ismail', 'Chafik', 'ismail.c@std.ma', 'étudiant actif'),
('Samia', 'Taleb', 'samia.t@std.ma', 'étudiant actif'),
('Driss', 'ElAmrani', 'driss.e@std.ma', 'diplômé'),
('Aya', 'Zouhair', 'aya.z@std.ma', 'étudiant actif'),
('Tarik', 'Bouhali', 'tarik.b@std.ma', 'invité'),
('Rim', 'Kadiri', 'rim.k@std.ma', 'étudiant actif');


INSERT INTO sponsors (name, email, telephone, montant) VALUES 
('Maroc Telecom', 'contact@iam.ma', '0537000001', 50000),
('OCP Group', 'sponsoring@ocp.ma', '0522000002', 80000),
('CIH Bank', 'youth@cih.ma', '0522000003', 30000),
('Inwi', 'corp@inwi.ma', '0529000004', 25000),
('Red Bull Maroc', 'events@redbull.ma', '0522000005', 15000);


INSERT INTO evenements (name, event_date, budget, sponsored_event) VALUES 
('Integration Day', '2025-09-15', 20000, 1),  -- Sponsored by Maroc Telecom (ID 1)
('Tech Hackathon', '2025-11-20', 15000, 2),   -- Sponsored by OCP (ID 2)
('Gaming Tournament', '2026-01-10', 5000, 5), -- Sponsored by Red Bull (ID 5)
('Spring Gala', '2026-03-25', 40000, 3);      -- Sponsored by CIH Bank (ID 3)




INSERT INTO activities (name, location, ttime, members) VALUES 
('Weekly Meeting', 'Room A1', '14:00:00', 1),   -- In charge: Yassine (ID 1)
('Football Match', 'Sports Center', '18:00:00', 5), -- In charge: Mehdi (ID 5)
('Workshop Python', 'Lab 3', '10:00:00', 7),    -- In charge: Anas (ID 7)
('Charity Bake Sale', 'Main Hall', '12:00:00', 3), -- In charge: Omar (ID 3)
('Design Training', 'Online', '20:00:00', 9),   -- In charge: Karim (ID 9)
('Chess Club', 'Library', '16:30:00', 12),      -- In charge: Kenza (ID 12)
('Music Rehearsal', 'Music Room', '17:00:00', 2), -- In charge: Salma (ID 2)
('Photography Walk', 'City Center', '09:00:00', 10), -- In charge: Sofia (ID 10)
('Career Talk', 'Auditorium', '15:00:00', 1),   -- In charge: Yassine (ID 1)
('FIFA Tournament', 'Student Lounge', '19:00:00', 5), -- In charge: Mehdi (ID 5)
('Robotics Club', 'Tech Lab', '14:00:00', 7),   -- In charge: Anas (ID 7)
('Movie Night', 'Amphitheater', '21:00:00', 6), -- In charge: Noura (ID 6)
('Debate Club', 'Room B2', '18:00:00', 4),      -- In charge: Hajar (ID 4)
('Beach Cleanup', 'Plage des Nations', '08:00:00', 8), -- In charge: Fatima (ID 8)
('Yoga Session', 'Gym', '07:30:00', 11);        -- In charge: Rachid (ID 11)



--requete 1
SELECT  fname ,lname,role,join_date FROM `BDE` 
--requete 2
SELECT  name FROM `evenements` WHERE event_date > 2025-3-14 ORDER BY event_date DESC
--requete 3
SELECT * FROM `evenements` WHERE budget>5000 ORDER BY DESC
--requete 5
SELECT * FROM `sponsors` WHERE montant>3500 ORDER BY DESC
--requete 6
SELECT MAX(id) FROM evenements;
--requete 7
SELECT MAX(id) FROM evenements; 
--requete 8
--SELECT name date FROM `evenements` WHERE sponsored_event=sponors.
--requete 9
--SELECT * FROM `evenements` WHERE budget>5000 ORDER BY DESC

