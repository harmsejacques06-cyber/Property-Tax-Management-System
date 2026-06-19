unit AdminMenu_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.Imaging.jpeg,
  Vcl.Buttons, Vcl.StdCtrls;

type
  TfrmAdminMenu = class(TForm)
    grpAdminMenu: TGroupBox;
    Label1: TLabel;
    btnTransferDutyTax: TButton;
    btnDeedsTax: TButton;
    btnNewUserOrAdmin: TButton;
    BbtnLogout: TBitBtn;
    imgBackground: TImage;
    pnlAdminmenu: TPanel;
    cmbFunction: TComboBox;
    edtFunction: TEdit;
    Button1: TButton;
    procedure btnNewUserOrAdminClick(Sender: TObject);
    procedure btnDeedsTaxClick(Sender: TObject);
    procedure btnTransferDutyTaxClick(Sender: TObject);
    procedure BbtnLogoutClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAdminMenu: TfrmAdminMenu;

implementation

{$R *.dfm}

uses RegisterUser_U, DeedsTax_U, TransferDutyTax_U, Login_U, dmPAT_DB_U;

procedure TfrmAdminMenu.BbtnLogoutClick(Sender: TObject);
begin
frmAdminMenu.Hide;
frmLogin.Show;
end;

procedure TfrmAdminMenu.btnDeedsTaxClick(Sender: TObject);
begin
frmAdminMenu.Hide;
frmDeeds.Show;
end;

procedure TfrmAdminMenu.btnNewUserOrAdminClick(Sender: TObject);
begin
frmAdminMenu.Hide;
frmUserAdminRegistration.Show;
end;

procedure TfrmAdminMenu.btnTransferDutyTaxClick(Sender: TObject);
begin
frmAdminMenu.Hide;
frmTransferDuty.Show;
end;

procedure TfrmAdminMenu.Button1Click(Sender: TObject);
var
  sSQL: String;
begin
 Case cmbFunction.ItemIndex of
 0: sSQL:= 'SELECT MAX(Current_Value) AS Result FROM tblProperties';
 1: sSQL:= 'SELECT MIN(Current_Value) AS Result FROM tblProperties';
 2: sSQL:= 'SELECT ROUND(AVG(Current_Value), 2) AS Result FROM tblProperties';
 End;
 dmPAT_DB.runSQL(sSQL);
 edtFunction.Text:= dmPAT_DB.qryA['Result'];

end;

end.
