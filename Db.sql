CREATE TABLE Admin (
    admin_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(50) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Trainer(
trainer_id int primary key AUTO_INCREMENT,
first_name varchar(50),
last_name varchar(50),
contact_number varchar(10) UNIQUE NOT NULL,
email varchar(50) UNIQUE NOT NULL,
password varchar(50) NOT NULL,
salary int
);

CREATE TABLE MEMBER(
 member_id int primary key AUTO_INCREMENT,
 first_name varchar(50) not null,
 last_name varchar(50) not null,
 gender varchar(10) not null,
 date_of_birth Date,
 contact_number varchar(10) unique not null,
 email varchar(50) unique not null,
 password varchar(50) not null,
 address varchar(50) not null,
 registration_date date
);

CREATE TABLE MEMBERSHIP_PLAN(
   plan_id int primary key AUTO_INCREMENT,
   plan_name varchar(50),
   duration int,
   fee int,
   description varchar(50)

);
CREATE TABLE TRAINER_ASSIGNMENT (
    assignment_id INT PRIMARY KEY AUTO_INCREMENT,
    trainer_id INT NOT NULL,
    member_id INT NOT NULL,
    assigned_date DATE,
    end_date DATE,
    status VARCHAR(10),

    FOREIGN KEY (trainer_id)
        REFERENCES TRAINER(trainer_id),

    FOREIGN KEY (member_id)
        REFERENCES MEMBER(member_id)
);

CREATE TABLE MEMBERSHIP(
 membership_id int PRIMARY KEY AUTO_INCREMENT,
 member_id int  not null,
 plan_id int  not null,
 start_date DATE,
 expiry_date DATE,
 amount_paid int,
 staus varchar(20),

 Foreign Key (member_id) REFERENCES member(member_id),
 Foreign Key (plan_id) REFERENCES membership_plan(plan_id)


);
