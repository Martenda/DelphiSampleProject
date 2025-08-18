unit UDMOrderItemDAO;

interface

uses
  System.SysUtils,
  System.Classes,
  UOrderItem,
  UProduct,
  System.Generics.Collections,
  UConnection,
  FireDAC.Comp.Client,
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
  Data.DB;

type
  TDMOrderItemDAO = class(TDataModule)
    qryOrderItemGetByOrder: TFDQuery;
    qryOrderItemInsert: TFDQuery;
    qryOrderItemDeleteAllByOrder: TFDQuery;
    dsOrderItems: TDataSource;
  private
    class var FInstance: TDMOrderItemDAO;
  public
    class function GetInstance: TDMOrderItemDAO;

    function GetItemsByOrder(OrderID: Integer; ReturnObjectList: Boolean): TObjectList<TOrderItem>;
    procedure Insert(Item: TOrderItem);
    procedure DeleteItemsByOrder(OrderID: Integer);
  end;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ Singleton Pattern }

class function TDMOrderItemDAO.GetInstance: TDMOrderItemDAO;
begin
  if not Assigned(FInstance) then
    FInstance := TDMOrderItemDAO.Create(nil);

  Result := FInstance;
end;

{ TDMOrderItemDAO }

function TDMOrderItemDAO.GetItemsByOrder(OrderID: Integer; ReturnObjectList: Boolean): TObjectList<TOrderItem>;
var
  Item: TOrderItem;
  ProductObj: TProduct;
begin
  Result := TObjectList<TOrderItem>.Create;

  qryOrderItemGetByOrder.Close;

  try
    qryOrderItemGetByOrder.Connection := TConnection.GetConnection;

    qryOrderItemGetByOrder.ParamByName('order_id').AsInteger := OrderID;

    qryOrderItemGetByOrder.Open;

    if not ReturnObjectList then
      dsOrderItems.DataSet := qryOrderItemGetByOrder
    else
      while not qryOrderItemGetByOrder.Eof do
      begin
        ProductObj := TProduct.Create(
          qryOrderItemGetByOrder.FieldByName('product_id').AsInteger,
          qryOrderItemGetByOrder.FieldByName('product_code').AsString,
          qryOrderItemGetByOrder.FieldByName('product_name').AsString,
          qryOrderItemGetByOrder.FieldByName('product_price').AsFloat,
          qryOrderItemGetByOrder.FieldByName('product_stock_quantity').AsInteger
        );

        Item := TOrderItem.Create(
          qryOrderItemGetByOrder.FieldByName('id').AsInteger,
          OrderID,
          ProductObj,
          qryOrderItemGetByOrder.FieldByName('quantity').AsInteger,
          qryOrderItemGetByOrder.FieldByName('unit_price').AsFloat
        );

        Result.Add(Item);

        qryOrderItemGetByOrder.Next;
      end;

  except on ErrorOrderItemGetAll: Exception do
    raise Exception.Create('Error trying to get all the Order Items on Database: ' +
                           sLineBreak + ErrorOrderItemGetAll.Message);
  end;
end;

procedure TDMOrderItemDAO.Insert(Item: TOrderItem);
begin
  qryOrderItemInsert.Close;

  try
    qryOrderItemInsert.Connection := TConnection.GetConnection;

    qryOrderItemInsert.ParamByName('order_id').AsInteger := Item.OrderID;
    qryOrderItemInsert.ParamByName('product_id').AsInteger := Item.Product.ID;
    qryOrderItemInsert.ParamByName('quantity').AsInteger := Item.Quantity;
    qryOrderItemInsert.ParamByName('unit_price').AsFloat := Item.UnitPrice;

    qryOrderItemInsert.ExecSQL;

  except on ErrorOrderItemInsert: Exception do
    raise Exception.Create('Error trying to insert a new Order Item on Database: '
                           + sLineBreak + ErrorOrderItemInsert.Message);
  end;
end;

procedure TDMOrderItemDAO.DeleteItemsByOrder(OrderID: Integer);
begin
  qryOrderItemDeleteAllByOrder.Close;

  try
    qryOrderItemDeleteAllByOrder.Connection := TConnection.GetConnection;

    qryOrderItemDeleteAllByOrder.ParamByName('order_id').AsInteger := OrderID;

    qryOrderItemDeleteAllByOrder.ExecSQL;

  except on ErrorOrderItemDelete: Exception do
    raise Exception.Create('Error trying to delete Items of the Order on Database: ' +
                           sLineBreak + ErrorOrderItemDelete.Message);
  end;
end;

end.

