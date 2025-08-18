unit UFrmListProducts;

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
  Vcl.ImgList,
  PngImageList,
  RzPanel,
  RzButton,
  Data.DB,
  cxGraphics,
  cxControls,
  cxLookAndFeels,
  cxLookAndFeelPainters,
  cxStyles,
  cxCustomData,
  cxFilter,
  cxData,
  cxDataStorage,
  cxEdit,
  cxNavigator,
  cxDBData,
  cxLabel,
  cxGridLevel,
  cxGridCustomTableView,
  cxGridTableView,
  cxGridDBTableView,
  cxClasses,
  cxGridCustomView,
  cxGrid,
  cxCurrencyEdit,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Stan.Async,
  FireDAC.DApt,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TFrmListProducts = class(TForm)
    ToolBar: TRzToolbar;
    btnNewProduct: TRzToolButton;
    btnDeleteProduct: TRzToolButton;
    btnEditProduct: TRzToolButton;
    IL: TPngImageList;
    grdListProductsDBTableView: TcxGridDBTableView;
    grdListProductsLevel: TcxGridLevel;
    grdListProducts: TcxGrid;
    colID: TcxGridDBColumn;
    colCode: TcxGridDBColumn;
    colName: TcxGridDBColumn;
    colPrice: TcxGridDBColumn;
    colStockQuantity: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCreateOrEditProductClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnDeleteProductClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmListProducts: TFrmListProducts;

implementation

{$R *.dfm}

uses
  UFrmMain,
  UDMProductDAO,
  UFrmCreateOrEditProduct;

procedure TFrmListProducts.btnCreateOrEditProductClick(Sender: TObject);
var
  Frm: TFrmCreateOrEditProduct;
begin
  Frm := nil;

  FrmMain.tbfTabFormsMain.Exibe(TFrmCreateOrEditProduct, Frm);

  if (Sender as TRzToolButton) = btnEditProduct then
    Frm.EditProduct(TDMProductDAO.GetInstance.GetByID(TDMProductDAO.GetInstance.qryProductGetAll.FieldByName('id').AsInteger));
end;

procedure TFrmListProducts.btnDeleteProductClick(Sender: TObject);
begin
  if MessageDlg('Are you sure you want to delete this Product?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    TDMProductDAO.GetInstance.Delete(TDMProductDAO.GetInstance.qryProductGetAll.FieldByName('id').AsInteger);

  TDMProductDAO.GetInstance.qryProductGetAll.Refresh;
end;

procedure TFrmListProducts.FormCreate(Sender: TObject);
begin
  FrmListProducts := Self;
end;

procedure TFrmListProducts.FormDestroy(Sender: TObject);
begin
  FrmListProducts := nil;
end;

procedure TFrmListProducts.FormShow(Sender: TObject);
begin
  TDMProductDAO.GetInstance.GetAll(False);

  grdListProductsDBTableView.DataController.DataSource := TDMProductDAO.GetInstance.dsProducts;
end;

end.
