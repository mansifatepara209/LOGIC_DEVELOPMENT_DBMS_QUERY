create database Practical

-- 1. Players Table

CREATE TABLE Players (
player_id INT PRIMARY KEY IDENTITY(1,1),
player_name VARCHAR(100) NOT NULL,
country VARCHAR(50) NOT NULL,
date_of_birth DATE,
role varchar(100) NOT NULL,
bating_style VARCHAR(50),
bowling_style VARCHAR(50),
debut_year INT
);

-- 2. Formats Table

CREATE TABLE Formats (
format_id INT PRIMARY KEY IDENTITY(1,1),
format_name VARCHAR(20) NOT NULL UNIQUE,
overs_per_innings INT,
descripion VARCHAR(200)
);

-- 3. Bating_statistics Table

CREATE TABLE Bating_statistics (
Bating_staosocs_id INT PRIMARY KEY IDENTITY(1,1),
player_id INT NOT NULL,
format_id INT NOT NULL,
innings INT DEFAULT 0,
runs_scored INT DEFAULT 0,
centuries INT DEFAULT 0,
bating_average DECIMAL(6,2),
strike_rate DECIMAL(6,2),
FOREIGN KEY (player_id) REFERENCES Players(player_id),
FOREIGN KEY (format_id) REFERENCES Formats(format_id)
);

-- 4. Bowling_Statistics Table

CREATE TABLE Bowling_statistics (
Bowling_staosocs_id INT PRIMARY KEY IDENTITY(1,1),
player_id INT NOT NULL,
format_id INT NOT NULL,
matches_played INT DEFAULT 0,
wickets_taken INT DEFAULT 0,
best_bowling VARCHAR(10),
five_wicket_hauls INT DEFAULT 0,
economy_rate DECIMAL(5,2),
FOREIGN KEY (player_id) REFERENCES Players(player_id),
FOREIGN KEY (format_id) REFERENCES Formats(format_id)
);

-- ===========================
-- SAMPLE DATA (7 Records Each)
-- ===========================

-- Insert 7 Players
INSERT INTO Players (player_name, country, date_of_birth, role, bating_style, bowling_style, debut_year) VALUES
('Virat Kohli', 'India', '1988-11-05', 'Batsman', 'Right-hand bat', 'Right-arm medium', 2008),
('Jasprit Bumrah', 'India', '1993-12-06', 'Bowler', 'Right-hand bat', 'Right-arm fast', 2016),
('Steve Smith', 'Australia', '1989-06-02', 'Batsman', 'Right-hand bat', 'Leg break', 2010),
('Pat Cummins', 'Australia', '1993-05-08', 'All-rounder', 'Right-hand bat', 'Right-arm fast', 2011),
('Joe Root', 'England', '1990-12-30', 'Batsman', 'Right-hand bat', 'Right-arm off break', 2012),
('Shaheen Afridi', 'Pakistan', '2000-04-06', 'Bowler', 'LeŌ-hand bat', 'LeŌ-arm fast', 2018),
('Babar Azam', 'Pakistan', '1994-10-15', 'Batsman', 'Right-hand bat', 'Right-arm off break', 2015);


-- Insert 7 Formats (Only 3 main formats, but adding 4 more variaƟons)
INSERT INTO Formats (format_name, overs_per_innings, descripion) VALUES
('Test', NULL, 'Multi-day format with unlimited overs'),
('ODI', 50, 'One Day International - 50 overs per side'),
('T20', 20, 'Twenty20 - 20 overs per side'),
('T10', 10, 'Ten10 - 10 overs per side'),
('The Hundred', NULL, '100 balls per side format'),
('List A', 50, 'Limited overs domesƟc cricket'),
('First Class', NULL, 'MulƟ-day domesƟc cricket format');


-- Insert 7 Bating Statistics Records
INSERT INTO Bating_statistics (player_id, format_id, innings, runs_scored, centuries, bating_average, strike_rate) VALUES
(1, 1, 196, 8848, 29, 47.55, 58.07), -- Virat Kohli Test
(1, 2, 283, 13906, 50, 59.18, 93.42), -- Virat Kohli ODI
(3, 1, 196, 9685, 32, 56.97, 54.26), -- Steve Smith Test
(5, 1, 272, 12377, 34, 50.10, 51.82), -- Joe Root Test
(7, 2, 125, 5729, 19, 56.72, 89.23), -- Babar Azam ODI
(4, 2, 89, 1747, 1, 29.78, 88.56), -- Pat Cummins ODI
(1, 3, 117, 4188, 1, 52.73, 138.43); -- Virat Kohli T20


