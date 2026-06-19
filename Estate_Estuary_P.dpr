program Estate_Estuary_P;

uses
  Vcl.Forms,
  Login_U in 'Login_U.pas' {frmLogin},
  UserMenu_U in 'UserMenu_U.pas' {frmUserMenu},
  RegisterProperty_U in 'RegisterProperty_U.pas' {frmRegisterProperty},
  FilterProperties_U in 'FilterProperties_U.pas' {frmFIlterProperties},
  Invoice_U in 'Invoice_U.pas' {frmInvoice},
  DeedsTax_U in 'DeedsTax_U.pas' {frmDeeds},
  BuyerInfo_U in 'BuyerInfo_U.pas' {frmBuyerInfo},
  TransferProperty_U in 'TransferProperty_U.pas' {frmTransfer},
  AdminMenu_U in 'AdminMenu_U.pas' {frmAdminMenu},
  TransferDutyTax_U in 'TransferDutyTax_U.pas' {frmTransferDuty},
  RegisterUser_U in 'RegisterUser_U.pas' {frmUserAdminRegistration},
  dmPAT_DB_U in 'dmPAT_DB_U.pas' {dmPAT_DB: TDataModule},
  UsersObject_u in 'UsersObject_u.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(TfrmUserMenu, frmUserMenu);
  Application.CreateForm(TfrmRegisterProperty, frmRegisterProperty);
  Application.CreateForm(TfrmFIlterProperties, frmFIlterProperties);
  Application.CreateForm(TfrmInvoice, frmInvoice);
  Application.CreateForm(TfrmDeeds, frmDeeds);
  Application.CreateForm(TfrmBuyerInfo, frmBuyerInfo);
  Application.CreateForm(TfrmTransfer, frmTransfer);
  Application.CreateForm(TfrmAdminMenu, frmAdminMenu);
  Application.CreateForm(TfrmTransferDuty, frmTransferDuty);
  Application.CreateForm(TfrmUserAdminRegistration, frmUserAdminRegistration);
  Application.CreateForm(TdmPAT_DB, dmPAT_DB);
  Application.Run;
end.
