-- =========================================
-- CREATE DATABASE
-- =========================================
CREATE DATABASE OnlineExamSystem;
GO

USE OnlineExamSystem;
GO

-- =========================================
-- USERS TABLE
-- =========================================
CREATE TABLE Users (
    user_id INT PRIMARY KEY IDENTITY(1,1),

    name VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL UNIQUE,

    password_hash VARCHAR(255) NOT NULL,

    role VARCHAR(20) NOT NULL
        CHECK (role IN ('student', 'teacher', 'admin')),

    is_active BIT NOT NULL DEFAULT 1,

    created_at DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- =========================================
-- COURSES TABLE
-- =========================================
CREATE TABLE Courses (
    course_id INT PRIMARY KEY IDENTITY(1,1),

    course_name VARCHAR(200) NOT NULL,

    course_code VARCHAR(50) NOT NULL UNIQUE,

    teacher_id INT NULL,

    CONSTRAINT FK_Courses_Teacher
        FOREIGN KEY (teacher_id)
        REFERENCES Users(user_id)
);
GO

-- =========================================
-- EXAMS TABLE
-- =========================================
CREATE TABLE Exams (
    exam_id INT PRIMARY KEY IDENTITY(1,1),

    title VARCHAR(200) NOT NULL,

    description TEXT NULL,

    duration_minutes INT NOT NULL
        CHECK (duration_minutes > 0),

    start_time DATETIME NOT NULL,

    end_time DATETIME NOT NULL,

    course_id INT NOT NULL,

    created_by INT NOT NULL,

    CONSTRAINT FK_Exams_Course
        FOREIGN KEY (course_id)
        REFERENCES Courses(course_id),

    CONSTRAINT FK_Exams_CreatedBy
        FOREIGN KEY (created_by)
        REFERENCES Users(user_id),

    CONSTRAINT CHK_Exam_Time
        CHECK (end_time > start_time)
);
GO

-- =========================================
-- QUESTIONS TABLE
-- =========================================
CREATE TABLE Questions (
    question_id INT PRIMARY KEY IDENTITY(1,1),

    exam_id INT NOT NULL,

    question_text TEXT NOT NULL,

    option_a VARCHAR(255) NOT NULL,

    option_b VARCHAR(255) NOT NULL,

    option_c VARCHAR(255) NOT NULL,

    option_d VARCHAR(255) NOT NULL,

    correct_option CHAR(1) NOT NULL
        CHECK (correct_option IN ('a', 'b', 'c', 'd')),

    marks INT NOT NULL DEFAULT 1
        CHECK (marks > 0),

    CONSTRAINT FK_Questions_Exam
        FOREIGN KEY (exam_id)
        REFERENCES Exams(exam_id)
        ON DELETE CASCADE
);
GO

-- =========================================
-- EXAM ATTEMPTS TABLE
-- =========================================
CREATE TABLE ExamAttempts (
    attempt_id INT PRIMARY KEY IDENTITY(1,1),

    student_id INT NOT NULL,

    exam_id INT NOT NULL,

    start_time DATETIME NOT NULL,

    submitted_at DATETIME NULL,

    total_score DECIMAL(5,2) NULL,

    status VARCHAR(20) NOT NULL
        CHECK (status IN ('in_progress', 'submitted', 'timed_out')),

    CONSTRAINT FK_ExamAttempts_Student
        FOREIGN KEY (student_id)
        REFERENCES Users(user_id),

    CONSTRAINT FK_ExamAttempts_Exam
        FOREIGN KEY (exam_id)
        REFERENCES Exams(exam_id)
);
GO

-- =========================================
-- ANSWERS TABLE
-- =========================================
CREATE TABLE Answers (
    answer_id INT PRIMARY KEY IDENTITY(1,1),

    attempt_id INT NOT NULL,

    question_id INT NOT NULL,

    selected_option CHAR(1) NOT NULL
        CHECK (selected_option IN ('a', 'b', 'c', 'd')),

    is_correct BIT NOT NULL,

    CONSTRAINT FK_Answers_Attempt
        FOREIGN KEY (attempt_id)
        REFERENCES ExamAttempts(attempt_id)
        ON DELETE CASCADE,

    CONSTRAINT FK_Answers_Question
        FOREIGN KEY (question_id)
        REFERENCES Questions(question_id)
);
GO

-- =========================================
-- OPTIONAL INDEXES FOR PERFORMANCE
-- =========================================

CREATE INDEX IDX_Questions_Exam
ON Questions(exam_id);

CREATE INDEX IDX_ExamAttempts_Student
ON ExamAttempts(student_id);

CREATE INDEX IDX_Answers_Attempt
ON Answers(attempt_id);

CREATE INDEX IDX_Exams_Course
ON Exams(course_id);
GO