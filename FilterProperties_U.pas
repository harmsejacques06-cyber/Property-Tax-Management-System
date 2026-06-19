unit FilterProperties_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg, Data.DB,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.Samples.Spin, Vcl.Buttons,
  Vcl.Imaging.pngimage;

type
  TfrmFIlterProperties = class(TForm)
    imgBackground: TImage;
    pnlLogin: TPanel;
    grpProperty: TGroupBox;
    lblNumBedrooms: TLabel;
    lblNumBathrooms: TLabel;
    lblNumGarageParkings: TLabel;
    lblPropertyArea: TLabel;
    lblBuildingArea: TLabel;
    lblTownLocated: TLabel;
    lblPrice: TLabel;
    lblPropertyType: TLabel;
    lblProperty: TLabel;
    edtPropertyArea: TEdit;
    edtFloorArea: TEdit;
    sedNumBedrooms: TSpinEdit;
    sedNumBathrooms: TSpinEdit;
    sedNumGarages: TSpinEdit;
    cmbTown: TComboBox;
    sedValue: TSpinEdit;
    cmbPropertyType: TComboBox;
    btnFilter: TButton;
    btnBuy: TButton;
    BbtnReturn: TBitBtn;
    grpFiltered: TGroupBox;
    lblFilBedrooms: TLabel;
    imgBedroom: TImage;
    lblFilGarages: TLabel;
    imgGarages: TImage;
    lblFilBathrooms: TLabel;
    imgBathroom: TImage;
    lblLblFilPropArea: TLabel;
    lblFilPropArea: TLabel;
    lblLblPropType: TLabel;
    lblFilType: TLabel;
    lblFilTown: TLabel;
    lblLblTown: TLabel;
    lblFilAddress: TLabel;
    lblLblAddress: TLabel;
    lblFilBuildingArea: TLabel;
    lblLblFilFloorArea: TLabel;
    lblFilPrice: TLabel;
    lblLblPrice: TLabel;
    lblLocate: TLabel;
    pnlBuy: TPanel;
    ChkSeaView: TCheckBox;
    BbtnFirst: TBitBtn;
    BbtnPrior: TBitBtn;
    BbtnNext: TBitBtn;
    BbtnLast: TBitBtn;
    lblFiltPropRecords: TLabel;
    imgSeaView: TImage;
    imgTick: TImage;
    procedure FormActivate(Sender: TObject);
    procedure btnFilterClick(Sender: TObject);
    procedure BbtnLastClick(Sender: TObject);
    procedure BbtnFirstClick(Sender: TObject);
    procedure BbtnPriorClick(Sender: TObject);
    procedure BbtnNextClick(Sender: TObject);
    procedure lblLocateClick(Sender: TObject);
    procedure btnBuyClick(Sender: TObject);
    procedure BbtnReturnClick(Sender: TObject);
  private
    { Private declarations }

    function IsNumber(sLine: string): Boolean;
    procedure UpdateQuery;


  public
  var
  sOwnerID:string;
  sAddress:string;
  sPropertyTown:string;
  sLastName:string;
  iPurchasePrice:integer;
    { Public declarations }
  end;

var
  frmFIlterProperties: TfrmFIlterProperties;

implementation

{$R *.dfm}

uses dmPAT_DB_U, BuyerInfo_U, UserMenu_U;

procedure TfrmFIlterProperties.BbtnFirstClick(Sender: TObject);
begin
  dmPAT_DB.qryA.First;
    UpdateQuery;
end;

procedure TfrmFIlterProperties.BbtnPriorClick(Sender: TObject);
begin
  dmPAT_DB.qryA.Prior;
  UpdateQuery;
end;

procedure TfrmFIlterProperties.BbtnReturnClick(Sender: TObject);
begin
frmFIlterProperties.Hide;
frmUserMenu.Show;
end;

procedure TfrmFIlterProperties.BbtnNextClick(Sender: TObject);
begin
  dmPAT_DB.qryA.Next;
  UpdateQuery;
