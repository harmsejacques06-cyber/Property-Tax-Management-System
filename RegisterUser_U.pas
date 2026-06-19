unit RegisterUser_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg,
  Vcl.Buttons, Vcl.StdCtrls, System.UITypes;

type
  TfrmUserAdminRegistration = class(TForm)
    grpBuyer: TGroupBox;
    lblID: TLabel;
    lblEmail: TLabel;
    lblCellNumber: TLabel;
    lblName: TLabel;
    lblSurname: TLabel;
    lblBuyer: TLabel;
    edtID: TEdit;
    edtEmail: TEdit;
    edtCellNumber: TEdit;
    edtName: TEdit;
    edtSurname: TEdit;
    btnRegister: TButton;
    imgBackground: TImage;
    pnlBuyerInfo: TPanel;
    radgrpUserType: TRadioGroup;
    lblUsername: TLabel;
    edtUsername: TEdit;
    lblPassword: TLabel;
    edtPassword: TEdit;
    edtConfirmPassword: TEdit;
    lblConfirmPassword: TLabel;
    grpRegister: TGroupBox;
    cmbProfile: TComboBox;
    btnRemoveProfile: TButton;
    btnEditProfile: TButton;
    BbtnReturn: TBitBtn;
    btnConfirmEdit: TButton;
    btnSaveChanges: TButton;
    procedure btnRegisterClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnRemoveProfileClick(Sender: TObject);
    procedure btnEditProfileClick(Sender: TObject);
    procedure btnConfirmEditClick(Sender: TObject);
    procedure btnSaveChangesClick(Sender: TObject);
    procedure BbtnReturnClick(Sender: TObject);
  private
    procedure LoadProfiles;
    procedure ClearInput;
    function CheckID(sID: string): Boolean;
    function CheckLength(sString: string; iLength: integer): Boolean;
    function IsNumber(sString: string): Boolean;
    function CheckEmail(sEmail: string): Boolean;

    { Private declarations }
  var
    arrUsers: array of array of string;
    iArrPointer: integer;
    arrLength: integer;

  public
    { Public declarations }

  end;

var
  frmUserAdminRegistration: TfrmUserAdminRegistration;

implementation

{$R *.dfm}

uses UsersObject_u, UserMenu_U;

procedure TfrmUserAdminRegistration.btnRegisterClick(Sender: TObject);
var // Good
  sID: String;
  sEmail: String;
  sCellNumber: String;
  sName: String;
  sSurname: String;
  sUsername: String;
  sPassWord: String;
  sUserType: String;
  sPasswordcheck: String;
begin
  // Marshal the data for registering the user or admin
  sID := edtID.Text;
  sEmail := edtEmail.Text;
  sCellNumber := edtCellNumber.Text;
  sName := edtName.Text;
  sSurname := edtSurname.Text;
  sUsername := edtUsername.Text;
  sPassWord := edtPassword.Text;
  sPasswordcheck:=edtConfirmPassword.Text;
  sUserType := radgrpUserType.Items[radgrpUserType.ItemIndex];

  // Validate if the fields are empty
  if (sID = '') OR (sEmail = '') OR (sCellNumber = '') OR (sName = '') OR
    (sSurname = '') OR (sUsername = '') OR (sPassWord = '') then
  begin
    showmessage
      ('Please enter all the necessary information for the registration of a new user');
  end
  else
  begin
    // Check if the ID number is valid
    if CheckID(sID) = True then
    begin

      if IsNumber(sCellNumber) = False then
        showmessage('Please enter a cell number that consists of digits')
      else
      begin
        If CheckEmail(sEmail) = True then
        begin
        if sPassWord=sPasswordcheck then
        begin
          // Temporarily store the new user's details(profile) in the dynamic array
          arrUsers[1, iArrPointer] := sID;
          arrUsers[2, iArrPointer] := sEmail;
          arrUsers[3, iArrPointer] := sCellNumber;
          arrUsers[4, iArrPointer] := sName;
          arrUsers[5, iArrPointer] := sSurname;
          arrUsers[6, iArrPointer] := sUsername;
          arrUsers[7, iArrPointer] := sPassWord;
          arrUsers[8, iArrPointer] := sUserType;

          // Add new profile username to the combobox(this allows to to edit the profile before saving all changes)
          cmbProfile.Items.Add(sUsername);
          cmbProfile.ItemIndex := iArrPointer - 1;
          inc(iArrPointer);
          ClearInput;

          showmessage
            ('User to be registered, Please remember to save once you are done');

        end
        else
        showmessage('Passwords do not match');

        end
        else
          showmessage('Please enter a valid Email');
      end

    end;
  end

