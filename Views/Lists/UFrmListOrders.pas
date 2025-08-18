unit UFrmListOrders;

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
  Data.DB,
  RzPanel,
  RzButton,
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
  cxCalendar,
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
  TFrmListOrders = class(TForm)
    ToolBar: TRzToolbar;
    btnNewOrder: TRzToolButton;
    btnDeleteOrder: TRzToolButton;
    btnEditOrder: TRzToolButton;
    IL: TPngImageList;
    pnlMultipleGrids: TPanel;
    grdListOrders: TcxGrid;
    grdListOrdersDBTableView: TcxGridDBTableView;
    colID: TcxGridDBColumn;
    colOrderDate: TcxGridDBColumn;
    colTotalProducts: TcxGridDBColumn;
    colTotalOrderValue: TcxGridDBColumn;
    colName: TcxGridDBColumn;
    colEmail: TcxGridDBColumn;
    colPhone: TcxGridDBColumn;
    grdListOrdersLevel: TcxGridLevel;
    grdListOrderItems: TcxGrid;
    grdListOrderItemsDBTableView: TcxGridDBTableView;
    colOrderItemsID: TcxGridDBColumn;
    colOrderItemsProductID: TcxGridDBColumn;
    colOrderItemsProductCode: TcxGridDBColumn;
    colOrderItemsProductName: TcxGridDBColumn;
    colOrderItemsUnitPrice: TcxGridDBColumn;
    colOrderItemsQuantity: TcxGridDBColumn;
    colOrderItemsTotalItemPrice: TcxGridDBColumn;
    grdListOrderItemsLevel: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCreateOrEditOrderClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnDeleteOrderClick(Sender: TObject);
    procedure grdListOrdersDBTableViewFocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmListOrders: TFrmListOrders;

implementation

{$R *.dfm}

uses
  UFrmMain,
  UDMOrderDAO,
  UDMOrderItemDAO,
  UFrmCreateOrEditOrder;

procedure TFrmListOrders.btnCreateOrEditOrderClick(Sender: TObject);
var
  Frm: TFrmCreateOrEditOrder;
begin
  Frm := nil;

  FrmMain.tbfTabFormsMain.Exibe(TFrmCreateOrEditOrder, Frm);

  if (Sender as TRzToolButton) = btnEditOrder then
    Frm.EditOrder(TDMOrderDAO.GetInstance.GetByID(TDMOrderDAO.GetInstance.qryOrderGetAll.FieldByName('id').AsInteger, True));
end;

procedure TFrmListOrders.btnDeleteOrderClick(Sender: TObject);
begin
  if MessageDlg('Are you sure you want to delete this Order?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    TDMOrderDAO.GetInstance.Delete(TDMOrderDAO.GetInstance.qryOrderGetAll.FieldByName('id').AsInteger);

  TDMOrderDAO.GetInstance.qryOrderGetAll.Refresh;
end;

procedure TFrmListOrders.FormCreate(Sender: TObject);
begin
  FrmListOrders := Self;
end;

procedure TFrmListOrders.FormDestroy(Sender: TObject);
begin
  FrmListOrders := nil;
end;

procedure TFrmListOrders.FormShow(Sender: TObject);
begin
  TDMOrderDAO.GetInstance.GetAll(False);

  grdListOrdersDBTableView.DataController.DataSource := TDMOrderDAO.GetInstance.dsOrders;
end;

procedure TFrmListOrders.grdListOrdersDBTableViewFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  TDMOrderItemDAO.GetInstance.GetItemsByOrder(TDMOrderDAO.GetInstance.qryOrderGetAll.FieldByName('id').AsInteger, False);

  grdListOrderItemsDBTableView.DataController.DataSource := TDMOrderItemDAO.GetInstance.dsOrderItems;
end;

end.