-- Insert 7 Bowling StaƟsƟcs Records
INSERT INTO Bowling_statistics (player_id, format_id, matches_played, wickets_taken, best_bowling, five_wicket_hauls,
economy_rate) VALUES
(2, 1, 36, 159, '6/27', 11, 2.42), -- Jasprit Bumrah Test
(2, 2, 89, 149, '6/19', 5, 5.08), -- Jasprit Bumrah ODI
(2, 3, 70, 89, '3/7', 0, 7.36), -- Jasprit Bumrah T20
(4, 1, 60, 269, '6/23', 14, 2.56), -- Pat Cummins Test
(4, 2, 95, 171, '5/70', 2, 5.17), -- Pat Cummins ODI
(6, 1, 31, 122, '6/51', 6, 2.71), -- Shaheen Afridi Test
(6, 2, 57, 97, '6/35', 3, 5.73); -- Shaheen Afridi ODI




----------Queries-------------


--1.Get bowling staƟsƟcs of Pat Cummins in all formats.

select Formats.format_name
from Formats
join Bowling_statistics
on Formats.format_id = Bowling_statistics.format_id



--2.Count how many players belong to each country.

select distinct country,COUNT(country) as NoOfPlayers
from Players
group by country



--3.Show top 5 highest strike rates in T20 format

select top 5 Bating_statistics.strike_rate
from Formats
join Bating_statistics
on Formats.format_id = Bating_statistics.format_id
where format_name = 'T20'
order by strike_rate DESC



--4.Show bowlers with economy < 3 in Test format.

select top 3 Bowling_statistics.economy_rate
from Bowling_statistics
join Formats
on Bowling_statistics.format_id = Formats.format_id
where format_name = 'Test'
order by economy_rate



--5.List players who play as All-rounders and have both >1000 runs and >50 wickets.

select Players.player_name
from Players
join Bating_statistics
on Players.player_id = Bating_statistics.player_id
join Bowling_statistics
on Players.player_id = Bowling_statistics.player_id
where Players.role = 'All-rounder'
and Bating_statistics.runs_scored > 1000 
and Bowling_statistics.wickets_taken > 50



--6. Show average bating strike rate for each format

select Formats.format_name,AVG(Bating_statistics.strike_rate)
from Bating_statistics
join Formats
on Bating_statistics.format_id = Formats.format_id
group by Formats.format_name



--7. List top 3 bowlers with most 5-wicket hauls

select Bowling_statistics.five_wicket_hauls,Players.role
from Bowling_statistics
join Players
on Bowling_statistics.player_id = Players.player_id
where Players.role = 'Bowler' and Bowling_statistics.five_wicket_hauls > 5



--8. Find the youngest player in the database

select top 1 player_name
from Players
order by date_of_birth DESC



--9. Show players who have never scored a century in any format

select Players.player_name
from Players
left join Bating_statistics
on Players.player_id = Bating_statistics.player_id
group by player_name
having SUM(Bating_statistics.centuries) = 0 or SUM(Bating_statistics.centuries) is null



--10. Display the player name who has the lowest bowling economy in ODI.

select top 1 Players.player_name
from Players
join Bowling_statistics
on Players.player_id = Bowling_statistics.player_id
join Formats
on Bowling_statistics.format_id = Formats.format_id
where Bowling_statistics.economy_rate in (select economy_rate from Bowling_statistics
											where Formats.format_name = 'ODI')



--11. Find players from India with their total runs across all formats.

select SUM(Bating_statistics.runs_scored) as ToatlRunScored
from Bating_statistics
join Formats
on Bating_statistics.format_id = Formats.format_id
join Players
on Bating_statistics.player_id = Players.player_id
where Players.country = 'India'



--12. Find the player who has scored the highest runs in ODI format (using subquery).

select top 1 Players.player_name
from Players
join Bating_statistics
on Players.player_id = Bating_statistics.player_id
join Formats
on Bating_statistics.format_id = Formats.format_id
where format_name in (select format_name
						from Formats
						where format_name = 'ODI')



--13. List all players whose bating average is above the overall average of all players.

select Players.player_name
from Players
join Bating_statistics
on Players.player_id = Bating_statistics.player_id
where Bating_statistics.bating_average > (select AVG(Bating_statistics.bating_average)
											from Bating_statistics)



--14. Find formats where more than 1 player has scored 5000+ runs.

select Distinct Formats.format_name
from Formats
join Bating_statistics
on Formats.format_id = Bating_statistics.format_id
join Players
on Bating_statistics.player_id =  Players.player_id
where Bating_statistics.runs_scored > 5000 and Bating_statistics.player_id > 1



--15. Show players who have NEVER scored a century in ANY format (only subqueries).

--without subquery

select Players.player_name
from Players
left join Bating_statistics
on Players.player_id = Bating_statistics.player_id
group by player_name
having SUM(Bating_statistics.centuries) = 0 or SUM(Bating_statistics.centuries) is null


--with subquery

SELECT player_name
FROM Players
WHERE player_id NOT IN (
    SELECT player_id
    FROM Bating_statistics
    WHERE centuries > 0
);
