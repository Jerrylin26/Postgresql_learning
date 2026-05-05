CREATE TABLE Admin(
	Account int NOT NULL,
	Password int NOT NULL,
	AdminID int generated always as identity primary key,
	Create_data timestamp default now()
);

CREATE TABLE BasicInfo(
	Name varchar(20) NOT NULL,
	Sex bit(1) NOT NULL,
	Zodiac varchar(10) NOT NULL,
	Age int NOT NULL,
	Home_num varchar(20) ,
	Phone varchar(20) ,
	Job varchar(20) ,
	Character_type varchar(10) ,
	Lunar_birthday date,
	Birthday date,
	Identical_num varchar(11) ,
	Household_address varchar(100),
	Current_address varchar(100),
	Postal_code_cur varchar(10) ,
	Postal_code_household varchar(10) ,
	Note varchar(200) ,
	MID int generated always as identity primary key
);

CREATE TABLE Donation_Household(
	DH_ID int generated always as identity primary key,
	HouseID int NOT NULL,
	Is_Dipper bit(1) NOT NULL,
	Is_Taisui bit(1) NOT NULL,
	Is_PeaceLight bit(1) NOT NULL,
	Dipper_big bit(1) NOT NULL,
	Dipper_small bit(1) NOT NULL,
	Note varchar(300) NULL
);


CREATE TABLE Donation_Individual(
	DI_ID int generated always as identity primary key,
	MID int NOT NULL,
	BlessingLight600 bit(1) NOT NULL,
	BlessingLight700 bit(1) NOT NULL,
	BlessingLight800 bit(1) NOT NULL,
	BlessingLight1000 bit(1) NOT NULL,
	Note varchar(300) 
);


CREATE TABLE Donation_Operation(
	DonationID int generated always as identity primary key,
	PID int NOT NULL,
	Date date NOT NULL,
	Price int NOT NULL,
	Donation_Type varchar(50) NOT NULL,
	Note varchar(200)
);

CREATE TABLE Household(
	HID int generated always as identity primary key,
	Is_using bit(1) NOT NULL
);


CREATE TABLE HouseholdMember(
	HouseholdID int generated always as identity primary key,
	MemberID int NOT NULL,
	Member_no int NOT NULL,
	House_ID int NOT NULL,
	Is_head bit(1) NOT NULL,
	Start_date date NOT NULL,
	End_date date NULL
);


CREATE TABLE MailInfo(
	MailInfo int generated always as identity primary key,
	PrintType varchar(10) NOT NULL,
	PrintDirection varchar(10) NOT NULL,
	Amount int NOT NULL
);


CREATE TABLE PrayerDocument(
	PD_ID int generated always as identity primary key,
	Path varchar(300) NOT NULL
);
