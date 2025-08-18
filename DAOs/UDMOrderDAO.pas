unit UDMOrderDAO;

interface

uses
  System.SysUtils,
  System.Classes,
  UOrder,
  UCustomer,
  UOrderItem,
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
  TDMOrderDAO = class(TDataModule)
    qryOrderGetAll: TFDQuery;
    qryOrderGetByID: TFDQuery;
    qryOrderInsert: TFDQuery;
    qryOrderUpdate: TFDQuery;
    qryOrderDelete: TFDQuery;
    dsOrders: TDataSource;
  private
    class var FInstance: TDMOrderDAO;
  public
    class function GetInstance: TDMOrderDAO;

    function GetAll(ReturnObjectList: Boolean): TObjectList<TOrder>;
    function GetByID(ID: Integer; IncludeOrderItems: Boolean): TOrder;
    function Insert(Order: TOrder): Integer;
    procedure Update(Order: TOrder);
    procedure Delete(ID: Integer);
  end;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses
  UDMOrderItemDAO;

{ Singleton Pattern }

class function TDMOrderDAO.GetInstance: TDMOrderDAO;
begin
  if not Assigned(FInstance) then
    FInstance := TDMOrderDAO.Create(nil);

  Result := FInstance;
end;

{ TDMOrderDAO }

function TDMOrderDAO.GetAll(ReturnObjectList: Boolean): TObjectList<TOrder>;
var
  OrderObj: TOrder;
  CustomerObj: TCustomer;
begin
  Result := TObjectList<TOrder>.Create;

  qryOrderGetAll.Close;

  try
    qryOrderGetAll.Connection := TConnection.GetConnection;
    qryOrderGetAll.Open;

    if not ReturnObjectList then
      dsOrders.DataSet := qryOrderGetAll
    else
      while not qryOrderGetAll.Eof do
      begin
        CustomerObj := TCustomer.Create(
          qryOrderGetAll.FieldByName('customer_id').AsInteger,
          qryOrderGetAll.FieldByName('name').AsString,
          qryOrderGetAll.FieldByName('email').AsString,
          qryOrderGetAll.FieldByName('phone').AsString
        );

        OrderObj := TOrder.Create(
          qryOrderGetAll.FieldByName('id').AsInteger,
          CustomerObj,
          qryOrderGetAll.FieldByName('order_date').AsDateTime,
          nil
        );

        Result.Add(OrderObj);

        qryOrderGetAll.Next;
      end;

  except on ErrorOrderGetAll: Exception do
    raise Exception.Create('Error trying to get all the Orders on Database: ' +
                           sLineBreak + ErrorOrderGetAll.Message);
  end;
end;

function TDMOrderDAO.GetByID(ID: Integer; IncludeOrderItems: Boolean): TOrder;
var
  CustomerObj: TCustomer;
  OrderItems: TObjectList<TOrderItem>;
begin
  Result := nil;

  qryOrderGetByID.Close;

  try
    qryOrderGetByID.Connection := TConnection.GetConnection;

    qryOrderGetByID.ParamByName('id').AsInteger := ID;

    qryOrderGetByID.Open;

    if not qryOrderGetByID.IsEmpty then
    begin
      CustomerObj := TCustomer.Create(
        qryOrderGetByID.FieldByName('customer_id').AsInteger,
        qryOrderGetByID.FieldByName('name').AsString,
        qryOrderGetByID.FieldByName('email').AsString,
        qryOrderGetByID.FieldByName('phone').AsString
      );

      if IncludeOrderItems then
      begin
        OrderItems := TObjectList<TOrderItem>.Create;
        OrderItems := TDMOrderItemDAO.GetInstance.GetItemsByOrder(qryOrderGetByID.FieldByName('id').AsInteger, True);
      end
      else
        OrderItems := nil;

      Result := TOrder.Create(
        qryOrderGetByID.FieldByName('id').AsInteger,
        CustomerObj,
        qryOrderGetByID.FieldByName('order_date').AsDateTime,
        OrderItems
      );

    end;

  except on ErrorOrderGetByID: Exception do
    raise Exception.Create('Error trying to get the Order by ID on Database: ' +
                           sLineBreak + ErrorOrderGetByID.Message);
  end;
end;

function TDMOrderDAO.Insert(Order: TOrder): Integer;
var
  Item: TOrderItem;
begin
  qryOrderInsert.Close;

  try
    qryOrderInsert.Connection := TConnection.GetConnection;

    qryOrderInsert.ParamByName('customer_id').AsInteger := Order.Customer.ID;
    qryOrderInsert.ParamByName('order_date').AsDateTime := Order.OrderDate;

    qryOrderInsert.ExecSQL;

    //Return last inserted ID
    Result := qryOrderInsert.Connection.GetLastAutoGenValue('');
    Order.ID := Result;

    //Inserting Order Items
    for Item in Order.Items do
    begin
      Item.OrderID := Result;
      TDMOrderItemDAO.GetInstance.Insert(Item);
    end;

  except on ErrorOrderInsert: Exception do
    raise Exception.Create('Error trying to insert a new Order on Database: '
                           + sLineBreak + ErrorOrderInsert.Message);
  end;
end;

procedure TDMOrderDAO.Update(Order: TOrder);
var
  Item, ExistingItem: TOrderItem;
  ExistingItems: TObjectList<TOrderItem>;
begin
  qryOrderUpdate.Close;

  try
    qryOrderUpdate.Connection := TConnection.GetConnection;

    qryOrderUpdate.ParamByName('id').AsInteger := Order.ID;
    qryOrderUpdate.ParamByName('customer_id').AsInteger := Order.Customer.ID;
    qryOrderUpdate.ParamByName('order_date').AsDateTime := Order.OrderDate;

    qryOrderUpdate.ExecSQL;

    //Updating Order Items
     TDMOrderItemDAO.GetInstance.DeleteItemsByOrder(Order.ID);

    for Item in Order.Items do
     TDMOrderItemDAO.GetInstance.Insert(Item);

  except on ErrorOrderUpdate: Exception do
    raise Exception.Create('Error trying to update an Order on Database: ' +
                           sLineBreak + ErrorOrderUpdate.Message);
  end;
end;

procedure TDMOrderDAO.Delete(ID: Integer);
begin
  qryOrderDelete.Close;

  try
    qryOrderDelete.Connection := TConnection.GetConnection;

    qryOrderDelete.ParamByName('id').AsInteger := ID;

    qryOrderDelete.ExecSQL;

  except on ErrorOrderDelete: Exception do
    raise Exception.Create('Error trying to delete an Order on Database: ' +
                           sLineBreak + ErrorOrderDelete.Message);
  end;
end;

end.