end;

procedure TfrmUserAdminRegistration.BbtnReturnClick(Sender: TObject);

begin
  // Confirm that you wish to exit this form without saving all the changes you have made
  if MessageDlg
    ('Any changes or new registrations made WILL NOT be saved.  Return now?',
    mtConfirmation, [mbYes, mbNo], 0, mbYes) = mrYes then
  begin
    frmUserAdminRegistration.Hide;
    frmUserMenu.Show;
  end

end;

procedure TfrmUserAdminRegistration.btnConfirmEditClick(Sender: TObject);
var // Good
  sID: String;
  sEmail: String;
  sCellNumber: String;
  sName: String;
  sSurname: String;
  sUsername: String;
  sPassWord: String;
  sUserType: String;
  iProfile: integer;
begin
  // Marchal the user's edited data
  sID := edtID.Text;
  sEmail := edtEmail.Text;
  sCellNumber := edtCellNumber.Text;
  sName := edtName.Text;
  sSurname := edtSurname.Text;
  sUsername := edtUsername.Text;
  sPassWord := edtPassword.Text;
  sUserType := radgrpUserType.Items[radgrpUserType.ItemIndex];

  iProfile := cmbProfile.ItemIndex + 1;

  // Update the user's data in the dynamic array
  arrUsers[1, iProfile] := sID;
  arrUsers[2, iProfile] := sEmail;
  arrUsers[3, iProfile] := sCellNumber;
  arrUsers[4, iProfile] := sName;
  arrUsers[5, iProfile] := sSurname;
  arrUsers[6, iProfile] := sUsername;
  arrUsers[7, iProfile] := sPassWord;
  arrUsers[8, iProfile] := sUserType;

  // Update the profile combobox with the user's new username
  cmbProfile.Items[cmbProfile.ItemIndex] := sUsername;
  cmbProfile.ItemIndex := iProfile - 1;
  ClearInput;

  // Confirm the edit of the user's profile
  btnRegister.enabled := True;
  btnRemoveProfile.enabled := True;
  btnSaveChanges.enabled := True;
  BbtnReturn.enabled := True;
  btnEditProfile.Show;
  btnConfirmEdit.Hide;
  showmessage
    ('User details to changed, Please remember to save once you are done');

end;

procedure TfrmUserAdminRegistration.btnEditProfileClick(Sender: TObject);
var
  iProfile: integer;
begin

  iProfile := cmbProfile.ItemIndex + 1;

  // Display the selected user's details in the necessary fields
  edtID.Text := arrUsers[1, iProfile];
  edtEmail.Text := arrUsers[2, iProfile];
  edtCellNumber.Text := arrUsers[3, iProfile];
  edtName.Text := arrUsers[4, iProfile];
  edtSurname.Text := arrUsers[5, iProfile];
  edtUsername.Text := arrUsers[6, iProfile];
  edtPassword.Text := arrUsers[7, iProfile];
  edtConfirmPassword.Text := arrUsers[7, iProfile];
  if arrUsers[8, iProfile] = 'Admin' then
    radgrpUserType.ItemIndex := 1
  else
    radgrpUserType.ItemIndex := 0;

  // Gets the GUI in insert mode
  btnRegister.enabled := False;
  btnRemoveProfile.enabled := False;
  btnSaveChanges.enabled := False;
  BbtnReturn.enabled := False;
  btnEditProfile.Hide;
  btnConfirmEdit.Show;
  cmbProfile.Enabled:=false;
end;

procedure TfrmUserAdminRegistration.btnRemoveProfileClick(Sender: TObject);

begin

  // Changes the user's profile name to an empty string in the array, once the admin is done making changes,
  // all profiles' usernames that are empty in the array will be removed
  arrUsers[1, (cmbProfile.ItemIndex + 1)] := '';
  showmessage(cmbProfile.Items[cmbProfile.ItemIndex] + ' Profile' +
    cmbProfile.Items[cmbProfile.ItemIndex] + 'to be removed');
  // Changes the user's username in the combobox to:to be removed(Gives an indication to the current admin user
  // that the profile will be removed )
  cmbProfile.Items[cmbProfile.ItemIndex] := 'Profile to be removed';

end;

procedure TfrmUserAdminRegistration.btnSaveChangesClick(Sender: TObject);
var
  fUsers: Textfile;
  I: integer;
  objUser: TUsers;
