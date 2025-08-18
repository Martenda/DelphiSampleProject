unit UFrmMain;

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
  Vcl.ExtCtrls,
  TabForms,
  RzTabs,
  cxGridBandedTableView,
  cxStyles,
  cxGridTableView,
  cxClasses,
  DamUnit;

type
  TFrmMain = class(TForm)
    pnlBackgroundImg: TPanel;
    imgBackgroundImg: TImage;
    tbfTabFormsMain: TTabForms;
    pgcPageControlMain: TRzPageControl;
    Styles: TcxStyleRepository;
    StyleAL_Background: TcxStyle;
    StyleAL_Content: TcxStyle;
    StyleAL_Title: TcxStyle;
    StyleAL_Selection: TcxStyle;
    cxStyle_Blue: TcxStyle;
    cxStyle_Grey: TcxStyle;
    StyleAL_InativeSelection: TcxStyle;
    cxStyle_Bold: TcxStyle;
    StyleAL_Indicator: TcxStyle;
    StyleAL_Odd: TcxStyle;
    cxStyle_Header_Red: TcxStyle;
    cxStyle_Red: TcxStyle;
    cxStyle_Purple: TcxStyle;
    StyleAL_BandTitle: TcxStyle;
    StyleAL: TcxGridTableViewStyleSheet;
    StyleALBand: TcxGridBandedTableViewStyleSheet;
    damCustomizedDialogs: TDam;
    _ConfirmDelete: TDamMsg;
    procedure FormCreate(Sender: TObject);
  private
    procedure LoadBackgroundImg;
  public
    { Public declarations }
  end;

var
  FrmMain: TFrmMain;

implementation

{$R *.dfm}

uses
  UFrmHeader,
  UFrmFooter;

procedure TFrmMain.FormCreate(Sender: TObject);
begin
  FrmHeader.pnlHeader.Parent := Self;
  FrmFooter.stbFooter.Parent := Self;
  LoadBackgroundImg;
end;

procedure TFrmMain.LoadBackgroundImg();
begin
  try
    imgBackgroundImg.Picture.Bitmap.LoadFromFile(ExtractFilePath(Application.ExeName) + '\Views\Imgs\BackgroundBrand.bmp');

  except on ErrorLoadBackground: Exception do
    raise Exception.Create('Erro ao carregar imagem de fundo: ' + ErrorLoadBackground.Message);
  end;
end;

end.
