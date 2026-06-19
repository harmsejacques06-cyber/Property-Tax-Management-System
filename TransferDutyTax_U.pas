unit TransferDutyTax_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Samples.Spin, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.jpeg,
  Vcl.ExtCtrls, Vcl.WinXPickers;

type
  TfrmTransferDuty = class(TForm)
    pnlTransferDutyTax: TPanel;
    imgBackground: TImage;
    dbgTransferDutyTax: TDBGrid;
    grpTransferDuty: TGroupBox;
    lblDateStart: TLabel;
    lblBaseFee: TLabel;
    lblPurchasePrice: TLabel;
    spdbtnReturn: TSpeedButton;
    edtBaseFee: TEdit;
    edtPurchasePrice: TEdit;
    btnRegister: TButton;
    lblRatePercent: TLabel;
    sedRatePercent: TSpinEdit;
    dpStartDate: TDatePicker;
    memInfo: TMemo;
    procedure FormActivate(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    procedure spdbtnReturnClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTransferDuty: TfrmTransferDuty;

implementation

{$R *.dfm}

uses dmPAT_DB_U, AdminMenu_U;

procedure TfrmTransferDuty.btnRegisterClick(Sender: TObject);
var
  dPickStartDate: Tdate;
  cPurchasePrice: Currency;
  cBaseTax: Currency;
  iPercent: integer;
  sSQL: string;
begin

  if (edtBaseFee.Text = '') OR (edtPurchasePrice.Text = '') then
    showmessage('Please do not leave any fields blank before registering')
  else
  begin

    dPickStartDate := dpStartDate.Date;
    cPurchasePrice := strtocurr(edtPurchasePrice.Text);
    cBaseTax := strtocurr(edtBaseFee.Text);
    iPercent := sedRatePercent.Value;

    if dPickStartDate >= Now then
    begin
      with dmPAT_DB do
      begin
      //Check if that date belongs to a specific tax law set before registering(1 tax law set applies on the same date)
        if tblTransferDutyDate.Locate('Start_Date', DateToStr(dPickStartDate),
          []) = False then
        begin
        //If no tax law set exists, create a new set that starts on a specific date
          tblTransferDutyDate.Insert;
          tblTransferDutyDate['Start_Date'] := dPickStartDate;
          tblTransferDutyDate.Post;

          tblTransferDutyTax.Insert;
          tblTransferDutyTax['PercentOverMax'] := iPercent;
          tblTransferDutyTax['BaseTransferCost'] := cBaseTax;
          tblTransferDutyTax['PurchasePrice'] := cPurchasePrice;
          tblTransferDutyTax['Tax_Law_Set'] := tblTransferDutyDate['ID'];
          tblTransferDutyTax.Post;
          showmessage('Tax law successfully added');
        end
        else
        begin

          tblTransferDutyTax.Insert;
          tblTransferDutyTax['PercentOverMax'] := iPercent;
          tblTransferDutyTax['BaseTransferCost'] := cBaseTax;
          tblTransferDutyTax['PurchasePrice'] := cPurchasePrice;
          tblTransferDutyTax['Tax_Law_Set'] := tblTransferDutyDate['ID'];
          tblTransferDutyTax.Post;
          showmessage('Tax law successfully added');
        end;
      end;

      sSQL := ' SELECT tblTransferDutyDate.Start_Date,tblTransferDutyTax.Tax_Law_Set,tblTransferDutyTax.ID,tblTransferDutyTax.PurchasePrice,tblTransferDutyTax.BaseTransferCost,tblTransferDutyTax.PercentOverMax '
        + ' FROM tblTransferDutyTax,tblTransferDutyDate' +
        ' WHERE tblTransferDutyDate.ID=tblTransferDutyTax.Tax_Law_Set' +
        ' ORDER BY tblTransferDutyDate.Start_Date';
      dmPAT_DB.runSQL(sSQL);
    end
    else
      showmessage('Please enter a date later than today');
  end;
end;

procedure TfrmTransferDuty.FormActivate(Sender: TObject);
var
  sSQL: string;
begin
//Display already inserted tax laws
  dbgTransferDutyTax.DataSource := dmPAT_DB.dsQryA;

  sSQL := ' SELECT tblTransferDutyDate.Start_Date,tblTransferDutyTax.Tax_Law_Set,tblTransferDutyTax.ID,tblTransferDutyTax.PurchasePrice,tblTransferDutyTax.BaseTransferCost,tblTransferDutyTax.PercentOverMax  '
    + ' FROM tblTransferDutyTax,tblTransferDutyDate' +
    ' WHERE tblTransferDutyDate.ID=tblTransferDutyTax.Tax_Law_Set' +
    ' ORDER BY tblTransferDutyDate.Start_Date';
  dmPAT_DB.runSQL(sSQL);
end;

procedure TfrmTransferDuty.spdbtnReturnClick(Sender: TObject);
begin
frmTransferDuty.Hide;
frmAdminMenu.Show;
end;

end.
