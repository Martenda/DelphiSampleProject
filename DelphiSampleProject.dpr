program DelphiSampleProject;

uses
  Vcl.Forms,
  UDMMain in 'Controls\UDMMain.pas' {DMMain: TDataModule},
  UFrmMain in 'Views\UFrmMain.pas' {FrmMain},
  UCustomer in 'Models\UCustomer.pas',
  UProduct in 'Models\UProduct.pas',
  UOrderItem in 'Models\UOrderItem.pas',
  UOrder in 'Models\UOrder.pas',
  UDMCustomerDAO in 'DAOs\UDMCustomerDAO.pas' {DMCustomerDAO: TDataModule},
  UDMProductDAO in 'DAOs\UDMProductDAO.pas' {DMProductDAO: TDataModule},
  UDMOrderDAO in 'DAOs\UDMOrderDAO.pas' {DMOrderDAO: TDataModule},
  UDMOrderItemDAO in 'DAOs\UDMOrderItemDAO.pas' {DMOrderItemDAO: TDataModule},
  UConnection in 'Controls\UConnection.pas',
  UFrmFooter in 'Views\UFrmFooter.pas' {FrmFooter},
  UFrmHeader in 'Views\UFrmHeader.pas' {panel},
  UFrmListCustomers in 'Views\Lists\UFrmListCustomers.pas' {FrmListCustomers},
  UFrmCreateOrEditCustomer in 'Views\CreatesAndEdits\UFrmCreateOrEditCustomer.pas' {FrmCreateOrEditCustomer},
  UFrmListOrders in 'Views\Lists\UFrmListOrders.pas' {FrmListOrders},
  UFrmListProducts in 'Views\Lists\UFrmListProducts.pas' {FrmListProducts},
  UFrmCreateOrEditOrder in 'Views\CreatesAndEdits\UFrmCreateOrEditOrder.pas' {FrmCreateOrEditOrder},
  UFrmCreateOrEditProduct in 'Views\CreatesAndEdits\UFrmCreateOrEditProduct.pas' {FrmCreateOrEditProduct},
  UFrmCreateOrEditOrderItem in 'Views\CreatesAndEdits\UFrmCreateOrEditOrderItem.pas' {FrmCreateOrEditOrderItem},
  UFrmContactAndPortfolio in 'Views\UFrmContactAndPortfolio.pas' {FrmContactAndPortfolio};

{$R *.res}

begin
//  ReportMemoryLeaksOnShutdown := True;
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDMMain, DMMain);
  Application.Run;
end.
