unit UConnection;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Phys,
  FireDAC.VCLUI.Wait;

type
  TConnection = class
  private
    class var FConnection: TFDConnection;
  public
    class procedure Initialize(const AServer, ADatabase, AUser, APassword: string; APort: Integer = 3306);
    class function GetConnection: TFDConnection;
    class procedure Connect;
    class procedure Disconnect;
    class function IsConnected: Boolean;
  end;

implementation

{ TConnection }

class procedure TConnection.Initialize(const AServer, ADatabase, AUser, APassword: string; APort: Integer);
begin
  if FConnection = nil then
    FConnection := TFDConnection.Create(nil);

  FConnection.Params.Clear;
  FConnection.Params.DriverID := 'MySQL';
  FConnection.Params.Add('Server=' + AServer);
  FConnection.Params.Add('Database=' + ADatabase);
  FConnection.Params.Add('User_Name=' + AUser);
  FConnection.Params.Add('Password=' + APassword);
  FConnection.Params.Add('Port=' + APort.ToString);
  FConnection.Params.Add('CharacterSet=utf8mb4');
  FConnection.LoginPrompt := False;
end;

class function TConnection.GetConnection: TFDConnection;
begin
  if FConnection = nil then
    raise Exception.Create('Connection not initialized. Call Initialize first.');

  Result := FConnection;
end;

class procedure TConnection.Connect;
begin
  if not FConnection.Connected then
    try
      FConnection.Connected := True;
    except on ErrorDBConn: Exception do
      raise Exception.Create('It was not possible to connect to the MySQL database: ' + sLineBreak + ErrorDBConn.Message);
    end;
end;

class procedure TConnection.Disconnect;
begin
  if FConnection.Connected then
    FConnection.Connected := False;
end;

class function TConnection.IsConnected: Boolean;
begin
  Result := Assigned(FConnection) and FConnection.Connected;
end;

end.

