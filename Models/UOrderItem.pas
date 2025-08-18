unit UOrderItem;

interface

uses
  UProduct;

type
  TOrderItem = class
  private
    FID:        Integer;
    FOrderID:   Integer;
    FProduct:   TProduct;
    FQuantity:  Integer;
    FUnitPrice: Double;
  public
    constructor Create; overload;
    constructor Create(AID, AOrderID: Integer; AProduct: TProduct; AQuantity: Integer; AUnitPrice: Double); overload;
    destructor Destroy; override;

    property ID:        Integer  read FID        write FID;
    property OrderID:   Integer  read FOrderID   write FOrderID;
    property Product:   TProduct read FProduct   write FProduct;
    property Quantity:  Integer  read FQuantity  write FQuantity;
    property UnitPrice: Double   read FUnitPrice write FUnitPrice;
    function GetTotal:  Double;
  end;

implementation

constructor TOrderItem.Create;
begin
  FID        := 0;
  FOrderID   := 0;
  FProduct   := nil;
  FQuantity  := 0;
  FUnitPrice := 0.0;
end;

constructor TOrderItem.Create(AID, AOrderID: Integer; AProduct: TProduct; AQuantity: Integer; AUnitPrice: Double);
begin
  FID        := AID;
  FOrderID   := AOrderID;
  FProduct   := AProduct;
  FQuantity  := AQuantity;
  FUnitPrice := AUnitPrice;
end;

destructor TOrderItem.Destroy;
begin
  FProduct.Free;

  inherited;
end;

function TOrderItem.GetTotal: Double;
begin
  Result := FQuantity * FUnitPrice;
end;

end.

