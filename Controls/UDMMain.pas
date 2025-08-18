unit UDMMain;

interface

uses
  System.SysUtils,
  System.Classes,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Phys.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Phys,
  FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef,
  FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client,
  Data.DB,
  RzCommon;

type
  TDMMain = class(TDataModule)
    DBConn: TFDConnection;
    DBManager: TFDManager;
    iniMySQLConnectionIniFile: TRzRegIniFile;
    procedure DataModuleCreate(Sender: TObject);
  private
    MySQL_Host,
    MySQL_User,
    MySQL_Password: string;
    MySQL_Port: Integer;

    procedure ConfigDatabase;
    procedure ReadConnectionIniFile;
  public
    MySQL_DBName: string;
  end;

var
    DMMain: TDMMain;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

uses
  Vcl.Forms,
  UConnection,
  UFrmMain,
  UFrmHeader,
  UFrmFooter,
  UCustomer,
  UProduct,
  UOrder,
  UOrderItem;

procedure TDMMain.DataModuleCreate(Sender: TObject);
begin
  ReadConnectionIniFile;

  ConfigDatabase;

  FrmHeader := TFrmHeader.Create(Application); //Create Header form
  FrmFooter := TFrmFooter.Create(Application); //Create Footer form

  Application.CreateForm(TFrmMain, FrmMain); //Create Main form
end;

procedure TDMMain.ReadConnectionIniFile();
begin
  iniMySQLConnectionIniFile.Path := ExtractFilePath(Application.ExeName) + '\MySQLConnection.ini';

  MySQL_Host     := iniMySQLConnectionIniFile.ReadString('ConnInfo',  'MySQL_Host',     'localhost');
  MySQL_User     := iniMySQLConnectionIniFile.ReadString('ConnInfo',  'MySQL_User',     'root');
  MySQL_Password := iniMySQLConnectionIniFile.ReadString('ConnInfo',  'MySQL_Password', 'root');
  MySQL_DBName   := iniMySQLConnectionIniFile.ReadString('ConnInfo',  'MySQL_DBName',   'sample_project_db');
  MySQL_Port     := iniMySQLConnectionIniFile.ReadInteger('ConnInfo', 'MySQL_Port',     3306);
end;

procedure TDMMain.ConfigDatabase();
begin
  TConnection.Initialize(MySQL_Host,
                         MySQL_DBName,
                         MySQL_User,
                         MySQL_Password,
                         MySQL_Port);
  TConnection.Connect;
end;

end.
