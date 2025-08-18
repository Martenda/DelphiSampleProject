unit UFrmHeader;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.ImageList,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ExtCtrls,
  Vcl.StdCtrls,
  Vcl.ImgList,
  RzLabel,
  RzPanel,
  RzButton,
  PngImageList,
  Data.DB;

type
  TFrmHeader = class(TForm)
    pnlHeader: TPanel;
    pnlTitle: TRzPanel;
    LbTitulo: TRzLabel;
    lblVersion: TRzLabel;
    ToolBar: TRzToolbar;
    btnProducts: TRzToolButton;
    btnCustomers: TRzToolButton;
    btnExit: TRzToolButton;
    RzSpacer1: TRzSpacer;
    btnOrders: TRzToolButton;
    btnConfig: TRzToolButton;
    RzSpacer4: TRzSpacer;
    btnPortfolio: TRzToolButton;
    IL: TPngImageList;
    procedure btnExitClick(Sender: TObject);
    procedure btnOpenCRUDsClick(Sender: TObject);
    procedure btnConfigClick(Sender: TObject);
    procedure btnPortfolioClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmHeader: TFrmHeader;

implementation

{$R *.dfm}

uses
  StrUtils,
  UFrmListCustomers,
  UFrmListProducts,
  UFrmListOrders,
  UFrmMain,
  UFrmContactAndPortfolio;

procedure TFrmHeader.btnOpenCRUDsClick(Sender: TObject);
begin
  case AnsiIndexStr((Sender as TRzToolButton).Name, ['btnCustomers',
                                                     'btnProducts',
                                                     'btnOrders']) of
    0: FrmMain.tbfTabFormsMain.Exibe(TFrmListCustomers, FrmListCustomers);
    1: FrmMain.tbfTabFormsMain.Exibe(TFrmListProducts,  FrmListProducts);
    2: FrmMain.tbfTabFormsMain.Exibe(TFrmListOrders,     FrmListOrders);
  end;
end;

procedure TFrmHeader.btnConfigClick(Sender: TObject);
begin
  //
end;

procedure TFrmHeader.btnPortfolioClick(Sender: TObject);
var
  FrmContactAndPortfolio: TFrmContactAndPortfolio;
begin
  FrmContactAndPortfolio := TFrmContactAndPortfolio.Create(Self);

  try
    FrmContactAndPortfolio.ShowModal;

  finally
    FrmContactAndPortfolio.Free;
  end;
end;

procedure TFrmHeader.FormCreate(Sender: TObject);
begin
  lblVersion.Caption := 'Version ' + ParamStr(0);
end;

procedure TFrmHeader.FormShow(Sender: TObject);
begin
  lblVersion.Caption := 'Version ' + ParamStr(0);
end;

procedure TFrmHeader.btnExitClick(Sender: TObject);
begin
  Application.Destroy;
end;

end.
