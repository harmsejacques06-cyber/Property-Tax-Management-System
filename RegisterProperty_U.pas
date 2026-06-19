unit RegisterProperty_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg,
  Vcl.Buttons, Vcl.StdCtrls, Vcl.Samples.Spin;

type
  TfrmRegisterProperty = class(TForm)
    imgBackground: TImage;
    pnlAddProperty: TPanel;
    grpProperty: TGroupBox;
    lblNumBedrooms: TLabel;
    lblNumBathrooms: TLabel;
    edtPropertyArea: TEdit;
    edtBuildingArea: TEdit;
    sedNumBedrooms: TSpinEdit;
    sedNumBathrooms: TSpinEdit;
    sedGarages: TSpinEdit;
    lblNumGarageParkings: TLabel;
    lblPropertyArea: TLabel;
    lblBuildingArea: TLabel;
    edtAddress: TEdit;
    lblAddress: TLabel;
    lblTownLocated: TLabel;
    cmbTown: TComboBox;
    lblValue: TLabel;
    sedValue: TSpinEdit;
    lblPropertyType: TLabel;
    cmbPropertyType: TComboBox;
    lblProperty: TLabel;
    grpOwner: TGroupBox;
    lblID: TLabel;
    lblEmail: TLabel;
    lblCellNumber: TLabel;
    lblName: TLabel;
    lblSurname: TLabel;
    lblStatus: TLabel;
    lblOwner: TLabel;
    edtID: TEdit;
    edtEmail: TEdit;
    edtCellNumber: TEdit;
    cmbStatus: TComboBox;
    edtName: TEdit;
    edtSurname: TEdit;
    lblAlreadyRegistered: TLabel;
    btnRegister: TButton;
    BbtnReturn: TBitBtn;
    radgrpGender: TRadioGroup;
    chkSeaView: TCheckBox;
    btnEdit: TButton;
    btnRegisterChanges: TButton;
    procedure BbtnReturnClick(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    function CheckID(sID: string): Boolean;
    function CheckEmail(sEmail: string): Boolean;
    function CheckLength(sString: string; iLength: integer): Boolean;
    function IsNumber(sString: string): Boolean;
    function IsEmpty(sString: string): Boolean;
    procedure FormActivate(Sender: TObject);
    procedure lblAlreadyRegisteredClick(Sender: TObject);
    procedure btnEditClick(Sender: TObject);
    procedure btnRegisterChangesClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRegisterProperty: TfrmRegisterProperty;

implementation

{$R *.dfm}

uses UserMenu_U, dmPAT_DB_U;

procedure TfrmRegisterProperty.BbtnReturnClick(Sender: TObject);
begin
  frmRegisterProperty.Hide;
  frmUserMenu.Show;
end;

procedure TfrmRegisterProperty.btnEditClick(Sender: TObject);
begin
  btnRegister.Hide;
  btnEdit.Hide;
  lblAlreadyRegistered.Hide;
  btnRegisterChanges.Show;

      edtEmail.Enabled := true;
      edtCellNumber.Enabled := true;
      edtName.Enabled := true;
      edtSurname.Enabled := true;
      cmbStatus.Enabled := true;
      radgrpGender.Enabled := true;


end;

procedure TfrmRegisterProperty.btnRegisterChangesClick(Sender: TObject);
var
  sGender: string;
  sMaritialStatus: string;
  sSurname: String;
  sName: String;
  sCell: String;
  sEmail: String;
  sID: String;
  bContinue: Boolean;
begin
bContinue:=true;
   sID := edtID.Text;
    if CheckID(sID) = false then
    begin
      showmessage('Please enter a valid ID');
      bContinue := false;

    end;
    sEmail := edtEmail.Text;
    if CheckEmail(sEmail) = false then
    begin
      bContinue := false;
      showmessage('Please enter a valid Email');
    end;

    sCell := edtCellNumber.Text;
    if CheckLength(sCell, 10) = false then
    begin

      bContinue := false;
      showmessage('Cell phone number must be 10 digits long');

    end;

    if IsNumber(sCell) = false then
    begin

      bContinue := false;
      showmessage('Cell phone number must only consist of digits');

    end;

    sName := edtName.Text;
    if IsEmpty(sName) = True then
    begin
      bContinue := false;
      showmessage('Please enter a name');
    end;

    sSurname := edtSurname.Text;
    if IsEmpty(sSurname) = True then
    begin
      bContinue := false;
      showmessage('Please enter a surname');
    end;
    sMaritialStatus := cmbStatus.Items[cmbStatus.ItemIndex];
    sGender := radgrpGender.Items[radgrpGender.ItemIndex];

    if bContinue = True then
    begin

      with dmPAT_DB do
      begin

          tblCitizens.Edit;
          tblCitizens['Gender'] := sGender;
          tblCitizens['Marital_Status'] := sMaritialStatus;
          tblCitizens['First_Name'] := sName;
          tblCitizens['Last_Name'] := sSurname;
          tblCitizens['Cell_Phone_Number'] := sCell;
          tblCitizens['Email'] := sEmail;
          tblCitizens.Post;


         btnRegister.Show;
         btnRegisterChanges.Hide;
          showmessage('Details have been changed');
        
      end;
    end;
end;

procedure TfrmRegisterProperty.btnRegisterClick(Sender: TObject);
var
  sID: String;
  sEmail: string;
  sName: String;
  sCell: String;
  sSurname: String;
  sMaritialStatus: String;
  sGender: String;
  bContinue: Boolean;
  iAreaProperty: integer;
  iFloorArea: integer;
  iBathrooms: integer;
  iBedrooms: integer;
  iGarages: integer;
  sTown: String;
  sAddress: String;
  iValue: integer;
  sPropertyType: string;
begin
  bContinue := True;

  if (IsEmpty(edtPropertyArea.Text) = True) OR
    (IsEmpty(edtBuildingArea.Text) = True) OR (IsEmpty(edtAddress.Text) = True)
  then
  begin

    showmessage
      ('Please do not leave any of the fields that are needed to register the property empty');
  end
  else
  begin
    iAreaProperty := strtoint(edtPropertyArea.Text);
    if NOT(iAreaProperty > 0) then
    begin
      showmessage('Please enter a property area that is greater than 0');
      bContinue := false;
    end;

    iFloorArea := strtoint(edtBuildingArea.Text);
    iBathrooms := sedNumBedrooms.Value;
    iBedrooms := sedNumBedrooms.Value;
    iGarages := sedGarages.Value;
    sTown := cmbTown.Items[cmbTown.ItemIndex];
    sAddress := edtAddress.Text;
    iValue := sedValue.Value;
    sPropertyType := cmbPropertyType.Items[cmbPropertyType.ItemIndex];

    sID := edtID.Text;
    if CheckID(sID) = false then
    begin
      showmessage('Please enter a valid ID');
      bContinue := false;

    end;
    sEmail := edtEmail.Text;
    if CheckEmail(sEmail) = false then
    begin
      bContinue := false;
      showmessage('Please enter a valid Email');
    end;

    sCell := edtCellNumber.Text;
    if CheckLength(sCell, 10) = false then
    begin

      bContinue := false;
      showmessage('Cell phone number must be 10 digits long');

    end;

    if IsNumber(sCell) = false then
    begin

      bContinue := false;
      showmessage('Cell phone number must only consist of digits');

    end;

    sName := edtName.Text;
    if IsEmpty(sName) = True then
    begin
      bContinue := false;
      showmessage('Please enter a name');
    end;

    sSurname := edtSurname.Text;
    if IsEmpty(sSurname) = True then
    begin
      bContinue := false;
      showmessage('Please enter a surname');
    end;
    sMaritialStatus := cmbStatus.Items[cmbStatus.ItemIndex];
    sGender := radgrpGender.Items[radgrpGender.ItemIndex];

    if bContinue = True then
    begin

      with dmPAT_DB do
      begin
        if (tblCitizens.Locate('Citizen_ID', sID, [])) = false then
        begin

          tblCitizens.Insert;
          tblCitizens['Citizen_ID'] := sID;
          tblCitizens['Gender'] := sGender;
          tblCitizens['Marital_Status'] := sMaritialStatus;
          tblCitizens['First_Name'] := sName;
          tblCitizens['Last_Name'] := sSurname;
          tblCitizens['Cell_Phone_Number'] := sCell;
          tblCitizens['Email'] := sEmail;
          tblCitizens.Post;

          tblProperties.Insert;
          tblProperties['Num_Bedrooms'] := iBedrooms;
          tblProperties['Num_Bathrooms'] := iBathrooms;
          tblProperties['Num_Garages'] := iGarages;
          tblProperties['Building_Floor_Area'] := iFloorArea;
          tblProperties['Property_Area'] := iAreaProperty;
          tblProperties['Town'] := Uppercase(sTown);
          tblProperties['Property_Type'] := sPropertyType;
          tblProperties['Address'] := Uppercase(sAddress);
          tblProperties['Current_Value'] := iValue;
          tblProperties['Sea_View'] := chkSeaView.Checked;
          tblProperties['For_Sale'] := True;
          tblProperties['Owner_ID'] := sID;
          tblProperties.Post;
        end;
      end;
    end;
  end;
end;

function TfrmRegisterProperty.CheckEmail(sEmail: string): Boolean;
begin
  if (Pos('@', sEmail) > 0) then
    result := True
  else
  begin
    showmessage('Please enter a valid Email');
    result := false;

  end;
end;

function TfrmRegisterProperty.CheckID(sID: string): Boolean;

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
    showmessage('ID is not the correct length');
    bResult := false;
  end;

  // Check if ID has only numbers in
  bID_IsNumbers := True;
  iID_Count := 1;
  While (iID_Count < iID_Length) AND (bID_IsNumbers = True) do
  begin
    if NOT(CharInSet(sID[iID_Count], ['0' .. '9']) = True) then
      bID_IsNumbers := false;

    Inc(iID_Count);
  end;

  If bID_IsNumbers = false then
  begin
    showmessage('The ID must only contain numbers');
    bResult := false;
  end;
  result := bResult;

end;

function TfrmRegisterProperty.CheckLength(sString: string;
  iLength: integer): Boolean;
begin

  if length(sString) <> iLength then
    result := false
  else
    result := True

end;

procedure TfrmRegisterProperty.FormActivate(Sender: TObject);
begin
  cmbTown.ItemIndex := 0;
  cmbPropertyType.ItemIndex := 0;
  cmbStatus.ItemIndex := 0;
  btnEdit.Hide;
  btnRegisterChanges.Hide;
end;

function TfrmRegisterProperty.IsEmpty(sString: string): Boolean;
begin
  if (length(sString) > 0) then
    result := false
  else
    result := True;
end;

function TfrmRegisterProperty.IsNumber(sString: string): Boolean;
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
      bIsNumber := false;
      break
    end;

  end;

  result := bIsNumber;
end;

procedure TfrmRegisterProperty.lblAlreadyRegisteredClick(Sender: TObject);
var
  sID: string;
  sStatus: string;
begin
  sID := Inputbox('Buyer already registered?', 'Please enter buyer ID', '');
  with dmPAT_DB do
  begin
    if (tblCitizens.Locate('Citizen_ID', sID, [])) = false then
    begin

      showmessage('Buyer not registered in the database');

    end
    else // Populate the fields with the owner's registered personal details
    begin

      edtID.Text := tblCitizens['Citizen_ID'];
      if tblCitizens['Gender'] = 'Male' then
        radgrpGender.ItemIndex := 0
      else
        radgrpGender.ItemIndex := 1;

      sStatus := tblCitizens['Marital_Status'];
      if sStatus = 'Single' then
        cmbStatus.ItemIndex := 0
      else
      begin
        if sStatus = 'Married' then
          cmbStatus.ItemIndex := 1
        else
        begin
          if sStatus = 'Divorced' then
            cmbStatus.ItemIndex := 2
          else
          begin
            if sStatus = 'Widowed' then
              cmbStatus.ItemIndex := 3
          end;
        end;
      end;
      edtName.Text := tblCitizens['First_Name'];
      edtSurname.Text := tblCitizens['Last_Name'];
      edtCellNumber.Text := tblCitizens['Cell_Phone_Number'];
      edtID.Text := tblCitizens['Citizen_ID'];
      edtEmail.Text:=tblCitizens['Email'];

      // Disable components so that the user must click the edit button if they wish to change the owner's personal details
      edtID.Enabled := false;
      edtEmail.Enabled := false;
      edtCellNumber.Enabled := false;
      edtName.Enabled := false;
      edtSurname.Enabled := false;
      cmbStatus.Enabled := false;
      radgrpGender.Enabled := false;

      // Shows the edit button so that the user can choose to edit the owner's details
      btnEdit.Show;

    end;

  end;
end;

end.
