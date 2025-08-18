unit UFrmCreateOrEditCustomer;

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
  UCustomer;

type
  TFrmCreateOrEditCustomer = class(TForm)
    edtName: TEdit;
    lblName: TLabel;
    edtEmail: TEdit;
    lblEmail: TLabel;
    edtPhone: TEdit;
    lblPhone: TLabel;
    pnlButtons: TPanel;
    btnSave: TButton;
    btnCancel: TButton;
    procedure EditCustomer(Customer: TCustomer);
    procedure btnCancelClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
  private
    IDCustomerEditing: Integer;

    procedure ValidateRequiredFields;
  public
  end;

var
  FrmCreateOrEditCustomer: TFrmCreateOrEditCustomer;

implementation

{$R *.dfm}

uses
  UDMCustomerDAO,
  Data.DB;

procedure TFrmCreateOrEditCustomer.FormCreate(Sender: TObject);
begin
  Self.IDCustomerEditing := 0;
end;

procedure TFrmCreateOrEditCustomer.EditCustomer(Customer: TCustomer);
begin
  Self.IDCustomerEditing := Customer.ID;

  Self.Caption := 'Editing Customer ''' + Customer.Name + '''';

  edtName.Text  := Customer.Name;
  edtEmail.Text := Customer.Email;
  edtPhone.Text := Customer.Phone;
end;

procedure TFrmCreateOrEditCustomer.btnSaveClick(Sender: TObject);
var
  Customer: TCustomer;
begin
  ValidateRequiredFields;

  Customer := TCustomer.Create(IDCustomerEditing, edtName.Text, edtEmail.Text, edtPhone.Text);

  if Self.IDCustomerEditing = 0 then
    TDMCustomerDAO.GetInstance.Insert(Customer)
  else
    TDMCustomerDAO.GetInstance.Update(Customer);

  //Refresh List
  TDMCustomerDAO.GetInstance.qryCustomerGetAll.Refresh;
  //Select this Customer on the List
  TDMCustomerDAO.GetInstance.qryCustomerGetAll.Locate('ID', Customer.ID, [loCaseInsensitive]);

  Self.Close;
end;

procedure TFrmCreateOrEditCustomer.ValidateRequiredFields();
begin
  if edtName.Text = '' then
  begin
    edtName.SetFocus;
    raise Exception.Create('Enter a valid name.');
  end;

  if edtEmail.Text = '' then
  begin
    edtEmail.SetFocus;
    raise Exception.Create('Enter a valid e-mail.');
  end;

  if edtPhone.Text = '' then
  begin
    edtPhone.SetFocus;
    raise Exception.Create('Enter a valid phone number.');
  end;
end;

procedure TFrmCreateOrEditCustomer.btnCancelClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TFrmCreateOrEditCustomer.FormResize(Sender: TObject);
begin
  pnlButtons.Left := Round((Self.Width / 2) - (pnlButtons.Width / 2));
end;

end.
