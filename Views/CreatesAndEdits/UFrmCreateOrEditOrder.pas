{$A8,B-,C+,D+,E-,F-,G+,H+,I+,J-,K-,L+,M-,N-,O+,P+,Q-,R-,S-,T-,U-,V+,W-,X+,Y+,Z1}
{$MINSTACKSIZE $00004000}
{$MAXSTACKSIZE $00100000}
{$IMAGEBASE $00400000}
{$APPTYPE GUI}
{$WARN SYMBOL_DEPRECATED ON}
{$WARN SYMBOL_LIBRARY ON}
{$WARN SYMBOL_PLATFORM ON}
{$WARN SYMBOL_EXPERIMENTAL ON}
{$WARN UNIT_LIBRARY ON}
{$WARN UNIT_PLATFORM ON}
{$WARN UNIT_DEPRECATED ON}
{$WARN UNIT_EXPERIMENTAL ON}
{$WARN HRESULT_COMPAT ON}
{$WARN HIDING_MEMBER ON}
{$WARN HIDDEN_VIRTUAL ON}
{$WARN GARBAGE ON}
{$WARN BOUNDS_ERROR ON}
{$WARN ZERO_NIL_COMPAT ON}
{$WARN STRING_CONST_TRUNCED ON}
{$WARN FOR_LOOP_VAR_VARPAR ON}
{$WARN TYPED_CONST_VARPAR ON}
{$WARN ASG_TO_TYPED_CONST ON}
{$WARN CASE_LABEL_RANGE ON}
{$WARN FOR_VARIABLE ON}
{$WARN CONSTRUCTING_ABSTRACT ON}
{$WARN COMPARISON_FALSE ON}
{$WARN COMPARISON_TRUE ON}
{$WARN COMPARING_SIGNED_UNSIGNED ON}
{$WARN COMBINING_SIGNED_UNSIGNED ON}
{$WARN UNSUPPORTED_CONSTRUCT ON}
{$WARN FILE_OPEN ON}
{$WARN FILE_OPEN_UNITSRC ON}
{$WARN BAD_GLOBAL_SYMBOL ON}
{$WARN DUPLICATE_CTOR_DTOR ON}
{$WARN INVALID_DIRECTIVE ON}
{$WARN PACKAGE_NO_LINK ON}
{$WARN PACKAGED_THREADVAR ON}
{$WARN IMPLICIT_IMPORT ON}
{$WARN HPPEMIT_IGNORED ON}
{$WARN NO_RETVAL ON}
{$WARN USE_BEFORE_DEF ON}
{$WARN FOR_LOOP_VAR_UNDEF ON}
{$WARN UNIT_NAME_MISMATCH ON}
{$WARN NO_CFG_FILE_FOUND ON}
{$WARN IMPLICIT_VARIANTS ON}
{$WARN UNICODE_TO_LOCALE ON}
{$WARN LOCALE_TO_UNICODE ON}
{$WARN IMAGEBASE_MULTIPLE ON}
{$WARN SUSPICIOUS_TYPECAST ON}
{$WARN PRIVATE_PROPACCESSOR ON}
{$WARN UNSAFE_TYPE OFF}
{$WARN UNSAFE_CODE OFF}
{$WARN UNSAFE_CAST OFF}
{$WARN OPTION_TRUNCATED ON}
{$WARN WIDECHAR_REDUCED ON}
{$WARN DUPLICATES_IGNORED ON}
{$WARN UNIT_INIT_SEQ ON}
{$WARN LOCAL_PINVOKE ON}
{$WARN MESSAGE_DIRECTIVE ON}
{$WARN TYPEINFO_IMPLICITLY_ADDED ON}
{$WARN RLINK_WARNING ON}
{$WARN IMPLICIT_STRING_CAST ON}
{$WARN IMPLICIT_STRING_CAST_LOSS ON}
{$WARN EXPLICIT_STRING_CAST OFF}
{$WARN EXPLICIT_STRING_CAST_LOSS OFF}
{$WARN CVT_WCHAR_TO_ACHAR ON}
{$WARN CVT_NARROWING_STRING_LOST ON}
{$WARN CVT_ACHAR_TO_WCHAR ON}
{$WARN CVT_WIDENING_STRING_LOST ON}
{$WARN NON_PORTABLE_TYPECAST ON}
{$WARN XML_WHITESPACE_NOT_ALLOWED ON}
{$WARN XML_UNKNOWN_ENTITY ON}
{$WARN XML_INVALID_NAME_START ON}
{$WARN XML_INVALID_NAME ON}
{$WARN XML_EXPECTED_CHARACTER ON}
{$WARN XML_CREF_NO_RESOLVE ON}
{$WARN XML_NO_PARM ON}
{$WARN XML_NO_MATCHING_PARM ON}
{$WARN IMMUTABLE_STRINGS OFF}
unit UFrmCreateOrEditOrder;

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
  Vcl.DBCtrls,
  RzEdit,
  RzDBCmbo,
  RzCmboBx,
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
  FireDAC.Comp.Client,
  Data.DB,
  UOrder,
  UOrderItem, Vcl.ComCtrls;

