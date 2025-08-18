unit UFrmCreateOrEditOrderItem;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  System.Generics.Collections,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.Mask,
  RzEdit,
  RzSpnEdt,
  RzCmboBx,
  UProduct,
  UOrderItem;

type
  TFrmCreateOrEditOrderItem = class(TForm)
    lblProduct: TLabel;
    cbbListProducts: TRzComboBox;
    pnlButtons: TPanel;
    btnSave: TButton;
    btnCancel: TButton;
    lblUnitPrice: TLabel;
    lblQuantity: TLabel;
    edtUnitPrice: TRzNumericEdit;
    edtQuantity: TRzNumericEdit;
    lblTotalPrice: TLabel;
    edtTotalPrice: TRzNumericEdit;
    lblOriginalPrice: TLabel;
    lblStockQuantity: TLabel;
    edtOriginalPrice: TRzNumericEdit;
    edtStockQuantity: TRzNumericEdit;
    lblCode: TLabel;
    edtCode: TEdit;
    procedure btnSaveClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edtUnitPriceOrQuantityChange(Sender: TObject);
    procedure cbbListProductsChange(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure cbbListProductsDrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
  private
    FOrderItem: TOrderItem;
    FIDOrder:   Integer;

    procedure LoadProducts;
    procedure UpdateTotalPrice;
    procedure ValidateRequiredFields();
  public
    function Execute(var Item: TOrderItem; IDOrder: Integer): Boolean;
    property OrderItem: TOrderItem read FOrderItem write FOrderItem;
    property IDOrder:   Integer    read FIDOrder   write FIDOrder;
  end;

implementation

{$R *.dfm}

uses
  UDMProductDAO;

procedure TFrmCreateOrEditOrderItem.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

procedure TFrmCreateOrEditOrderItem.btnSaveClick(Sender: TObject);
begin
  ValidateRequiredFields;

  if not Assigned(Self.OrderItem) then
    Self.OrderItem := TOrderItem.Create(0, Self.IDOrder, TProduct(cbbListProducts.Items.Objects[cbbListProducts.ItemIndex]), edtQuantity.IntValue, edtUnitPrice.Value)
  else
  begin
    Self.OrderItem.Product   := TProduct(cbbListProducts.Items.Objects[cbbListProducts.ItemIndex]);
    Self.OrderItem.Quantity  := edtQuantity.IntValue;
    Self.OrderItem.UnitPrice := edtUnitPrice.Value;
  end;

  ModalResult := mrOk;
end;

procedure TFrmCreateOrEditOrderItem.ValidateRequiredFields();
begin
  if cbbListProducts.ItemIndex < 0 then
  begin
    cbbListProducts.SetFocus;
    raise Exception.Create('Select a product.');
  end;

  if edtUnitPrice.Value <= 0 then
  begin
    edtUnitPrice.SetFocus;
    raise Exception.Create('Enter a valid unit price.');
  end;

  if edtQuantity.IntValue <= 0 then
  begin
    edtQuantity.SetFocus;
    raise Exception.Create('Enter a valid quantity.');
  end;
end;

procedure TFrmCreateOrEditOrderItem.cbbListProductsChange(Sender: TObject);
var
  SelectedProduct: TProduct;
begin
  SelectedProduct := TProduct(cbbListProducts.Items.Objects[cbbListProducts.ItemIndex]);

  edtCode.Text           := SelectedProduct.Code;
  edtOriginalPrice.Value := SelectedProduct.Price;
  edtStockQuantity.Value := SelectedProduct.StockQuantity;
end;

procedure TFrmCreateOrEditOrderItem.cbbListProductsDrawItem(
  Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  Cbb: TRzComboBox;
  Product: TProduct;
  DisplayText: string;
begin
  Cbb := Control as TRzComboBox;

  // Set selection color
  if odSelected in State then
  begin
    Cbb.Canvas.Brush.Color := $00FCE8ED;
    Cbb.Canvas.Font.Color  := clBlack;
  end
  else
  begin
    Cbb.Canvas.Brush.Color := clWindow;
    Cbb.Canvas.Font.Color  := clBlack;
  end;

  Cbb.Canvas.FillRect(Rect);

  // Exit if index is invalid
  if (Index < 0) or (Index >= Cbb.Items.Count) then
    Exit;

  // Get customer object
  if Cbb.Items.Objects[Index] is TProduct then
  begin
    Product     := TProduct(Cbb.Items.Objects[Index]);
    DisplayText := Format('%d - %s', [Product.ID, Product.Name]);
  end
  else
    DisplayText := Cbb.Items[Index]; // Fallback, if there is no object

  Cbb.Canvas.TextOut(Rect.Left + 2, Rect.Top + 2, DisplayText);
end;

procedure TFrmCreateOrEditOrderItem.edtUnitPriceOrQuantityChange(Sender: TObject);
begin
  UpdateTotalPrice;
end;

procedure TFrmCreateOrEditOrderItem.UpdateTotalPrice;
begin
  edtTotalPrice.Value := edtQuantity.IntValue * edtUnitPrice.Value;
end;

procedure TFrmCreateOrEditOrderItem.LoadProducts;
var
  ProductsList: TObjectList<TProduct>;
  Product: TProduct;
begin
  cbbListProducts.Items.Clear;

  ProductsList := TDMProductDAO.GetInstance.GetAll(True);

  for Product in ProductsList do
    cbbListProducts.Items.AddObject(Format('%d - %s', [Product.ID, Product.Name]), Product);

  if cbbListProducts.Items.Count > 0 then
    cbbListProducts.ItemIndex := 0;
end;

function TFrmCreateOrEditOrderItem.Execute(var Item: TOrderItem; IDOrder: Integer): Boolean;
begin
  Self.OrderItem := Item;
  Self.IDOrder := IDOrder;

  LoadProducts;

  if Assigned(Item) then
  begin
    Self.Caption := 'Edit Item to Order';

    cbbListProducts.ItemIndex := cbbListProducts.Items.IndexOf(Format('%d - %s', [Item.Product.ID, Item.Product.Name]));
    edtQuantity.IntValue      := Item.Quantity;
    edtUnitPrice.Value        := Item.UnitPrice;
  end
  else
  begin
    Self.Caption := 'Add Item to Order';
  end;

  UpdateTotalPrice;

  Result := (Self.ShowModal = mrOk);

  Item := Self.OrderItem;
end;

procedure TFrmCreateOrEditOrderItem.FormResize(Sender: TObject);
begin
  pnlButtons.Left := Round((Self.Width / 2) - (pnlButtons.Width / 2));
end;

end.