end;

procedure TfrmFIlterProperties.BbtnLastClick(Sender: TObject);
begin
  dmPAT_DB.qryA.Last;
  UpdateQuery;
end;

procedure TfrmFIlterProperties.btnBuyClick(Sender: TObject);

begin
//Populate Variables which i will use in later forms
sOwnerID:=dmPAT_DB.qryA['Owner_ID'];
sAddress:=dmPAT_DB.qryA['Address'];
sPropertyTown:=dmPAT_DB.qryA['Town'];
iPurchasePrice:=dmPAT_DB.qryA['Current_Value'];
dmPAT_DB.tblProperties.Edit;
dmPAT_DB.tblProperties['For_Sale']:=False;
dmPAT_DB.tblProperties.Post;
with dmPAT_DB do
begin


     tblCitizens.First;
      //Find the information of the owner(seller) of that property
     while NOT tblCitizens.Eof do
     begin
       if tblCitizens['Citizen_ID']=sOwnerID then
       sLastName:=tblCitizens['Last_Name'];

       tblCitizens.Next;
     end;
end;

frmFIlterProperties.Hide;
frmBuyerInfo.Show;

end;

procedure TfrmFIlterProperties.btnFilterClick(Sender: TObject);
var
  iBedrooms: integer;
  iBathrooms: integer;
  iGarages: integer;
  sPropertyArea: string;
  sFloorArea: string;
  sTown: string;
  sPropertyType: string;
  iEstimatedValue: integer;
  sSQL: string;
  sCondition: String;
begin
{Builds a Filtered query through the use of an SQL query
 Based on the information typed/selected in the field,
  that information will be used in the WHERE part in the query}
 //If the details fail the validation method, it will not be used
 //to filter properties in the database(via a query)
  sCondition := ' For_Sale=True ';
  iBedrooms := sedNumBedrooms.Value;
  if iBedrooms > -1 then
    sCondition := sCondition + 'AND Num_Bedrooms>=' + inttostr(iBedrooms);

  iBathrooms := sedNumBathrooms.Value;
  if iBathrooms > -1 then
    sCondition := sCondition + ' AND ' + 'Num_Bathrooms>=' +
      inttostr(iBathrooms);

  iGarages := sedNumGarages.Value;
  if iGarages > -1 then
    sCondition := sCondition + ' AND ' + 'Num_Garages>=' + inttostr(iGarages);

  sPropertyArea := edtPropertyArea.Text;
  if NOT(sPropertyArea = '') then
  begin
    if IsNumber(sPropertyArea) = False then
    begin
      showmessage
        ('Please make sure the Property Area field only consists of a whole number(no spaces), the Property Area will not be added to the filter');

    end
    else
      sCondition := sCondition + ' AND ' + 'Property_Area>=' + sPropertyArea;

  end;

  sFloorArea := edtFloorArea.Text;
  if NOT(sFloorArea = '') then
  begin
    if IsNumber(sFloorArea) = False then
    begin
      showmessage
        ('Please make sure the Floor Area field only consists of a whole number(no spaces), the Floor Area will not be added to the filter');

    end
    else
      sCondition := sCondition + ' AND ' + 'Building_Floor_Area>=' + sFloorArea;

  end;

  sTown := cmbTown.Items[cmbTown.ItemIndex];
  if sTown = 'None' then
  else
  begin
    sCondition := sCondition + ' AND ' + 'Town="' + sTown + '"';
  end;

  sPropertyType := cmbPropertyType.Items[cmbPropertyType.ItemIndex];
  if sPropertyType = 'None' then
  else
  begin
    sCondition := sCondition + ' AND ' + 'Property_Type= "' +
      sPropertyType + '" ';
  end;

  If ChkSeaView.Checked = True then
  begin
    sCondition := sCondition + ' AND ' + 'Sea_View=True';
  end;
  iEstimatedValue := sedValue.Value;
  if iEstimatedValue > 0 then
  begin
    sCondition := sCondition + ' AND ' + 'Current_Value>=' +
      inttostr(iEstimatedValue);
  end;

  sSQL := ' SELECT *' + ' FROM tblProperties' + ' WHERE ' + sCondition +
    ' ORDER BY Current_Value';

  dmPAT_DB.runSQL(sSQL);

  if dmPAT_DB.qryA.RecordCount = 0 then
    showmessage
      ('Currently there are no properties available that fit your criteria')
  else
  begin
    dmPAT_DB.qryA.First;
    UpdateQuery;
  end;

