object FrmCreateOrEditProduct: TFrmCreateOrEditProduct
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'New Product'
  ClientHeight = 400
  ClientWidth = 700
  Color = 16574701
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnResize = FormResize
  DesignSize = (
    700
    400)
  PixelsPerInch = 96
  TextHeight = 13
  object lblCode: TLabel
    Left = 16
    Top = 16
    Width = 25
    Height = 13
    Caption = 'Code'
  end
  object lblName: TLabel
    Left = 16
    Top = 72
    Width = 27
    Height = 13
    Caption = 'Name'
  end
  object lblPrice: TLabel
    Left = 16
    Top = 128
    Width = 23
    Height = 13
    Caption = 'Price'
  end
  object lblStockQuantity: TLabel
    Left = 16
    Top = 184
    Width = 71
    Height = 13
    Caption = 'Stock Quantity'
  end
  object edtCode: TEdit
    Left = 16
    Top = 35
    Width = 150
    Height = 21
    TabOrder = 0
  end
  object edtName: TEdit
    Left = 16
    Top = 91
    Width = 300
    Height = 21
    TabOrder = 1
  end
  object pnlButtons: TPanel
    Left = 271
    Top = 360
    Width = 158
    Height = 40
    Anchors = [akLeft, akBottom]
    BevelOuter = bvNone
    TabOrder = 4
    object btnSave: TButton
      Left = 0
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 0
      OnClick = btnSaveClick
    end
    object btnCancel: TButton
      Left = 83
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Cancel'
      TabOrder = 1
      OnClick = btnCancelClick
    end
  end
  object edtPrice: TRzNumericEdit
    Left = 16
    Top = 147
    Width = 100
    Height = 21
    TabOrder = 2
    DisplayFormat = '$ ,0.00;-$ ,0.00'
  end
  object edtStockQuantity: TRzNumericEdit
    Left = 16
    Top = 203
    Width = 100
    Height = 21
    TabOrder = 3
    DisplayFormat = ',0;-,0'
  end
end
