<<<<<<< HEAD
# 🏠 Property Tax Management System

A comprehensive property tax management application developed for Grade 11 IT PAT, built with Delphi/Object Pascal.

## 📋 Overview

This application is a **Property Tax Management System** that manages property listings, user profiles, tax calculations, and property transfers. It features both admin and user interfaces for comprehensive real estate management.

---

## 📸 Application Forms

| Login | User Menu | Admin Menu |
|-------|-----------|------------|
| ![Login](Forms/Login.png) | ![UserMenu](Forms/User_Menu.png) | ![AdminMenu](Forms/Admin_Menu.png) |

| Register Property | Filter Properties | Buyer Info |
|-------------------|-------------------|------------|
| ![Register](Forms/Register_Property.png) | ![Filter](Forms/Filter_Properties.png) | ![BuyerInfo](Forms/Buyer_Info.png) |

| Transfer Property | Invoice | User Admin |
|-------------------|---------|------------|
| ![Transfer](Forms/Transfer_Property.png) | ![Invoice](Forms/Invoice.png) | ![UserAdmin](Forms/Admin_Menu.png) |

| Deeds Tax | Transfer Duty Tax |
|-----------|-------------------|
| ![DeedsTax](Forms/Deeds_Tax.png) | ![TransferDutyTax](Forms/Transfer_Duty_Tax.png) |

---

## 👥 User Roles

### Admin Users
- Manage user accounts and admin privileges
- Configure tax laws (Deeds Tax & Transfer Duty Tax)
- View system statistics (Not fully integrated)
- Register new users/admins
- **Access:** Admin Menu → User Administration/Tax Configuration

### Regular Users
- Register properties for sale
- Search and filter available properties
- Buy properties
- Generate invoices
- **Access:** User Menu → Property Registration/Filter Properties

---

## 🗄️ Database Structure

The system uses a Microsoft Access database (`PAT_DB.MDB`) with the following tables:

| Table | Description | Key Fields |
|-------|-------------|------------|
| `tblCitizens` | Stores citizen/person information | Citizen_ID, First_Name, Last_Name, Email, Cell_Phone_Number |
| `tblProperties` | Manages property details and listings | Property_ID, Owner_ID, Address, Current_Value, For_Sale |
| `tblPropertyTransfer` | Tracks property transfers | Buyer_ID, Seller_ID, Property_ID, Transfer_Duty_Free |
| `tblDeedsDates` | Stores deed tax law effective dates | ID, Start_Date |
| `tblDeedsOfficeTax` | Defines deeds office tax rates | Tax_Law_Set, Purchase_Price, Deeds_Fee |
| `tblTransferDutyDate` | Stores transfer duty tax effective dates | ID, Start_Date |
| `tblTransferDutyTax` | Defines transfer duty tax rates | Tax_Law_Set, PurchasePrice, BaseTransferCost, PercentOverMax |

---

## 🔧 Key Features

### Property Management
- **Register Properties:** Complete property registration with owner details
- **Smart Search:** Filter properties by:
  - Number of bedrooms/bathrooms/garages
  - Property area and building floor area
  - Town location (dropdown selection)
  - Property type (house, apartment, etc.)
  - Sea view availability
  - Price range
- **Property Preview:** View filtered results with navigation controls
- **Sale Management:** Mark properties as sold upon purchase

### User Management
- **Registration:** Create new users with validated details
- **Profile Editing:** Modify user information
- **Profile Removal:** Delete user accounts
- **Persistence:** Save user data to `Users.txt` file
- **Role Assignment:** Assign Admin or User privileges  (Note that there is a button to bypass this and go to Admin menu for ease of access at the moment)

### Tax Configuration (Admin Only)
- **Transfer Duty Tax:** Set with sliding scale:
  - Base transfer cost
  - Percentage over maximum
  - Minimum purchase price threshold
- **Deeds Office Tax:** Configure flat-rate fees
- **Date Management:** Tax laws effective from specific dates
- **Historical View:** View all configured tax laws

### Property Transfer Process
1. **Buyer Registration:** ID validation and automatic data population
2. **Property Selection:** Browse available properties
3. **Cost Confirmation:** Verify transfer costs
4. **Invoice Generation:** Detailed breakdown:
   - Purchase price
   - Transfer duty calculation (sliding scale)
   - Deeds tax calculation
   - Miscellaneous fees (R1,000)
   - Final total

### Statistical Analysis (Admin - Combobox at bottom of admin menu)  
- **Min/Max Values:** View property value extremes
- **Average Calculation:** Calculate mean property value
- **Real-time Updates:** Query database for statistics

---

## 📁 Module List

