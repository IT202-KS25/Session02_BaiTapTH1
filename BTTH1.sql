create database Persons_DB;

USE Persons_DB;

create table Persons (
	personId int primary key,
    lastName varchar(255) not null,
    firstName varchar(255) not null,
    email varchar(100) unique not null,
    address varchar(255),
    city varchar(255)
);

create table hobbies (
	id int primary key,
    name varchar(100) not null check (length(name) > 4),
	personId int,
    foreign key (personId) references Persons(personId)
);