begin
  // Rewrite the users' text file including the new changes
  AssignFile(fUsers, 'Users.txt');
  rewrite(fUsers);
  closefile(fUsers);
  // The User objects include a function that allows the user objects to be saved to a file
  // The iArrPointer variabe keeps track of the number of users
  for I := 1 to iArrPointer do
  begin
    if NOT(arrUsers[1, I] = '') then
    begin
      objUser := UsersObject_u.TUsers.create(arrUsers[1, I], arrUsers[2, I],
        arrUsers[3, I], arrUsers[4, I], arrUsers[5, I], arrUsers[6, I],
        arrUsers[7, I], arrUsers[8, I]);
      objUser.saveToFile;

    end;
  end;

  showmessage('Users have been registered');
end;

procedure TfrmUserAdminRegistration.LoadProfiles;
var
  fUsers: Textfile;
  sLine: string;
  iCount: integer;

begin
  // Set Dynamic Array DEFAULT length
  arrLength := 20;
  SetLength(arrUsers, 9, arrLength);

  // Load File that contains user's data
  AssignFile(fUsers, 'Users.txt');
  if FileExists('Users.txt') then
  begin
    reset(fUsers);

    // Set array counter and pointer
    iCount := 0;
    iArrPointer := 1;
    while not EOF(fUsers) do
    begin
      inc(iCount);
      if iCount - 8 = 0 then
      // End of Profile data, Set pointer for next profile's data
      begin
        iCount := 0;
        Readln(fUsers, sLine);

        inc(iArrPointer);
        if iArrPointer = arrLength - 1 then

        // Dynamic Array is too small, Expanding array to contain data
        begin

          arrLength := arrLength * 2;
          SetLength(arrUsers, 9, arrLength);
        end;

      end
      else
      begin

        // Write User's data to array and profile combobox
        Readln(fUsers, sLine);
        if pos('Username:', sLine) = 1 then
          cmbProfile.Items.Add(copy(sLine, pos(':', sLine) + 1));

        arrUsers[iCount, iArrPointer] := (copy(sLine, pos(':', sLine) + 1));
      end;
    end;

  end
  else
    rewrite(fUsers);
  closefile(fUsers);
end;

function TfrmUserAdminRegistration.IsNumber(sString: string): Boolean;
var
  I: integer;
  bIsNumber: Boolean;
begin

  bIsNumber := True;

  for I := 1 to length(sString) do
  begin

    // Check if character in string is numerical character
    if NOT(CharInSet(sString[I], ['0' .. '9', ' ']) = True) then
    begin
      bIsNumber := False;
      break
    end;

  end;

  result := bIsNumber;
end;

function TfrmUserAdminRegistration.CheckID(sID: string): Boolean;
var
  iID_Count: integer;
  iID_Length: integer;
  bID_IsNumbers: Boolean;
  bresult: Boolean;
begin
  bresult := True;
  // Check ID length
  iID_Length := length(sID);
  If (iID_Length <> 13) then
  begin
    showmessage('ID is not the correct length');
    bresult := False;
  end;

  // Check if ID has only numbers in
  bID_IsNumbers := True;
  iID_Count := 1;
  While (iID_Count < iID_Length) AND (bID_IsNumbers = True) do
  begin
    if CharInSet(sID[iID_Count], ['0' .. '9']) then
      bID_IsNumbers := False;

    inc(iID_Count);
  end;

  If bID_IsNumbers = False then
  begin
    showmessage('The ID must only contain numbers');
    bresult := False;
  end;
  result := bresult;
end;

function TfrmUserAdminRegistration.CheckLength(sString: string;
  iLength: integer): Boolean;
begin

  if length(sString) <> iLength then
    result := False
  else
    result := True

end;

function TfrmUserAdminRegistration.CheckEmail(sEmail: string): Boolean;
begin
  if (pos('@', sEmail) > 0) then
    result := True
  else
  begin
    showmessage('Please enter a valid Email');
    result := False;

  end;
end;

procedure TfrmUserAdminRegistration.ClearInput;
begin
  edtID.clear;
  edtEmail.clear;
  edtCellNumber.clear;
  edtName.clear;
  edtSurname.clear;
  edtUsername.clear;
  edtPassword.clear;
  edtConfirmPassword.clear;
end;

procedure TfrmUserAdminRegistration.FormActivate(Sender: TObject);
begin
  LoadProfiles; // Loads profiles from the textfile to the dynamic array
  btnConfirmEdit.Hide;
  cmbProfile.ItemIndex := 0;
  radgrpUserType.ItemIndex := 0;
end;

end.
