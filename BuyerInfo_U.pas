unit BuyerInfo_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.jpeg, Vcl.ExtCtrls,
  Vcl.Buttons, Vcl.StdCtrls;

type
  TfrmBuyerInfo = class(TForm)
    grpBuyer: TGroupBox;
    lblID: TLabel;
    lblEmail: TLabel;
    lblCellNumber: TLabel;
    lblName: TLabel;
    lblSurname: TLabel;
    lblStatus: TLabel;
    lblBuyer: TLabel;
    lblAlreadyRegistered: TLabel;
    edtID: TEdit;
    edtEmail: TEdit;
    edtCellNumber: TEdit;
    cmbStatus: TComboBox;
    edtName: TEdit;
    edtSurname: TEdit;
    btnConfirmBuy: TButton;
    BbtnReturn: TBitBtn;
    pnlBuyerInfo: TPanel;
    imgBackground: TImage;
    radgrpGender: TRadioGroup;
    procedure btnConfirmBuyClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure lblAlreadyRegisteredClick(Sender: TObject);
    function CheckID(sID: string): Boolean;
    function CheckEmail(sEmail: string): Boolean;
    function CheckLength(sString: string; iLength: integer): Boolean;
    function IsNumber(sString: string): Boolean;
    function IsEmpty(sString: string): Boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  var
    sBuyerId: string;
    sBuyerName: string;
  end;

var
  frmBuyerInfo: TfrmBuyerInfo;

implementation

{$R *.dfm}

uses dmPAT_DB_U, TransferProperty_U;

procedure TfrmBuyerInfo.btnConfirmBuyClick(Sender: TObject);
var
  sID: String;
  sEmail: string;
  sName: String;
  sCell: String;
  sSurname: String;
  sMaritialStatus: String;
  sGender: String;
  bContinue: Boolean;
begin
  bContinue := True;
  { All the input objects are validated, so that all the data
    you need to correct is displayed at once. There is a boolean that
    is set as false if any of the validation fails and the owner will
    not be registered(Until validation is correct)
    t


  }
  sID := edtID.Text;
  if CheckID(sID) = False then
  begin
    Showmessage('Please enter a valid ID');
    bContinue := False;

  end;
  sEmail := edtEmail.Text;
  if CheckEmail(sEmail) = False then
  begin
    bContinue := False;
    Showmessage('Please enter a valid Email');
  end;

  sCell := edtCellNumber.Text;
  if CheckLength(sCell, 10) = False then
  begin

    bContinue := False;
    Showmessage('Cell phone number must be 10 digits long');

  end;

  if IsNumber(sCell) = False then
  begin

    bContinue := False;
    Showmessage('Cell phone number must only consist of digits');

  end;

  sName := edtName.Text;
  if IsEmpty(sName) = True then
  begin
    bContinue := False;
    Showmessage('Please enter a name');
  end;

  sSurname := edtSurname.Text;
  if IsEmpty(sSurname) = True then
  begin
    bContinue := False;
    Showmessage('Please enter a surname');
  end;
  sMaritialStatus := cmbStatus.Items[cmbStatus.ItemIndex];
  sGender := radgrpGender.Items[radgrpGender.ItemIndex];

  if bContinue = True then
  begin

    with dmPAT_DB do
    begin
      if (tblCitizens.Locate('Citizen_ID', sID, [])) = False then
      begin

        tblCitizens.Insert;
        tblCitizens['Citizen_ID'] := sID;
        tblCitizens['Gender'] := sGender;
        tblCitizens['Marital_Status'] := sMaritialStatus;
        tblCitizens['First_Name'] := sName;
        tblCitizens['Last_Name'] := sSurname;
        tblCitizens['Cell_Phone_Number'] := sCell;
        tblCitizens['Email'] := sID;

        tblCitizens.Post;
        Showmessage('Buyer registered' + sLinebreak +
          'Proceeding with transfer...');
      end
      else
        Showmessage('Buyer ia already registered' + sLinebreak +
          'Proceeding with transfer...');
    end;

    sBuyerId := sID;
    sBuyerName := sSurname;;
    frmBuyerInfo.Hide;
    frmTransfer.Show;

  end;
end;

procedure TfrmBuyerInfo.FormActivate(Sender: TObject);
begin
  // Setting defaults for comboboxes and radiogroups
  cmbStatus.Text := 'Single';
  cmbStatus.ItemIndex := 0;
  radgrpGender.ItemIndex := 0;
end;

function TfrmBuyerInfo.IsEmpty(sString: string): Boolean;
begin
  // Checks if a string is empty and returns a boolean value
  if (length(sString) > 0) then
    result := False
  else
    result := True;
end;

function TfrmBuyerInfo.IsNumber(sString: string): Boolean;
var
  I: integer;
  bIsNumber: Boolean;
begin

  bIsNumber := True;

  for I := 1 to length(sString) do
  begin

    // Check if character in string is numerical character and returns a boolean value
    if NOT(CharInSet(sString[I], ['0' .. '9', ' ']) = True) then
    begin
      bIsNumber := False;
      break
    end;

  end;

  result := bIsNumber;
end;

function TfrmBuyerInfo.CheckEmail(sEmail: string): Boolean;
begin
  // Check if string contains an @ and returns a boolean value
  if (Pos('@', sEmail) > 0) then
    result := True
  else
  begin
    Showmessage('Please enter a valid Email');
    result := False;

  end;
end;

function TfrmBuyerInfo.CheckID(sID: string): Boolean;
var
  iID_Count: integer;
  iID_Length: integer;
  bID_IsNumbers: Boolean;
  bResult: Boolean;
begin
  bResult := True;
  // Check ID length
  iID_Length := length(sID);
  If (iID_Length <> 13) then
  begin
    Showmessage('ID is not the correct length');
    bResult := False;
  end;

  // Check if ID has only numbers in
  bID_IsNumbers := True;
  iID_Count := 1;
  While (iID_Count < iID_Length) AND (bID_IsNumbers = True) do
  begin
    if NOT(CharInSet(sID[iID_Count], ['0' .. '9']) = True) then

      bID_IsNumbers := False;

    Inc(iID_Count);
  end;

  If bID_IsNumbers = False then
  begin
    Showmessage('The ID must only contain numbers');
    bResult := False;
  end;
  result := bResult;

end;

function TfrmBuyerInfo.CheckLength(sString: string; iLength: integer): Boolean;
begin

  // Checks if a string is a specific length
  if length(sString) <> iLength then
    result := False
  else
    result := True

end;

procedure TfrmBuyerInfo.lblAlreadyRegisteredClick(Sender: TObject);
var
  sID: string;
begin
  { The user can type in the owner's ID and if the owner is registered
    in the database, his/her information will be filled in the
    corresponding components and objects
    (saves time if the owner is already registered) }
  sID := Inputbox('Buyer already registered?', 'Please enter buyer ID', '');
  with dmPAT_DB do
  begin
    if (tblCitizens.Locate('Citizen_ID', sID, [])) = False then
    begin

      Showmessage('Buyer not registered in the database');

    end
    else
    begin

      Showmessage('Buyer is already registered' + sLinebreak +
        'Proceeding with transfer...');

      sBuyerId := tblCitizens['Citizen_ID'];
      sBuyerName := tblCitizens['First_Name'];
      frmBuyerInfo.Hide;
      frmTransfer.Show;
    end;

  end;
end;

end.
