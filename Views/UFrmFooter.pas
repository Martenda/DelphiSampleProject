unit UFrmFooter;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ComCtrls,
  Vcl.ExtCtrls,
  RzStatus,
  RzPanel;

type
  TFrmFooter = class(TForm)
    stbFooter: TRzStatusBar;
    fldDateTime: TRzClockStatus;
    fldVersion: TRzVersionInfoStatus;
    IcoCS: TImage;
    fldDatabase: TRzFieldStatus;
    fldVersionInfo: TRzFieldStatus;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmFooter: TFrmFooter;

implementation

{$R *.dfm}

uses
  UDMMain;

procedure TFrmFooter.FormCreate(Sender: TObject);
begin
  fldDatabase.Caption := DMMain.MySQL_DBName;
end;

end.
