drop table Property_Transfer_Table;
create table Property_Transfer_Table (
	Property_Transfer_ID INT,
	Buyer_ID VARCHAR(13),
	Seller_ID VARCHAR(13),
	Property_ID VARCHAR(30),
	Transfer_Duty_Free VARCHAR(11),
         PRIMARY KEY(Property_Transfer_ID),
         FOREIGN KEY(Buyer_ID) REFERENCES Citizen_Table(Citizen_ID),
         FOREIGN KEY(Seller_ID) REFERENCES Citizen_Table(Citizen_ID)  
);
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (1, '2203500817017', '0911805310714', '78 Ilene Alley', 'Divorce');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (2, '1708480983991', '0505702482897', '28 Spenser Court', 'Inheritance');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (3, '1401248967248', '1607553557224', '63 Mallory Point', 'None');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (4, '2706694154717', '2003852130610', '7 Memorial Center', 'Low_Value');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (5, '2209855440193', '2006911508171', '13362 Dorton Park', 'Inheritance');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (6, '2412599735781', '2011621331072', '15601 Merchant Court', 'Low_Value');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (7, '1707393341064', '0303825683556', '466 Clyde Gallagher Trail', 'None');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (8, '0110767781242', '0302225031024', '43 Golf Street', 'Divorce');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (9, '0801655836669', '1707290093532', '257 Orin Trail', 'Inheritance');
insert into Property_Transfer_Table (Property_Transfer_ID, Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free) values (10, '0407002633125', '0408907517121', '5435 Bluestem Junction', 'Inheritance');