type
  TFrmCreateOrEditOrder = class(TForm)
    lblDate: TLabel;
    lblCustomer: TLabel;
    pnlButtons: TPanel;
    btnSave: TButton;
    btnCancel: TButton;
    edtDate: TRzDateTimeEdit;
    cbbListCustomers: TRzComboBox;
    lstbxOrderItemsList: TListBox;
    pnlOrderItemsButtons: TPanel;
    btnAddOrderItem: TButton;
    btnEditOrderItem: TButton;
    btnDeleteOrderItem: TButton;
    lblItemsList: TLabel;
    hcOrderItems: THeaderControl;
    procedure EditOrder(Order: TOrder);
    procedure btnCancelClick(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbbListCustomersDrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure lstbxOrderItemsListDrawItem(Control: TWinControl; Index: Integer;
      Rect: TRect; State: TOwnerDrawState);
    procedure btnAddOrEditOrderItemClick(Sender: TObject);
    procedure btnDeleteOrderItemClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure hcOrderItemsSectionResize(HeaderControl: THeaderControl;
      Section: THeaderSection);
  private
    IDOrderEditing: Integer;

    procedure ClearCbbCustomers;
    procedure AddItemToList(Item: TOrderItem);
    procedure EditItemFromList(Item: TOrderItem);
    procedure ValidateRequiredFields;
  public
  end;

var
  FrmCreateOrEditOrder: TFrmCreateOrEditOrder;

implementation

{$R *.dfm}

uses
  UDMOrderDAO,
  UDMCustomerDAO,
  UCustomer,
  UFrmCreateOrEditOrderItem,
  System.Generics.Collections;

{$REGION 'Form Events'}

procedure TFrmCreateOrEditOrder.FormCreate(Sender: TObject);
begin
  Self.IDOrderEditing := 0;
end;

procedure TFrmCreateOrEditOrder.FormShow(Sender: TObject);
var
  QryCustomers: TFDQuery;
  Customer: TCustomer;
begin
  ClearCbbCustomers;

  TDMCustomerDAO.GetInstance.GetAll(True);

  QryCustomers := TDMCustomerDAO.GetInstance.qryCustomerGetAll;

  QryCustomers.First;

  while not QryCustomers.Eof do
  begin
    Customer := TCustomer.Create(
      QryCustomers.FieldByName('id').AsInteger,
      QryCustomers.FieldByName('name').AsString,
      QryCustomers.FieldByName('email').AsString,
      QryCustomers.FieldByName('phone').AsString
    );

    cbbListCustomers.Items.AddObject(Customer.Name, Customer);

    QryCustomers.Next;
  end;
end;

procedure TFrmCreateOrEditOrder.FormResize(Sender: TObject);
begin
  pnlButtons.Left := Round((Self.Width / 2) - (pnlButtons.Width / 2));
end;

procedure TFrmCreateOrEditOrder.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  I: Integer;
begin
  for I := 0 to lstbxOrderItemsList.Items.Count - 1 do
    lstbxOrderItemsList.Items.Objects[I].Free;

  lstbxOrderItemsList.Items.Clear;
end;

{$ENDREGION}

{$REGION 'Button Events'}

procedure TFrmCreateOrEditOrder.btnSaveClick(Sender: TObject);
var
  Order: TOrder;
  SelectedCustomer: TCustomer;
  I: Integer;
  Item: TOrderItem;
  OrderItems: TObjectList<TOrderItem>;
begin
  ValidateRequiredFields;

  SelectedCustomer := TCustomer(cbbListCustomers.Items.Objects[cbbListCustomers.ItemIndex]);

  OrderItems := TObjectList<TOrderItem>.Create;

  for I := 0 to lstbxOrderItemsList.Items.Count - 1 do
  begin
    Item := TOrderItem(lstbxOrderItemsList.Items.Objects[I]);

    OrderItems.Add(Item);
  end;

  Order := TOrder.Create(IDOrderEditing, SelectedCustomer, edtDate.Date, OrderItems);

  if Self.IDOrderEditing = 0 then
    TDMOrderDAO.GetInstance.Insert(Order)
  else
    TDMOrderDAO.GetInstance.Update(Order);

  //Refresh List
  TDMOrderDAO.GetInstance.qryOrderGetAll.Refresh;
  //Select this Order on the List
  TDMOrderDAO.GetInstance.qryOrderGetAll.Locate('ID', Order.ID, [loCaseInsensitive]);

  Self.Close;
end;

procedure TFrmCreateOrEditOrder.btnCancelClick(Sender: TObject);
begin
  ClearCbbCustomers;

  Self.Close;
end;

{$ENDREGION}

{$REGION 'Draws'}

procedure TFrmCreateOrEditOrder.cbbListCustomersDrawItem(Control: TWinControl;
  Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  Cbb: TRzComboBox;
  Customer: TCustomer;
  DisplayText: string;
begin
  Cbb := Control as TRzComboBox;

  // Set selection color
  if odSelected in State then
  begin
    Cbb.Canvas.Brush.Color := $00FCE8ED;
    Cbb.Canvas.Font.Color := clBlack;
  end
  else
  begin
    Cbb.Canvas.Brush.Color := clWindow;
    Cbb.Canvas.Font.Color := clBlack;
  end;

  Cbb.Canvas.FillRect(Rect);

  // Exit if index is invalid
  if (Index < 0) or (Index >= Cbb.Items.Count) then
    Exit;

  // Get customer object
  if Cbb.Items.Objects[Index] is TCustomer then
  begin
    Customer := TCustomer(Cbb.Items.Objects[Index]);
    DisplayText := Format('%d - %s', [Customer.ID, Customer.Name]);
  end
  else
    DisplayText := Cbb.Items[Index]; // Fallback, if there is no object

  Cbb.Canvas.TextOut(Rect.Left + 2, Rect.Top + 2, DisplayText);
end;

procedure TFrmCreateOrEditOrder.lstbxOrderItemsListDrawItem(
  Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  ListBox: TListBox;
  Item: TOrderItem;
begin
  ListBox := Control as TListBox;

  if (Index >= 0) and (Index < ListBox.Items.Count) then
  begin
    Item := TOrderItem(ListBox.Items.Objects[Index]);

    ListBox.Canvas.Font.Color := clBlack;

    // Highlight selected
    if odSelected in State then
      ListBox.Canvas.Brush.Color := $00FCE8ED
    else
      ListBox.Canvas.Brush.Color := clWindow;

    ListBox.Canvas.FillRect(Rect);

    //Column Product
    ListBox.Canvas.TextOut(
      hcOrderItems.Sections[0].Left + 4,
      Rect.Top + 4,
      Format('%s - %s', [Item.Product.Code, Item.Product.Name])
    );

    //Column Unit Price
    ListBox.Canvas.TextOut(
      hcOrderItems.Sections[1].Left + ((hcOrderItems.Sections[1].Width - ListBox.Canvas.TextWidth(Format('$ %.2f', [Item.UnitPrice]))) div 2),
      Rect.Top + 4,
      Format('$ %.2f', [Item.UnitPrice])
    );

    //Column Quantity
    ListBox.Canvas.TextOut(
      hcOrderItems.Sections[2].Left + ((hcOrderItems.Sections[2].Width - ListBox.Canvas.TextWidth(IntToStr(Item.Quantity))) div 2),
      Rect.Top + 4,
      IntToStr(Item.Quantity)
    );

    //Column Total Price
    ListBox.Canvas.TextOut(
      hcOrderItems.Sections[3].Left + ((hcOrderItems.Sections[3].Width - ListBox.Canvas.TextWidth(Format('$ %.2f', [Item.Quantity * Item.UnitPrice]))) div 2),
      Rect.Top + 4,
      Format('$ %.2f', [Item.Quantity * Item.UnitPrice])
    );
  end;
end;

procedure TFrmCreateOrEditOrder.hcOrderItemsSectionResize(
  HeaderControl: THeaderControl; Section: THeaderSection);
begin
  lstbxOrderItemsList.Invalidate;
end;

{$ENDREGION}

{$REGION 'Order Items Buttons'}

procedure TFrmCreateOrEditOrder.btnAddOrEditOrderItemClick(Sender: TObject);
var
  FrmCreateOrEditOrderItem: TFrmCreateOrEditOrderItem;
  Item: TOrderItem;
begin
  if (Sender = btnEditOrderItem) and (lstbxOrderItemsList.ItemIndex < 0) then
    Exit;

  FrmCreateOrEditOrderItem := TFrmCreateOrEditOrderItem.Create(Self);
  try
    if (Sender = btnEditOrderItem) then
      Item := (lstbxOrderItemsList.Items.Objects[lstbxOrderItemsList.ItemIndex] as TOrderItem)
    else
      Item := nil;

    if FrmCreateOrEditOrderItem.Execute(Item, IDOrderEditing) then
    begin
      if (Sender = btnEditOrderItem) then
        EditItemFromList(Item)
      else
        AddItemToList(Item);
    end;

    lstbxOrderItemsList.Invalidate;

  finally
    FrmCreateOrEditOrderItem.Free;
  end;
end;

procedure TFrmCreateOrEditOrder.btnDeleteOrderItemClick(Sender: TObject);
begin
  if lstbxOrderItemsList.ItemIndex >= 0 then
  begin
    TObject(lstbxOrderItemsList.Items.Objects[lstbxOrderItemsList.ItemIndex]).Free;
    lstbxOrderItemsList.Items.Delete(lstbxOrderItemsList.ItemIndex);
  end;
end;

{$ENDREGION}

{$REGION 'Control'}

procedure TFrmCreateOrEditOrder.EditOrder(Order: TOrder);
var
  I: Integer;
  CustomerItem: TCustomer;
  Item: TOrderItem;
begin
  Self.IDOrderEditing := Order.ID;

  Self.Caption := 'Editing Order #' + Order.ID.ToString + ' from ' + DateTimeToStr(Order.OrderDate);

  edtDate.Date  := Order.OrderDate;

  //Select Customer in the dropdown
  for I := 0 to cbbListCustomers.Items.Count - 1 do
  begin
    CustomerItem := TCustomer(cbbListCustomers.Items.Objects[I]);

    if Assigned(CustomerItem) and (CustomerItem.ID = Order.Customer.ID) then
    begin
      cbbListCustomers.ItemIndex := I;
      Break;
    end;
  end;

  //Load Order Items
  for Item in Order.Items do
    AddItemToList(Item);
end;

procedure TFrmCreateOrEditOrder.AddItemToList(Item: TOrderItem);
begin
  lstbxOrderItemsList.Items.AddObject(
      Format('Product: %s | Unit Price: %.2f | Qty: %d | Total Price: %.2f',
             [Item.Product.Code + ' - ' + Item.Product.Name,
              Item.UnitPrice,
              Item.Quantity,
              Item.Quantity * Item.UnitPrice]),
      Item
    );
end;

procedure TFrmCreateOrEditOrder.EditItemFromList(Item: TOrderItem);
begin
  with TOrderItem(lstbxOrderItemsList.Items.Objects[lstbxOrderItemsList.ItemIndex]) do
  begin
//    ID
//    OrderID
    Product   := Item.Product;
    Quantity  := Item.Quantity;
    UnitPrice := Item.UnitPrice;
//    GetTotal
  end;

  lstbxOrderItemsList.Items.Strings[lstbxOrderItemsList.ItemIndex] :=
    Format('Product: %s | Unit Price: %.2f | Qty: %d | Total Price: %.2f',
           [Item.Product.Code + ' - ' + Item.Product.Name,
            Item.UnitPrice,
            Item.Quantity,
            Item.Quantity * Item.UnitPrice]);
end;

procedure TFrmCreateOrEditOrder.ValidateRequiredFields();
begin
  if edtDate.Text = '' then
  begin
    edtDate.SetFocus;
    raise Exception.Create('Enter a valid date.');
  end;

  if cbbListCustomers.ItemIndex < 0 then
  begin
    cbbListCustomers.SetFocus;
    raise Exception.Create('You need to select a Customer for this Order.');
  end;

  if lstbxOrderItemsList.Count <= 0 then
  begin
    btnAddOrderItem.SetFocus;
    raise Exception.Create('There is no Items in this Order.');
  end;
end;

procedure TFrmCreateOrEditOrder.ClearCbbCustomers;
var
  I: Integer;
begin
  for I := 0 to cbbListCustomers.Items.Count - 1 do
    cbbListCustomers.Items.Objects[I].Free;

  cbbListCustomers.Items.Clear;
end;

{$ENDREGION}

end.
