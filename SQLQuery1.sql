CREATE DATABASE DORMITORY_MANAGEMENT_SYSTEM
USE DORMITORY_MANAGEMENT_SYSTEM 
CREATE TABLE USERS(
    userID INT PRIMARY KEY NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    Fname VARCHAR(50),
    Mname VARCHAR(50),
    Lname VARCHAR(50)
);
CREATE TABLE PHONE (
phoneNumber INT PRIMARY KEY NOT NULL,
userID INT NOT NULL,
FOREIGN KEY (userID) REFERENCES USERS(userID)
); 
CREATE TABLE PROCTOR (
    proctorID INT PRIMARY KEY NOT NULL,
    userID INT NOT NULL,
    FOREIGN KEY (userID) REFERENCES USERS(userID)
);
CREATE TABLE DORM_BLOCK (
    blockID INT PRIMARY KEY NOT NULL,
    blockType VARCHAR(20) NOT NULL,
    totalCapacity INT NOT NULL,
    specialCondition VARCHAR(100),
    proctorID INT NOT NULL,
    FOREIGN KEY (proctorID) REFERENCES PROCTOR(proctorID)
);
CREATE TABLE ROOM (
    roomID INT PRIMARY KEY NOT NULL,
    roomNumber VARCHAR(20) NOT NULL,
    capacity INT NOT NULL,
    blockID INT NOT NULL,
    FOREIGN KEY (blockID) REFERENCES DORM_BLOCK(blockID)
);


CREATE TABLE STUDENT (
    studentID INT PRIMARY KEY NOT NULL,
    userID INT NOT NULL,
    gender VARCHAR(6),
    specialCondition VARCHAR(100),
    roomID INT NOT NULL,
    proctorID INT NOT NULL,
    FOREIGN KEY (userID) REFERENCES USERS(userID),
    FOREIGN KEY (proctorID) REFERENCES PROCTOR (proctorID)
);
CREATE TABLE COMMENT (
    commentID INT PRIMARY KEY NOT NULL,
    studentID INT NOT NULL,
    proctorID INT NOT NULL,
    content VARCHAR(255),
    type VARCHAR(50),
    FOREIGN KEY (studentID) REFERENCES STUDENT(studentID),
    FOREIGN KEY (proctorID) REFERENCES PROCTOR(proctorID)
);
CREATE TABLE REPORT (
    reportID INT PRIMARY KEY NOT NULL,
    type VARCHAR(50) NOT NULL,
    reportdate DATE,
    proctorID INT NOT NULL,
    FOREIGN KEY (proctorID) REFERENCES PROCTOR(proctorID)
);
CREATE TABLE PROCTOR_MANAGER (
    proctorManagerID INT PRIMARY KEY NOT NULL,
    userID INT NOT NULL,
    reportID INT NOT NULL,
    FOREIGN KEY (userID) REFERENCES USERS(userID)
);
CREATE TABLE ADMINISTRATOR (
    adminID INT PRIMARY KEY NOT NULL,
    userID INT NOT NULL,
    registrarID INT NOT NULL,
    FOREIGN KEY (userID) REFERENCES USERS(userID)
);
CREATE TABLE REGISTRAR (
    registrarID INT PRIMARY KEY NOT NULL,
    userID INT NOT NULL,
    studentID INT NOT NULL,
    FOREIGN KEY (userID) REFERENCES USERS(userID)
);

 
INSERT INTO USERS (userID, username, password, Fname, Mname, Lname)
VALUES
(1, 'absi01', 'bisru1223', 'Absira', 'Tadesse', 'Geletu'),
(2, 'hana02', 'hanicho198', 'Hana', 'Bekele', 'Tesfaye'),
(3, 'yonas03', 'yoni1298', 'Yonas', 'Kebede', 'Mulugeta'),
(4, 'selam04', 'merry1098', 'Selam', 'Alemu', 'Wolde'),
(5, 'daniel05', 'dani!123', 'Daniel', 'Haile', 'Assefa'),
(6, 'miki06', 'miki435', 'Mikiyas', 'Tesfaye', 'Abebe'),
(7, 'liya07', 'liyu736', 'Liya', 'Getachew', 'Kassa'),
(8, 'sam08', 'sanju895', 'Samuel', 'Girma', 'Tola'),
(9, 'rahel09', 'rich8394', 'Rahel', 'Yohannes', 'Mekonnen'),
(10,'betty10', 'beti927', 'Betelhem', 'Dawit', 'Arega');

INSERT INTO PHONE (userID, phoneNumber)
VALUES
(1,0912345678),(1,0911223344),(2,0913334455),(3,0914445566),(4,0915556677),(5,0916667788),
(6,0917111222),(6,0911333444),(7,0912555666),(8,0913777888),(9,0914999000),(10,0912341272);

