unit UsersObject_u;

interface

type
  TUsers = class(TObject)
  private
  var
    fID: String[13];
    fEmail: String;
    fCellNumber: String[10];
    fName: String;
    fSurname: String;
    fUsername: String;
    fPassword: String;
    fUserType: String;
  public
constructor create(sID,sEmail, sCellNumber,sName, sSurname, sUsername,
  sPassWord, sUsertype: string);
    procedure saveToFile();

    function getID: string;
    function getEmail: string;
    function getCellNumber: string;
    function getName: string;
    function getSurname: string;
    function getUsername: string;
    function getPassword: string;
    function getUserType: string;


  end;

implementation

Uses
  SysUtils;
{ TUsers }

constructor TUsers.create(sID,sEmail, sCellNumber,sName, sSurname, sUsername,
  sPassWord, sUsertype: string);
begin
  fID := sID;
  fEmail:=sEmail;
  fCellNumber := sCellNumber;
  fName := sName;
  fSurname := sSurname;
  fUsername := sUsername;
  fPassword := sPassWord;
  fUserType := sUserType;
end;

function TUsers.getCellNumber: string;
begin
  Result := fCellNumber;
end;

function TUsers.getEmail: string;
begin
  Result:= fEmail;
end;

function TUsers.getID: string;
begin
  Result:= fID;
end;

function TUsers.getUserType: string;
begin
  Result := fUserType;
end;

function TUsers.getName: string;
begin
  Result := fName;
end;

function TUsers.getPassword: string;
begin
  Result := fPassword;
end;

function TUsers.getSurname: string;
begin
  Result := fSurname;
end;

function TUsers.getUsername: string;
begin
  Result := fUsername;
end;

procedure TUsers.saveToFile;
var
  fUsers: Textfile;
begin
//Save object/user data to textfile
  AssignFile(fUsers,'Users.txt')   ;
  Append(fUsers);
  Writeln(fUsers,Format('ID Number:%s', [getID]));
  Writeln(fUsers,Format('Email:%s',[getEmail]));
  Writeln(fUsers,Format('Cell Number:%s',[getCellNumber]));
  Writeln(fUsers,Format('Name:%s',[getName]));
  Writeln(fUsers,Format('Surname:%s',[getSurname]));
  Writeln(fUsers,Format('Username:%s',[getUsername]));
  Writeln(fUsers,Format('Password:%s',[getPassword]));
  Writeln(fUsers,Format('User Type:%s',[getUserType]));
   CloseFile(fUsers)  ;
end;


end.

