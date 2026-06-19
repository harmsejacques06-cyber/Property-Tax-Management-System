unit Login_U;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Imaging.jpeg, Vcl.ExtCtrls,
  Vcl.StdCtrls, Vcl.MPlayer, Vcl.Imaging.pngimage;

type
  TfrmLogin = class(TForm)
    imgBackground: TImage;
    grpLogin: TGroupBox;
    lblUsername: TLabel;
    edtUsername: TEdit;
    lblPassword: TLabel;
    edtPassword: TEdit;
    pnlLogin: TPanel;
    Label1: TLabel;
    btnLogin: TButton;
    Button1: TButton;
    MediaPlayer: TMediaPlayer;
    Timer: TTimer;
    btnCredits: TButton;
    imgLogo: TImage;
    procedure btnLoginClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure btnCreditsClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;

implementation

{$R *.dfm}

uses UserMenu_U, AdminMenu_U;

procedure TfrmLogin.btnCreditsClick(Sender: TObject);

begin

Showmessage('Documentary by MaxKoMusic | https://maxkomusic.com/'   +
'Music promoted by https://www.chosic.com/free-music/all/ '    +
'Creative Commons CC BY-SA 3.0 '                            +
'https://creativecommons.org/licenses/by-sa/3.0/')


end;

procedure TfrmLogin.btnLoginClick(Sender: TObject);
begin
frmLogin.Hide;
frmUserMenu.Show;

end;

procedure TfrmLogin.Button1Click(Sender: TObject);
begin
frmLogin.Hide;
frmAdminMenu.Show;
end;

procedure TfrmLogin.FormActivate(Sender: TObject);
begin



//MediaPlayer.Open;
//MediaPlayer.Play;



end;

procedure TfrmLogin.TimerTimer(Sender: TObject);

begin



//Reset Timer

Timer.Enabled:=false;
Timer.Enabled:=True;

////Restart Song
///
//  MediaPlayer.Close;
//  MediaPlayer.Open;
//  MediaPlayer.Play;



end;

end.
