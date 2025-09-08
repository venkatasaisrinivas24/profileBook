-- fracto_schema.sql

CREATE TABLE Users (
    UserId INT PRIMARY KEY IDENTITY(1,1),
    Username NVARCHAR(255) NOT NULL UNIQUE,
    Password NVARCHAR(255) NOT NULL,
    Role NVARCHAR(50) NOT NULL -- e.g., 'User', 'Admin'
);

CREATE TABLE Specializations (
    SpecializationId INT PRIMARY KEY IDENTITY(1,1),
    SpecializationName NVARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Doctors (
    DoctorId INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(255) NOT NULL,
    SpecializationId INT NOT NULL,
    City NVARCHAR(255) NOT NULL,
    Rating DECIMAL(2,1) DEFAULT 0.0,
    FOREIGN KEY (SpecializationId) REFERENCES Specializations(SpecializationId)
);

CREATE TABLE Appointments (
    AppointmentId INT PRIMARY KEY IDENTITY(1,1),
    UserId INT NOT NULL,
    DoctorId INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    TimeSlot NVARCHAR(50) NOT NULL,
    Status NVARCHAR(50) NOT NULL, -- e.g., 'Booked', 'Cancelled', 'Completed'
    FOREIGN KEY (UserId) REFERENCES Users(UserId),
    FOREIGN KEY (DoctorId) REFERENCES Doctors(DoctorId)
);

CREATE TABLE Ratings (
    RatingId INT PRIMARY KEY IDENTITY(1,1),
    DoctorId INT NOT NULL,
    UserId INT NOT NULL,
    Rating INT NOT NULL CHECK (Rating >= 1 AND Rating <= 5),
    FOREIGN KEY (DoctorId) REFERENCES Doctors(DoctorId),
    FOREIGN KEY (UserId) REFERENCES Users(UserId)
);
