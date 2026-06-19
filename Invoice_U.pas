unit Invoice_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Imaging.pngimage, Vcl.ComCtrls, Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TfrmInvoice = class(TForm)
    imgLogo: TImage;
    Img1: TImage;
    Img2: TImage;
    Img3: TImage;
    lblCellNum: TLabel;
    GroupBox1: TGroupBox;
    LblDate: TLabel;
    lblProperty: TLabel;
    lblEmail: TLabel;
    lblAddress: TLabel;
    redInvoice: TRichEdit;
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInvoice: TfrmInvoice;

implementation

{$R *.dfm}

uses dmPAT_DB_U, FilterProperties_U, BuyerInfo_U, UserMenu_U;

procedure TfrmInvoice.FormActivate(Sender: TObject);
const
  Postages_Telephone_Emails_Miscellaneous = 1000;
var
  sLine: String;
  sSQL: string;
  iID: integer;
  cPurchasePrice: Currency;
  cMiscellaneous: Currency;
  cTransferDuty: Currency;
  bFound: boolean;
  cDeedsTax: Currency;
begin
  // Set paragraph tab stops
  redInvoice.Paragraph.TabCount := 2;
  redInvoice.Paragraph.Tab[1] := 15;
  redInvoice.Paragraph.Tab[2] := 50;

  LblDate.caption := datetostr(Now());
  lblProperty.caption := dmPAT_DB.tblPropertyTransfer['Property_Transfer_ID'];

  cPurchasePrice := frmFIlterProperties.iPurchasePrice;
  // Create Introduction Statement
  redInvoice.Paragraph.Alignment := TAlignment.taCenter;
  sLine := 'FINAL STATEMENT OF RECONCILIATION' + slinebreak + 'TRANSFER: ' +
    frmFIlterProperties.sLastName + ' TO ' + frmBuyerInfo.sBuyerName +
    slinebreak + frmFIlterProperties.sAddress + ',' +
    frmFIlterProperties.sPropertyTown + slinebreak +
    format('%m', [cPurchasePrice]) + slinebreak + slinebreak;

  redInvoice.Lines.Add(sLine);

  cMiscellaneous := (Postages_Telephone_Emails_Miscellaneous);

  // Create a list of costs
  redInvoice.Paragraph.Alignment := TAlignment.taLeftJustify;
  sLine := format('To%sPurchase Price: %s%m', [#09, #09, cPurchasePrice]);
  redInvoice.Lines.Add(sLine);
  sLine := format('To%sPostages, telephone, e-mails and miscellaneous: %s%m',
    [#09, #09, cMiscellaneous]);
  redInvoice.Lines.Add(sLine);

  with dmPAT_DB do
  begin

    // Returns ID of the latest
    sSQL := 'SELECT * FROM tblTransferDutyDate WHERE tblTransferDutyDate.ID ORDER BY Start_Date DESC';
    dmPAT_DB.runSQL(sSQL);

    iID := 0;
    if Now >= qryA['Start_Date'] then
    begin

      iID := qryA['ID'];

    end
    else
    begin

      while (iID = 0) AND (qryA.Eof = False) do
      begin
        qryA.Next;
        if Now > qryA['Start_Date'] then
        begin

          iID := qryA['ID'];

        end

      end;
      if iID = 0 then
      begin
        showmessage('Please ask Admin to insert a valid set of tax rules');
        frmInvoice.Hide;
        frmUserMenu.Show;
        exit
      end;

    end;

    sSQL := 'SELECT * FROM tblTransferDutyTax WHERE tblTransferDutyTax.Tax_Law_Set='
      + inttostr(iID) + ' ORDER BY PurchasePrice DESC';
    dmPAT_DB.runSQL(sSQL);
    bFound := False;
    cTransferDuty := 0;
    with dmPAT_DB do
    begin

      qryA.First;
      while NOT(qryA.Eof) AND (bFound = False) do
      begin
        if cPurchasePrice >= qryA['PurchasePrice'] then
        begin

          cTransferDuty := qryA['BaseTransferCost'];
          cTransferDuty := cTransferDuty +
            (cPurchasePrice - qryA['BaseTransferCost']) *
            qryA['PercentOverMax'] / 100;
          bFound := true;
        end;

        qryA.Next;
      end;

    end;

    sLine := format('To%s Transfer Duty: %s%m', [#09, #09, cTransferDuty]);
    redInvoice.Lines.Add(sLine);

    // Returns ID of the latest
    sSQL := 'SELECT * FROM tblTransferDutyDate WHERE tblTransferDutyDate.ID ORDER BY Start_Date DESC';
    dmPAT_DB.runSQL(sSQL);

    iID := 0;
    if Now >= qryA['Start_Date'] then
    begin

      iID := qryA['ID'];

    end
    else
    begin

      while (iID = 0) AND (qryA.Eof = False) do
      begin
        qryA.Next;
        if Now > qryA['Start_Date'] then
        begin

          iID := qryA['ID'];

        end

      end;
      if iID = 0 then
      begin
        showmessage('Please ask Admin to insert a valid set of tax rules');
        frmInvoice.Hide;
        frmUserMenu.Show;
        exit
      end;

    end;

    bFound := False;

    sSQL := 'SELECT * FROM tblDeedsOfficeTax WHERE tblDeedsOfficeTax.Tax_Law_Set='
      + inttostr(iID) + ' ORDER BY Purchase_Price DESC';
    dmPAT_DB.runSQL(sSQL);
    cDeedsTax := 0;
    with dmPAT_DB do
    begin

      qryA.First;
      while NOT(qryA.Eof) AND (bFound = False) do
      begin
        if cPurchasePrice > qryA['Purchase_Price'] then
        begin

          cDeedsTax := qryA['Tax_Law_Set'];
          bFound := true;
        end;

        qryA.Next;
      end;

    end;

    sLine := format('To%s Deeds Tax: %s%m', [#09, #09, cDeedsTax]);
    redInvoice.Lines.Add(sLine);

    sLine := format('Total:%s%s%m',
      [#09, #09, cDeedsTax + cTransferDuty + cPurchasePrice + cMiscellaneous]);
    redInvoice.Lines.Add(sLine);
    redInvoice.Lines.Add('');
    redInvoice.Lines.Add('Thank you for your business');
    redInvoice.Lines.Add
      ('If you have any issues please email us at EstateEstuaries@gmail.com');

  end;

end;

end.