INSERT INTO PROCTOR (proctorID, userID)
VALUES
(1, 3),(2, 4),(3, 6),(4, 7),(5, 8);

INSERT INTO STUDENT (studentID, userID, gender, specialCondition, roomID, proctorID)
VALUES
(101, 1, 'Male', NULL,201,1),
(102, 2, 'Female', 'Disability', 202, 1),
(103, 5, 'Male', NULL,203, 2), 
(104, 6, 'Male', NULL,204, 3),
(105, 7, 'Female', NULL,205, 4),
(106, 8, 'Male', 'Medical',206, 5),
(107, 9, 'Female', NULL,207, 3),
(108,10, 'Female', NULL,208, 4);

INSERT INTO DORM_BLOCK (blockID, blockType, totalCapacity, specialCondition, proctorID)
VALUES
(10, 'Rectangular',474, NULL, 1),(11, 'Linear', 200, 'Special Needs', 2),
(12, 'Rectangular', 474, NULL, 3),(13, 'Rectangular', 474, NULL, 4),(14, 'Linear', 200, NULL, 5);

INSERT INTO ROOM (roomID, roomNumber, capacity, blockID)
VALUES
(201, 'ROOM101', 4, 10),(202, 'ROOM102', 4, 10),(203, 'ROOM201', 3, 11),(204, 'ROOM301', 4, 12),
(205, 'ROOM302', 4, 12),(206, 'ROOM101', 3, 13),(207, 'ROOM102', 3, 13),(208, 'ROOM201', 2, 14);

INSERT INTO COMMENT (commentID, studentID, proctorID, content, type)
VALUES
(1, 101, 1, 'Water problem in the block', 'Complaint'),
(2, 102, 1, 'Need room change', 'Request'),
(3, 104, 3, 'Light not working in the dorm', 'Complaint'),
(4, 105, 4, 'Request room near class', 'Request'),
(5, 106, 5, 'Medical room request', 'Request');

INSERT INTO REPORT (reportID, type, reportDate, proctorID)
VALUES
(1, 'Monthly Report', '2025-12-01', 1),
(2, 'Special Report', '2025-12-05', 2),
(3, 'Weekly Report', '2025-12-10', 3), 
(4, 'Monthly Report', '2025-12-15', 4),
(5, 'Incident Report', '2025-12-18', 5);

SELECT * FROM USERS;
SELECT * FROM STUDENT;
SELECT * FROM PROCTOR;
SELECT * FROM ROOM;
SELECT * FROM DORM_BLOCK;
SELECT * FROM COMMENT;
SELECT * FROM REPORT;

SELECT * FROM STUDENT WHERE gender = 'Female';
SELECT * FROM STUDENT WHERE specialCondition IS NOT NULL;
SELECT * FROM ROOM WHERE capacity >= 4;
SELECT * FROM USERS WHERE Fname = 'Hana';

SELECT DISTINCT gender FROM STUDENT;
SELECT * FROM USERS WHERE Fname LIKE 'A%';

UPDATE USERS
SET Lname = 'Abebe' WHERE userID = 5;
UPDATE STUDENT SET specialCondition = 'Medical' WHERE studentID = 107;

DELETE FROM COMMENT WHERE commentID = 5;

SELECT COUNT(*) AS TotalStudents FROM STUDENT; 
SELECT COUNT(*) AS FemaleStudents
FROM STUDENT WHERE gender = 'Female';

SELECT U.userID, U.Fname, U.Lname, S.studentID, S.gender
FROM USERS U JOIN STUDENT S ON U.userID = S.userID;

SELECT S.studentID, R.roomNumber, R.capacity
FROM STUDENT S JOIN ROOM R ON S.roomID = R.roomID;

SELECT U.userID, U.Fname, P.proctorID
FROM USERS U LEFT OUTER JOIN PROCTOR P ON U.userID = P.userID;

SELECT U.userID, U.Fname, P.proctorID
FROM USERS U RIGHT OUTER JOIN PROCTOR P ON U.userID = P.userID;

SELECT U.userID, U.Fname, P.proctorID
FROM USERS U FULL OUTER JOIN PROCTOR P ON U.userID = P.userID;

SELECT * FROM ROOM
WHERE capacity > ANY (SELECT capacity FROM ROOM WHERE capacity >= 3);

SELECT S.studentID, C.content, C.type
FROM STUDENT S JOIN COMMENT C ON S.studentID = C.studentID;

SELECT P.proctorID, R.type, R.reportDate
FROM PROCTOR P JOIN REPORT R ON P.proctorID = R.proctorID;