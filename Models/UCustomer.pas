unit UCustomer;

interface

type
  TCustomer = class
  private
    FID:    Integer;
    FName:  string;
    FEmail: string;
    FPhone: string;
  public
    constructor Create; overload;
    constructor Create(AID: Integer; AName, AEmail, APhone: string); overload;

    property ID:    Integer read FID    write FID;
    property Name:  string  read FName  write FName;
    property Email: string  read FEmail write FEmail;
    property Phone: string  read FPhone write FPhone;
  end;

implementation

constructor TCustomer.Create;
begin
  FID    := 0;
  FName  := '';
  FEmail := '';
  FPhone := '';
end;

constructor TCustomer.Create(AID: Integer; AName, AEmail, APhone: string);
begin
  FID    := AID;
  FName  := AName;
  FEmail := AEmail;
  FPhone := APhone;
end;

end.

