CREATE TABLE Users {
    Id integer NOT NULL PRIMARY KEY AUTOINCREMENT,
    Username TEXT NOT NULL,
    Password TEXT NOT NULL,
    Email TEXT NOT NULL,
    AvatarUrl TEXT NOT NULL,
    IsPasswordTemporary integer NOT NULL DEFAULT 0
}

CREATE TABLE Courses {
    Id integer NOT NULL PRIMARY KEY AUTOINCREMENT,
    Title TEXT NOT NULL,
    Description TEXT NULL
}

CREATE TABLE Applications {
    Id integer NOT NULL PRIMARY KEY AUTOINCREMENT,
    UserId integer FOREIGN KEY REFERENCES Users(Id),
    Name TEXT NOT NULL,
    Phone TEXT NOT NULL,
    Email TEXT NOT NULL,
    Comment TEXT NOT NULL,
    Status TEXT NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
}

CREATE TABLE Histories {
    Id integer NOT NULL PRIMARY KEY AUTOINCREMENT,
    UserId integer FOREIGN KEY REFERENCES Users(Id),
    Expression TEXT NOT NULL,
    Result TEXT NOT NULL
}

CREATE TABLE CourseSections {
    Id integer NOT NULL PRIMARY KEY AUTOINCREMENT,
    CourseId integer FOREIGN KEY REFERENCES Courses(Id),
    Order integer NOT NULL,
    TheoryText TEXT NOT NULL,
    TheoryImageUrl TEXT NULL,
    HasPractice BOOLEAN NOT NULL,
    PracticeTask TEXT NOT NULL,
    PracticeExpectedAnswer TEXT NOT NULL
}

CREATE TABLE UserProgress {
    Id integer NOT NULL PRIMARY KEY AUTOINCREMENT,
    UserId integer FOREIGN KEY REFERENCES Users(Id),
    CourseId integer FOREIGN KEY REFERENCES Courses(Id),
    CompletedSectionsCount integer NOT NULL
}