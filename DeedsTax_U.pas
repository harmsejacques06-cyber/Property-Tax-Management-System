unit DeedsTax_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Buttons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Imaging.jpeg, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.WinXPickers;

type
  TfrmDeeds = class(TForm)
    lblDateStart: TLabel;
    lblExceedValue: TLabel;
    lblDeedsFee: TLabel;
    edtExceedingValue: TEdit;
    edtDeedsTax: TEdit;
    grpDeedsOffice: TGroupBox;
    btnRegister: TButton;
    spdbtnReturn: TSpeedButton;
    imgBackground: TImage;
    pnlDeedsTax: TPanel;
    dbgDeedsTax: TDBGrid;
    dpStart: TDatePicker;
    memInfo: TMemo;
    procedure btnRegisterClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure spdbtnReturnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDeeds: TfrmDeeds;

implementation

{$R *.dfm}

uses dmPAT_DB_U, AdminMenu_U;

procedure TfrmDeeds.btnRegisterClick(Sender: TObject);
var

  dPickStart: TDate;
  cTax: currency;
  cPurchasePrice: currency;
  sSQL: string;
begin
  // Marshal the data for inserting a new tax law in the tables
  if (edtExceedingValue.Text = '') OR (edtDeedsTax.Text = '') then
    showmessage('Please enter a number in the appropriate fields')
  else
  begin
    dPickStart := dpStart.Date;
    cTax := strtocurr(edtDeedsTax.Text);
    cPurchasePrice := strtocurr(edtExceedingValue.Text);

    // Cannot enter a date later then today, that could lead to some legal issues if you can change the tax laws from the past today
    if dPickStart >= Now then
    begin
      if (cTax = 0) then
        showmessage('You need a deeds tax that is greater than 0')
      else
      begin
        with dmPAT_DB do
        begin
          IF tblDeedsDates.Locate('Start_Date', Datetostr(dPickStart), []) = False
          then
          begin

            tblDeedsDates.Insert;
            tblDeedsDates['Start_Date'] := dPickStart;
            tblDeedsDates.Post;
            tblDeedsOfficeTax.Insert;
            tblDeedsOfficeTax['Deeds_Fee'] := cTax;
            tblDeedsOfficeTax['Purchase_Price'] := cPurchasePrice;
            tblDeedsOfficeTax['Tax_Law_Set'] := tblDeedsDates['ID'];
            tblDeedsOfficeTax.Post;
            showmessage('Tax law successfully added');
          end
          else
          begin
            tblDeedsOfficeTax.Insert;
            tblDeedsOfficeTax['Deeds_Fee'] := cTax;
            tblDeedsOfficeTax['Purchase_Price'] := cPurchasePrice;
            tblDeedsOfficeTax['Tax_Law_Set'] := tblDeedsDates['ID'];
            tblDeedsOfficeTax.Post;
            showmessage('Tax law successfully added');
          end;
        end;

        sSQL := 'SELECT tblDeedsDates.Start_Date,tblDeedsOfficeTax.Tax_Law_Set,tblDeedsOfficeTax.TaxID,tblDeedsOfficeTax.Purchase_Price,tblDeedsOfficeTax.Deeds_Fee FROM tblDeedsDates,tblDeedsOfficeTax WHERE tblDeedsOfficeTax.Tax_Law_Set=tblDeedsDates.ID ORDER BY tblDeedsDates.Start_Date DESC';
        dmPAT_DB.runSQL(sSQL);

      end;
    end
    else
      showmessage('Please enter a date later later than today');

  end;
end;

procedure TfrmDeeds.FormActivate(Sender: TObject);
var
  sSQL: string;
begin
//Display already inserted tax laws
  dbgDeedsTax.DataSource := dmPAT_DB.dsQryA;
  sSQL := 'SELECT tblDeedsDates.Start_Date,tblDeedsOfficeTax.Tax_Law_Set,tblDeedsOfficeTax.TaxID,tblDeedsOfficeTax.Purchase_Price,tblDeedsOfficeTax.Deeds_Fee FROM tblDeedsDates,tblDeedsOfficeTax WHERE tblDeedsOfficeTax.Tax_Law_Set=tblDeedsDates.ID ORDER BY tblDeedsDates.Start_Date DESC';
  dmPAT_DB.runSQL(sSQL);

end;

procedure TfrmDeeds.spdbtnReturnClick(Sender: TObject);
begin
  frmDeeds.Hide;
  frmAdminMenu.Show;
end;

end.
