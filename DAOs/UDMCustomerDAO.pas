unit UDMCustomerDAO;

interface

uses
  System.SysUtils,
  System.Classes,
  UCustomer,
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
  TDMCustomerDAO = class(TDataModule)
    qryCustomerGetAll: TFDQuery;
    qryCustomerGetByID: TFDQuery;
    qryCustomerInsert: TFDQuery;
    qryCustomerUpdate: TFDQuery;
    qryCustomerDelete: TFDQuery;
    dsCustomers: TDataSource;
  private
    class var FInstance: TDMCustomerDAO;
  public
    class function GetInstance: TDMCustomerDAO;

    function GetAll(ReturnObjectList: Boolean): TObjectList<TCustomer>;
    function GetByID(ID: Integer): TCustomer;
    procedure Insert(Customer: TCustomer);
    procedure Update(Customer: TCustomer);
    procedure Delete(ID: Integer);
  end;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ Singleton Pattern }

class function TDMCustomerDAO.GetInstance: TDMCustomerDAO;
begin
  if not Assigned(FInstance) then
    FInstance := TDMCustomerDAO.Create(nil);

  Result := FInstance;
end;

{ TCustomerDAO }

function TDMCustomerDAO.GetAll(ReturnObjectList: Boolean): TObjectList<TCustomer>;
var
  CustomerObj: TCustomer;
begin
  Result := TObjectList<TCustomer>.Create;

  qryCustomerGetAll.Close;

  try
    qryCustomerGetAll.Connection := TConnection.GetConnection;
    qryCustomerGetAll.Open;

    if not ReturnObjectList then
      dsCustomers.DataSet := qryCustomerGetAll
    else
      while not qryCustomerGetAll.Eof do
      begin
        CustomerObj := TCustomer.Create(
          qryCustomerGetAll.FieldByName('id').AsInteger,
          qryCustomerGetAll.FieldByName('name').AsString,
          qryCustomerGetAll.FieldByName('email').AsString,
          qryCustomerGetAll.FieldByName('phone').AsString
        );

        Result.Add(CustomerObj);

        qryCustomerGetAll.Next;
      end;

  except on ErrorCustomerGetAll: Exception do
    raise Exception.Create('Error trying to get all the Customers on Database: ' +
                           sLineBreak + ErrorCustomerGetAll.Message);
  end;
end;

function TDMCustomerDAO.GetByID(ID: Integer): TCustomer;
begin
  Result := nil;

  qryCustomerGetByID.Close;

  try
    qryCustomerGetByID.Connection := TConnection.GetConnection;

    qryCustomerGetByID.ParamByName('id').AsInteger := ID;

    qryCustomerGetByID.Open;

    if not qryCustomerGetByID.IsEmpty then
      Result := TCustomer.Create(
        qryCustomerGetByID.FieldByName('id').AsInteger,
        qryCustomerGetByID.FieldByName('name').AsString,
        qryCustomerGetByID.FieldByName('email').AsString,
        qryCustomerGetByID.FieldByName('phone').AsString
      );

  except on ErrorCustomerGetByID: Exception do
    raise Exception.Create('Error trying to get the Customer by ID on Database: ' +
                           sLineBreak + ErrorCustomerGetByID.Message);
  end;
end;

procedure TDMCustomerDAO.Insert(Customer: TCustomer);
begin
  qryCustomerInsert.Close;

  try
    qryCustomerInsert.Connection := TConnection.GetConnection;

    qryCustomerInsert.ParamByName('name').AsString := Customer.Name;
    qryCustomerInsert.ParamByName('email').AsString := Customer.Email;
    qryCustomerInsert.ParamByName('phone').AsString := Customer.Phone;

    qryCustomerInsert.ExecSQL;

  except on ErrorCustomerInsert: Exception do
    raise Exception.Create('Error trying to insert a new Customer on Database: '
                           + sLineBreak + ErrorCustomerInsert.Message);
  end;
end;

procedure TDMCustomerDAO.Update(Customer: TCustomer);
begin
  qryCustomerUpdate.Close;

  try
    qryCustomerUpdate.Connection := TConnection.GetConnection;

    qryCustomerUpdate.ParamByName('id').AsInteger := Customer.ID;
    qryCustomerUpdate.ParamByName('name').AsString := Customer.Name;
    qryCustomerUpdate.ParamByName('email').AsString := Customer.Email;
    qryCustomerUpdate.ParamByName('phone').AsString := Customer.Phone;

    qryCustomerUpdate.ExecSQL;

  except on ErrorCustomerUpdate: Exception do
    raise Exception.Create('Error trying to update a Customer on Database: ' +
                           sLineBreak + ErrorCustomerUpdate.Message);
  end;
end;

procedure TDMCustomerDAO.Delete(ID: Integer);
begin
  qryCustomerDelete.Close;

  try
    qryCustomerDelete.Connection := TConnection.GetConnection;

    qryCustomerDelete.ParamByName('id').AsInteger := ID;

    qryCustomerDelete.ExecSQL;

  except on ErrorCustomerDelete: Exception do
    raise Exception.Create('Error trying to delete a Customer on Database: ' +
                           sLineBreak + ErrorCustomerDelete.Message);
  end;
end;

end.

