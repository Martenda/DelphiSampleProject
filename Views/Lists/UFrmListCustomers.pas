unit UFrmListCustomers;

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
  Data.DB,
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
  TFrmListCustomers = class(TForm)
    ToolBar: TRzToolbar;
    btnNewCustomer: TRzToolButton;
    btnDeleteCustomer: TRzToolButton;
    btnEditCustomer: TRzToolButton;
    IL: TPngImageList;
    grdListCustomersDBTableView: TcxGridDBTableView;
    grdListCustomersLevel: TcxGridLevel;
    grdListCustomers: TcxGrid;
    colID: TcxGridDBColumn;
    colName: TcxGridDBColumn;
    colEmail: TcxGridDBColumn;
    colPhone: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCreateOrEditCustomerClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnDeleteCustomerClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmListCustomers: TFrmListCustomers;

implementation

{$R *.dfm}

uses
  UFrmMain,
  UDMCustomerDAO,
  UFrmCreateOrEditCustomer;

procedure TFrmListCustomers.btnCreateOrEditCustomerClick(Sender: TObject);
var
  Frm: TFrmCreateOrEditCustomer;
begin
  Frm := nil;

  FrmMain.tbfTabFormsMain.Exibe(TFrmCreateOrEditCustomer, Frm);

  if (Sender as TRzToolButton) = btnEditCustomer then
    Frm.EditCustomer(TDMCustomerDAO.GetInstance.GetByID(TDMCustomerDAO.GetInstance.qryCustomerGetAll.FieldByName('id').AsInteger));
end;

procedure TFrmListCustomers.btnDeleteCustomerClick(Sender: TObject);
begin
  if MessageDlg('Are you sure you want to delete this Customer?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    TDMCustomerDAO.GetInstance.Delete(TDMCustomerDAO.GetInstance.qryCustomerGetAll.FieldByName('id').AsInteger);

  TDMCustomerDAO.GetInstance.qryCustomerGetAll.Refresh;
end;

procedure TFrmListCustomers.FormCreate(Sender: TObject);
begin
  FrmListCustomers := Self;
end;

procedure TFrmListCustomers.FormDestroy(Sender: TObject);
begin
  FrmListCustomers := nil;
end;

procedure TFrmListCustomers.FormShow(Sender: TObject);
begin
  TDMCustomerDAO.GetInstance.GetAll(False);

  grdListCustomersDBTableView.DataController.DataSource := TDMCustomerDAO.GetInstance.dsCustomers;
end;

end.
