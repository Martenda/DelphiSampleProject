unit UFrmContactAndPortfolio;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  Winapi.ShellAPI,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Imaging.pngimage;

type
  TFrmContactAndPortfolio = class(TForm)
    lblTitle: TLabel;
    lblLinkEmail: TLabel;
    imgLinkedIn: TImage;
    imgGitHub: TImage;
    lblLinkLinkedIn: TLabel;
    lblLinkGitHub: TLabel;
    imgEmail: TImage;
    lblEmail: TLabel;
    lblLinkedIn: TLabel;
    lblGitHub: TLabel;
    procedure lblLinkEmailClick(Sender: TObject);
    procedure lblLinkLinkedInClick(Sender: TObject);
    procedure lblLinkGitHubClick(Sender: TObject);
  private
    procedure OpenURL(const URL: string);
  public
  end;

var
  FrmContactAndPortfolio: TFrmContactAndPortfolio;

implementation

{$R *.dfm}

procedure TFrmContactAndPortfolio.OpenURL(const URL: string);
begin
  ShellExecute(0, 'open', PChar(URL), nil, nil, SW_SHOWNORMAL);
end;

procedure TFrmContactAndPortfolio.lblLinkEmailClick(Sender: TObject);
begin
  OpenURL('mailto:lucasmartendal777@gmail.com');
end;

procedure TFrmContactAndPortfolio.lblLinkLinkedInClick(Sender: TObject);
begin
  OpenURL('https://linkedin.com/in/lucas-martendal/');
end;

procedure TFrmContactAndPortfolio.lblLinkGitHubClick(Sender: TObject);
begin
  OpenURL('https://github.com/Martenda');
end;

end.

