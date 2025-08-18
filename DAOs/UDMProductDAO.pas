unit UDMProductDAO;

interface

uses
  System.SysUtils,
  System.Classes,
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
  TDMProductDAO = class(TDataModule)
    qryProductGetAll: TFDQuery;
    qryProductGetByID: TFDQuery;
    qryProductInsert: TFDQuery;
    qryProductUpdate: TFDQuery;
    qryProductDelete: TFDQuery;
    dsProducts: TDataSource;
  private
    class var FInstance: TDMProductDAO;
  public
    class function GetInstance: TDMProductDAO;

    function GetAll(ReturnObjectList: Boolean): TObjectList<TProduct>;
    function GetByID(ID: Integer): TProduct;
    procedure Insert(Product: TProduct);
    procedure Update(Product: TProduct);
    procedure Delete(ID: Integer);
  end;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ Singleton Pattern }

class function TDMProductDAO.GetInstance: TDMProductDAO;
begin
  if not Assigned(FInstance) then
    FInstance := TDMProductDAO.Create(nil);

  Result := FInstance;
end;

{ TDMProductDAO }

function TDMProductDAO.GetAll(ReturnObjectList: Boolean): TObjectList<TProduct>;
var
  Prod: TProduct;
begin
  Result := TObjectList<TProduct>.Create;

  qryProductGetAll.Close;

  try
    qryProductGetAll.Connection := TConnection.GetConnection;

    qryProductGetAll.Open;

    if not ReturnObjectList then
      dsProducts.DataSet := qryProductGetAll
    else
      while not qryProductGetAll.Eof do
      begin
        Prod := TProduct.Create(
          qryProductGetAll.FieldByName('id').AsInteger,
          qryProductGetAll.FieldByName('code').AsString,
          qryProductGetAll.FieldByName('name').AsString,
          qryProductGetAll.FieldByName('price').AsFloat,
          qryProductGetAll.FieldByName('stock_quantity').AsInteger
        );

        Result.Add(Prod);

        qryProductGetAll.Next;
      end;

  except on ErrorProductGetAll: Exception do
    raise Exception.Create('Error trying to get all the Products on Database: ' +
                           sLineBreak + ErrorProductGetAll.Message);
  end;
end;

function TDMProductDAO.GetByID(ID: Integer): TProduct;
begin
  Result := nil;

  qryProductGetByID.Close;

  try
    qryProductGetByID.Connection := TConnection.GetConnection;

    qryProductGetByID.ParamByName('id').AsInteger := ID;

    qryProductGetByID.Open;

    if not qryProductGetByID.IsEmpty then
      Result := TProduct.Create(
        qryProductGetByID.FieldByName('id').AsInteger,
        qryProductGetByID.FieldByName('code').AsString,
        qryProductGetByID.FieldByName('name').AsString,
        qryProductGetByID.FieldByName('price').AsFloat,
        qryProductGetByID.FieldByName('stock_quantity').AsInteger
      );

  except on ErrorProductGetByID: Exception do
    raise Exception.Create('Error trying to get the Product by ID on Database: ' +
                           sLineBreak + ErrorProductGetByID.Message);
  end;
end;

procedure TDMProductDAO.Insert(Product: TProduct);
begin
  qryProductInsert.Close;

  try
    qryProductInsert.Connection := TConnection.GetConnection;

    qryProductInsert.ParamByName('code').AsString := Product.Code;
    qryProductInsert.ParamByName('name').AsString := Product.Name;
    qryProductInsert.ParamByName('price').AsFloat := Product.Price;
    qryProductInsert.ParamByName('stock_quantity').AsInteger := Product.StockQuantity;

    qryProductInsert.ExecSQL;

  except on ErrorProductInsert: Exception do
    raise Exception.Create('Error trying to insert a new Product on Database: '
                           + sLineBreak + ErrorProductInsert.Message);
  end;
end;

procedure TDMProductDAO.Update(Product: TProduct);
begin
  qryProductUpdate.Close;

  try
    qryProductUpdate.Connection := TConnection.GetConnection;

    qryProductUpdate.ParamByName('id').AsInteger := Product.ID;
    qryProductUpdate.ParamByName('code').AsString := Product.Code;
    qryProductUpdate.ParamByName('name').AsString := Product.Name;
    qryProductUpdate.ParamByName('price').AsFloat := Product.Price;
    qryProductUpdate.ParamByName('stock_quantity').AsInteger := Product.StockQuantity;

    qryProductUpdate.ExecSQL;

  except on ErrorProductUpdate: Exception do
    raise Exception.Create('Error trying to update a Product on Database: ' +
                           sLineBreak + ErrorProductUpdate.Message);
  end;
end;

procedure TDMProductDAO.Delete(ID: Integer);
begin
  qryProductDelete.Close;

  try
    qryProductDelete.Connection := TConnection.GetConnection;

    qryProductDelete.ParamByName('id').AsInteger := ID;

    qryProductDelete.ExecSQL;

  except on ErrorProductDelete: Exception do
    raise Exception.Create('Error trying to delete a Product on Database: ' +
                           sLineBreak + ErrorProductDelete.Message);
  end;
end;

end.

