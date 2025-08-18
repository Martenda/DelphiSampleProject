unit UProduct;

interface

type
  TProduct = class
  private
    FID:            Integer;
    FCode:          string;
    FName:          string;
    FPrice:         Double;
    FStockQuantity: Integer;
  public
    constructor Create; overload;
    constructor Create(AID: Integer; ACode, AName: string; APrice: Double; AStockQuantity: Integer); overload;

    property ID:            Integer read FID            write FID;
    property Code:          string  read FCode          write FCode;
    property Name:          string  read FName          write FName;
    property Price:         Double  read FPrice         write FPrice;
    property StockQuantity: Integer read FStockQuantity write FStockQuantity;
  end;

implementation

constructor TProduct.Create;
begin
  FID            := 0;
  FCode          := '';
  FName          := '';
  FPrice         := 0.0;
  FStockQuantity := 0;
end;

constructor TProduct.Create(AID: Integer; ACode, AName: string; APrice: Double; AStockQuantity: Integer);
begin
  FID            := AID;
  FCode          := ACode;
  FName          := AName;
  FPrice         := APrice;
  FStockQuantity := AStockQuantity;
end;

end.

