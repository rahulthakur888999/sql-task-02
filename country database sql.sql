CREATE TABLE college (
id INT PRIMARY KEY,
name VARCHAR,
location VARCHAR,
courses_offered INT
);

select * from college; 

INSERT INTO college (id, name, location, courses_offered) 
VALUES
(1, 's.p college', 'Chandrapur', 22),
(2, 'Janta college', 'Ghughus', 14),
(3, 'Sunflower College', 'Pune', 22),
(4, 'Global high college', 'Bangalore', 20),
(5, 'Mahatma gandhi College', 'Hyderabad', 14),
(6, 'ARC tech Institute', 'Chennai', 15),
(7, 'V.V.M college', 'Kolkata', 19),
(8, 'Aster acedemy College', 'Jaipur', 22),
(9, 'Raisony College', 'Nagpur', 13),
(10, 'Prasad Medical college', 'Lucknow', 24);




create table Country (
SrNo int primary key,
countryName varchar(50),
Currency varchar(50),
Language varchar(50)
);

select * from Country;

INSERT INTO Country (SrNo, CountryName, Currency, Language)
VALUES
(1, 'India', 'Indian Rupee (INR)', 'Hindi, English'),
(2, 'United States', 'US Dollar (USD)', 'English'),
(3, 'United Kingdom', 'Pound Sterling (GBP)', 'English'),
(4, 'Japan', 'Japanese Yen (JPY)', 'Japanese'),
(5, 'China', 'Chinese Yuan (CNY)', 'Mandarin Chinese'),
(6, 'Germany', 'Euro (EUR)', 'German'),
(7, 'France', 'Euro (EUR)', 'French'),
(8, 'Russia', 'Russian Ruble (RUB)', 'Russian'),
(9, 'Brazil', 'Brazilian Real (BRL)', 'Portuguese'),
(10, 'Australia', 'Australian Dollar (AUD)', 'English');



create table India (
SrNo int primary key,
States_Names varchar(50),
Capital varchar(50),
C_Language varchar(50),
CountryId int,
foreign key (CountryId)
references Country(SrNo)
);

select * from India;

insert into India (SrNo, States_Names, Capital, C_Language, CountryId)
values
(1, 'Andhra Pradesh', 'Amaravati', 'Telugu', 1),
(2, 'Arunachal Pradesh', 'Itanagar', 'English', 1),
(3, 'Assam', 'Dispur', 'Assamese', 1),
(4, 'Bihar', 'Patna', 'Hindi', 1),
(5, 'Chhattisgarh', 'Raipur', 'Hindi', 1),
(6, 'Goa', 'Panaji', 'Konkani', 1),
(7, 'Gujarat', 'Gandhinagar', 'Gujarati', 1),
(8, 'Haryana', 'Chandigarh', 'Hindi', 1),
(9, 'Himachal Pradesh', 'Shimla', 'Hindi', 1),
(10, 'Jharkhand', 'Ranchi', 'Hindi', 1);




create table Village (
VillageId int Primary key,
VillageName varchar(100),
Population int,
StateId int,
foreign key (StateId) references India(SrNo)
);

select * from Village;

insert into Village (VillageId, VillageName, Population, StateId)
values
(1, 'Rampur', 12000, 1),
(2, 'Ballia Khera', 8500, 6),
(3, 'Shirgaon', 3500, 1),
(4, 'Hiwre Bazaar', 2200, 1),
(5, 'Veliyankode', 5000, 1),
(6, 'Punsari', 6000, 7),
(7, 'Narasapur', 8000, 1),
(8, 'Basar', 4500, 1),
(9, 'Mawlynnong', 500, 1),
(10, 'Khonoma', 2000, 1);

select * from Country;
select * from India;
select * from Village;