end;

procedure TfrmFIlterProperties.FormActivate(Sender: TObject);
var
  sSQL: string;
begin
//Set default values of comboboxes and necessary editboxes
  cmbTown.ItemIndex := 0;
  cmbPropertyType.ItemIndex := 0;
  edtPropertyArea.Text := '0';
  edtFloorArea.Text := '0';

  //Shows all available properties that can be bought
    sSQL := ' SELECT *' + ' FROM tblProperties' + ' WHERE For_Sale=True '+
    ' ORDER BY Current_Value';

  dmPAT_DB.runSQL(sSQL);
        UpdateQuery;
end;

function TfrmFIlterProperties.IsNumber(sLine: string): Boolean;
var
  I: integer;
  bIsNumber: Boolean;
begin

  bIsNumber := True;

  for I := 1 to length(sLine) do
  begin

    // Check if character in string is numerical character
    if NOT (CharInSet(sLine[i],['0'..'9',' '])=True) then
    begin
      bIsNumber := False;
      break
    end;

  end;

  result := bIsNumber;
end;

procedure TfrmFIlterProperties.lblLocateClick(Sender: TObject);
var
  sTown: string;
  sAddress: String;
  sSQL: string;
  sTownNew: String;
begin

    sTown:=InputBox('Locate House','Please enter property Town','');
    sTownNew:=Uppercase(copy(sTown,1,1))+Lowercase(copy(sTown,2,length(sTown)));
    sAddress:= UpperCase(Inputbox('Locate House','Please enter property Address','e.g. 77 Smith Street'));

    //Locates a specific property based on it's town and address
     sSQL := ' SELECT *' + ' FROM tblProperties' + ' WHERE ' + 'Address="'+sAddress+'" AND Town="'+sTownNew+'"' ;
     dmPAT_DB.runSQL(sSQL);
     if dmPAT_DB.qryA.RecordCount>0 then
     UpdateQuery
     else
     showmessage('No properties match your search');

end;

procedure TfrmFIlterProperties.UpdateQuery;
begin
  //Polpulate the labels and images with the correct information that correlates with the new filter(new query)
  lblFiltPropRecords.Caption :=
    format('%d/%d ', [dmPAT_DB.qryA.RecNo, dmPAT_DB.qryA.RecordCount]);
  lblFilBedrooms.Caption := dmPAT_DB.qryA['Num_Bedrooms'];
  lblFilBathrooms.Caption := dmPAT_DB.qryA['Num_Bathrooms'];
  lblFilGarages.Caption := dmPAT_DB.qryA['Num_Garages'];
  lblFilBuildingArea.Caption := dmPAT_DB.qryA['Building_Floor_Area'];
  lblFilPropArea.Caption := dmPAT_DB.qryA['Property_Area'];
  lblFilTown.Caption := dmPAT_DB.qryA['Town'];
  lblFilType.Caption := dmPAT_DB.qryA['Property_Type'];
  lblFilAddress.Caption := dmPAT_DB.qryA['Address'];
  lblFilPrice.Caption := dmPAT_DB.qryA['Current_Value'];
 if  dmPAT_DB.qryA['Sea_View']=true then
 imgTick.Picture.LoadFromFile('Pictures\images\tick.png')
 else
 imgTick.Picture.LoadFromFile('Pictures\images\cross.png')


end;

end.
