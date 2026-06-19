Drop table Property_Table;
Create table Property_Table (
	Location_ID VARCHAR(30),
	Property_Type VARCHAR(20),
	Area_Squared INT,
	Num_Bedrooms INT,
	Num_Bathrooms INT,
	Sea_View VARCHAR(3),
	Current_Value INT,
	Owner_ID VARCHAR(13),
         PRIMARY KEY(Location_ID),
         FOREIGN KEY(Owner_ID) REFERENCES Citizen_Table(Citizen_ID)         
);
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('4 Marquette Crossing', 'Commercial residence', 118, 2, 1, 'Yes', 4246000, '0911805310714');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('83 Nobel Park', 'Primary residence', 74, 3, 2, 'Yes', 1584000, '0505702482897');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('0750 Basil Park', 'Primary residence', 128, 2, 2, 'No', 2289000, '1607553557224');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('4530 Mifflin Hill', 'Commercial residence', 170, 3, 5, 'Yes', 1308000, '2003852130610');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('0 Talmadge Alley', 'Special purpose', 88, 2, 3, 'Yes', 1651000, '2006911508171');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('5997 Stone Corner Park', 'Special purpose', 63, 1, 2, 'Yes', 2292000, '2011621331072');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('5 Sunnyside Road', 'Special purpose', 125, 1, 3, 'Yes', 4414000, '0303825683556');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('22509 Waxwing Road', 'Commercial residence', 150, 5, 3, 'No', 3284000, '0302225031024');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('0067 Forest Dale Terrace', 'Industrial', 170, 2, 4, 'Yes', 1637000, '1707290093532');
insert into Property_Table (Location_ID, Property_Type, Area_Squared, Num_Bedrooms, Num_Bathrooms, Sea_View, Current_Value, Owner_ID) values ('61179 Maple Street', 'Commercial residence', 79, 2, 5, 'No', 1686000, '0408907517121');
