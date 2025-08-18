unit UOrder;

interface

uses
  System.Generics.Collections,
  UOrderItem,
  UCustomer,
  System.SysUtils;

type
  TOrder = class
  private
    FID:        Integer;
    FCustomer:  TCustomer;
    FOrderDate: TDateTime;
    FItems:     TObjectList<TOrderItem>;
  public
    constructor Create; overload;
    constructor Create(AID: Integer; ACustomer: TCustomer;
      AOrderDate: TDateTime; OrderItems: TObjectList<TOrderItem>); overload;
    destructor Destroy; override;

    procedure AddItem(AItem: TOrderItem);
    procedure RemoveItem(AItem: TOrderItem);
    function GetTotal: Double;

    property ID:        Integer                 read FID        write FID;
    property Customer:  TCustomer               read FCustomer  write FCustomer;
    property OrderDate: TDateTime               read FOrderDate write FOrderDate;
    property Items:     TObjectList<TOrderItem> read FItems;
  end;

implementation

constructor TOrder.Create;
begin
  FID        := 0;
  FCustomer  := nil;
  FOrderDate := Now;
  FItems     := TObjectList<TOrderItem>.Create;
end;

constructor TOrder.Create(AID: Integer; ACustomer: TCustomer; AOrderDate: TDateTime; OrderItems: TObjectList<TOrderItem>);
begin
  FID        := AID;
  FCustomer  := ACustomer;
  FOrderDate := AOrderDate;
  FItems     := OrderItems; //TObjectList<TOrderItem>.Create;
end;

destructor TOrder.Destroy;
begin
  FCustomer.Free;
  FItems.Free;

  inherited;
end;

procedure TOrder.AddItem(AItem: TOrderItem);
begin
  FItems.Add(AItem);
end;

procedure TOrder.RemoveItem(AItem: TOrderItem);
begin
  FItems.Remove(AItem);
end;

function TOrder.GetTotal: Double;
var
  Item: TOrderItem;
begin
  Result := 0.0;

  for Item in FItems do
    Result := Result + Item.GetTotal;
end;

end.