| Unit | Purpose | Key Components |
|------|---------|----------------|
| `Login_U.pas` | Application login screen | Authentication, Background music |
| `AdminMenu_U.pas` | Admin main menu | Statistics, Navigation |
| `UserMenu_U.pas` | User main menu | Property registration, Filter |
| `RegisterProperty_U.pas` | Register new properties | Property details, Owner registration |
| `FilterProperties_U.pas` | Search and view properties | Filter builder, Property preview |
| `BuyerInfo_U.pas` | Buyer registration | ID validation, Data population |
| `TransferProperty_U.pas` | Handle property transfers | Cost verification, Data persistence |
| `Invoice_U.pas` | Generate invoices | Tax calculation, Rich text formatting |
| `RegisterUser_U.pas` | User/Admin account management | Profile management, File persistence |
| `DeedsTax_U.pas` | Deeds tax configuration | Date-based tax rules |
| `TransferDutyTax_U.pas` | Transfer duty tax configuration | Sliding scale tax setup |
| `dmPAT_DB_U.pas` | Database module | ADO connection, Query management |
| `UsersObject_u.pas` | User object class | Encapsulation, File I/O |

---

## ✅ Input Validation

The application includes comprehensive validation for:

| Field | Validation Rules |
|-------|------------------|
| **ID Number** | 13-digit numeric format |
| **Email** | Must contain '@' character |
| **Cell Number** | Exactly 10 digits (numeric only) |
| **Password** | Confirmation matching required |
| **Numeric Fields** | Must contain only digits |
| **Required Fields** | All fields validated before submission |
| **Date Fields** | Future dates only for tax rules |

---

## 🚀 Installation

### Prerequisites
- Embarcadero Delphi (or compatible Pascal IDE)
- Microsoft Access (or Access Database Engine)
- Windows OS (XP or later)

### Installation Steps
1. **Clone the repository**  

   ```bash
   git clone [your-repository-url]
   ```

2. **Set Up Database**  

    Copy PAT_DB.MDB to your project folder  
    Verify the database contains all required tables  
    Test the database connection using Access

3. **Configure Project**  

    Open the project file in Delphi  
    Check all units are included in the project  
    Set the project output directory (optional)

4. **Build and Run**  

    Build: Project → Build All Projects (Ctrl+Shift+F9)  
    Run: Run → Run (F9)  
    Debug: Run → Debug (F7)  

### Troubleshooting  

| Issue | Solution |
|-------|------------------|
| "Provider cannot be found" | Install Microsoft Access Database Engine |
| "File not found" errors | Ensure all files are in correct locations |
| Database connection fails	| Verify PAT_DB.MDB exists and is not corrupted |
| Image loading errors | Check the Pictures folder structure |
| Access denied errors | Run as administrator |

### 🔧 Configuration

**Users.txt Setup**

The application stores user credentials in Users.txt.  
The file is automatically created when registering users.  
Each user entry follows this format:  

```text  
ID Number:1234567890123  
Email:user@example.com  
Cell Number:0821234567  
Name:John  
Surname:Doe  
Username:johndoe  
Password:securepass  
User Type:User   
```

If no users exist, you must:  

- Run the application

- Access the Admin Menu

- Use the User Administration function

- Register an admin account

- Save changes

### 💡 Code Examples
**Database Query Method**

```pascal
procedure TdmPAT_DB.runSQL(sStatement: string);
begin
  qryA.Close;
  qryA.SQL.Text := sStatement;
  qryA.Open;
end;
```

**ID Validation Method**

```pascal
function TfrmBuyerInfo.CheckID(sID: string): Boolean;
begin
  // Check length = 13 digits
  if Length(sID) <> 13 then
    Exit(False);
  
  // Check all characters are numeric
  if not IsNumber(sID) then
    Exit(False);
  
  Result := True;
end;
```
**Property Filter Query**

```pascal
sSQL := 'SELECT * FROM tblProperties WHERE For_Sale=True';
if iBedrooms > -1 then
  sSQL := sSQL + ' AND Num_Bedrooms>=' + IntToStr(iBedrooms);
if iBathrooms > -1 then
  sSQL := sSQL + ' AND Num_Bathrooms>=' + IntToStr(iBathrooms);
  
// ... additional filters
```

### 📋 Known Issues  

- Background Music: Media player component may require additional codec support  

- Database Access: Ensure no other program has the database open  

- File Paths: The application uses relative paths; avoid moving files after installation  

- Access Version: Using older Access versions may require different connection strings  


### 🔄 Future Improvements   

- Implement SQL Server/MySQL support  

- Add property image uploads  

- Implement PDF invoice generation  

- Add email notification system  

- Create mobile companion app  

- Implement advanced reporting features  

- Add multi-language support  

- Implement user session management  


### 🙏 Acknowledgments  

Supervisor: IT Department  

Music Credits: MaxKoMusic  

Development Tools: Embarcadero Delphi  

Database: Microsoft Access  


### 📄 License Information  

MIT license
=======
# Property-Tax-Management-System
>>>>>>> 8ea3b73b71b6777091c6cc2c50d4be315cc06bbb
