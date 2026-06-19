unit UserMenu_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.jpeg, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.Imaging.pngimage;

type
  TfrmUserMenu = class(TForm)
    imgBackground: TImage;
    grpUserMenu: TGroupBox;
    btnRegisterProperty: TButton;
    pnlUserMenu: TPanel;
    imgAddProperty: TImage;
    imgFIlterProperties: TImage;
    btnFilterProperties: TButton;
    imgStats: TImage;
    btnStats: TButton;
    BbtnLogout: TBitBtn;
    procedure btnRegisterPropertyClick(Sender: TObject);
    procedure btnFilterPropertiesClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmUserMenu: TfrmUserMenu;

implementation

{$R *.dfm}

uses RegisterProperty_U, FilterProperties_U;

procedure TfrmUserMenu.btnFilterPropertiesClick(Sender: TObject);
begin
frmUserMenu.Hide;
frmFIlterProperties.Show;
end;

procedure TfrmUserMenu.btnRegisterPropertyClick(Sender: TObject);
begin
frmUserMenu.Hide;
frmRegisterProperty.Show;

end;

end.
