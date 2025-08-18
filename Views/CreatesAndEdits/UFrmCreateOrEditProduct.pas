unit UFrmCreateOrEditProduct;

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
  Vcl.Buttons,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Mask,
  UProduct,
  RzEdit;

type
  TFrmCreateOrEditProduct = class(TForm)
    edtCode: TEdit;
    lblCode: TLabel;
    edtName: TEdit;
    lblName: TLabel;
    lblPrice: TLabel;
    pnlButtons: TPanel;
    btnSave: TButton;
    btnCancel: TButton;
    lblStockQuantity: TLabel;
    edtPrice: TRzNumericEdit;
    edtStockQuantity: TRzNumericEdit;
    procedure EditProduct(Product: TProduct);
    procedure btnCancelClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
  private
    IDProductEditing: Integer;
    procedure ValidateRequiredFields;
  public
  end;

var
  FrmCreateOrEditProduct: TFrmCreateOrEditProduct;

implementation

{$R *.dfm}

uses
  UDMProductDAO,
  Data.DB;

procedure TFrmCreateOrEditProduct.FormCreate(Sender: TObject);
begin
  Self.IDProductEditing := 0;
end;

procedure TFrmCreateOrEditProduct.EditProduct(Product: TProduct);
begin
  Self.IDProductEditing := Product.ID;

  Self.Caption := 'Editing Product ''' + Product.Name + '''';

  edtCode.Text              := Product.Code;
  edtName.Text              := Product.Name;
  edtPrice.Value            := Product.Price;
  edtStockQuantity.IntValue := Product.StockQuantity;
end;

procedure TFrmCreateOrEditProduct.btnSaveClick(Sender: TObject);
var
  Product: TProduct;
begin
  ValidateRequiredFields;

  Product := TProduct.Create(IDProductEditing, edtCode.Text, edtName.Text, edtPrice.Value, edtStockQuantity.IntValue);

  if Self.IDProductEditing = 0 then
    TDMProductDAO.GetInstance.Insert(Product)
  else
    TDMProductDAO.GetInstance.Update(Product);

  //Refresh List
  TDMProductDAO.GetInstance.qryProductGetAll.Refresh;
  //Select this Product on the List
  TDMProductDAO.GetInstance.qryProductGetAll.Locate('ID', Product.ID, [loCaseInsensitive]);

  Self.Close;
end;

procedure TFrmCreateOrEditProduct.ValidateRequiredFields();
begin
  if edtCode.Text = '' then
  begin
    edtCode.SetFocus;
    raise Exception.Create('Enter a valid product code.');
  end;

  if edtName.Text = '' then
  begin
    edtName.SetFocus;
    raise Exception.Create('Enter a valid product name.');
  end;

  if edtPrice.Value <= 0 then
  begin
    edtPrice.SetFocus;
    raise Exception.Create('Enter a valid price value.');
  end;

  if edtStockQuantity.Value <= 0 then
  begin
    edtStockQuantity.SetFocus;
    raise Exception.Create('Enter a valid stock quantity.');
  end;
end;

procedure TFrmCreateOrEditProduct.btnCancelClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmCreateOrEditProduct.FormResize(Sender: TObject);
begin
  pnlButtons.Left := Round((Self.Width / 2) - (pnlButtons.Width / 2));
end;

end.
