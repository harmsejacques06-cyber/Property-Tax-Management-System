unit TransferProperty_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg,
  Vcl.StdCtrls, Vcl.Samples.Spin, Vcl.Buttons, Vcl.Mask;

type
  TfrmTransfer = class(TForm)
    imgBackground: TImage;
    pnlTransferProperty: TPanel;
    grpTransfer: TGroupBox;
    lblTransferCost: TLabel;
    lblTransDutyFree: TLabel;
    cmbDutyFree: TComboBox;
    btnGetInvoice: TButton;
    BbtnReturn: TBitBtn;
    lblTransferCostConfirmed: TLabel;
    edtTransferCost: TEdit;
    edtTransferCostConfirmed: TEdit;
    procedure btnGetInvoiceClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    function IsNumber(sCost: string): Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTransfer: TfrmTransfer;

implementation

{$R *.dfm}

uses dmPAT_DB_U, FilterProperties_U, BuyerInfo_U, Invoice_U;

procedure TfrmTransfer.btnGetInvoiceClick(Sender: TObject);
var
  // Marshal the data
  cTransfercost: Currency;
  cTransferCostConfirm: Currency;
  sCost: String;
  sTransferDutyFree: String;
begin
  // Validate the data
  if (IsNumber(edtTransferCost.Text) = False) OR
    (IsNumber(edtTransferCostConfirmed.Text) = False) then
  begin
    showmessage
      ('Please make sure you enter a number into the transfer cost fields');
  end
  else
  begin
    if (VarIsEmpty(edtTransferCost.Text) = True) OR
      (VarIsEmpty(edtTransferCost.Text) = True) then
      showmessage('Please do not leave a field open')
    else
    begin
      cTransfercost := strtocurr(edtTransferCost.Text);
      cTransferCostConfirm := strtocurr(edtTransferCostConfirmed.Text);
      sTransferDutyFree := cmbDutyFree.Items[cmbDutyFree.ItemIndex];
      if cTransfercost = cTransferCostConfirm then
      begin
        with dmPAT_DB do
        begin
          // Insert the tranfer property data
          tblPropertyTransfer.Insert;

          tblPropertyTransfer['Buyer_ID'] := frmBuyerInfo.sBuyerId;
          tblPropertyTransfer['Seller_ID'] := frmFIlterProperties.sOwnerId;
          tblPropertyTransfer['Property_ID'] := frmFIlterProperties.sAddress;
          tblPropertyTransfer['Transfer_Duty_Free'] := sTransferDutyFree;

          tblPropertyTransfer.Post;

        end;

        frmTransfer.Hide;
        frmInvoice.Show;

      end
      else
        showmessage
          ('The transfer cost is not the same as the confirmed amount');
    end;
  end;

end;

procedure TfrmTransfer.FormActivate(Sender: TObject);
begin
  cmbDutyFree.ItemIndex := 0;

end;

function TfrmTransfer.IsNumber(sCost: string): Boolean;
var
  bNumber: Boolean;
  I: Integer;
begin
  // Check if the string comtains a number
  sCost := edtTransferCost.Text;
  bNumber := True;
  for I := 1 to length(sCost) do
  begin
    if NOT(CharInSet(sCost[I], ['0' .. '9', ' '])) then
    begin
      bNumber := False;
      break;
    end;
  end;
  Result := bNumber;
end;

end.
