object FrmCreateOrEditOrderItem: TFrmCreateOrEditOrderItem
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Add or Edit Order Item'
  ClientHeight = 236
  ClientWidth = 364
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnResize = FormResize
  DesignSize = (
    364
    236)
  PixelsPerInch = 96
  TextHeight = 13
  object lblProduct: TLabel
    Left = 16
    Top = 16
    Width = 37
    Height = 13
    Caption = 'Product'
  end
  object lblUnitPrice: TLabel
    Left = 16
    Top = 133
    Width = 45
    Height = 13
    Caption = 'Unit Price'
  end
  object lblQuantity: TLabel
    Left = 132
    Top = 133
    Width = 42
    Height = 13
    Caption = 'Quantity'
  end
  object lblTotalPrice: TLabel
    Left = 248
    Top = 133
    Width = 50
    Height = 13
    Caption = 'Total Price'
  end
  object lblOriginalPrice: TLabel
    Left = 132
    Top = 77
    Width = 62
    Height = 13
    Caption = 'Original Price'
  end
  object lblStockQuantity: TLabel
    Left = 248
    Top = 77
    Width = 71
    Height = 13
    Caption = 'Stock Quantity'
  end
  object lblCode: TLabel
    Left = 16
    Top = 77
    Width = 25
    Height = 13
    Caption = 'Code'
  end
  object cbbListProducts: TRzComboBox
    Left = 16
    Top = 35
    Width = 332
    Height = 26
    Style = csOwnerDrawFixed
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ItemHeight = 20
    ParentFont = False
    TabOrder = 0
    OnChange = cbbListProductsChange
    OnDrawItem = cbbListProductsDrawItem
  end
  object pnlButtons: TPanel
    Left = 103
    Top = 196
    Width = 158
    Height = 40
    Anchors = [akLeft, akBottom]
    BevelOuter = bvNone
    TabOrder = 7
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
  object edtUnitPrice: TRzNumericEdit
    Left = 16
    Top = 152
    Width = 100
    Height = 21
    TabOrder = 4
    OnChange = edtUnitPriceOrQuantityChange
    DisplayFormat = '$ ,0.00;-$ ,0.00'
  end
  object edtQuantity: TRzNumericEdit
    Left = 132
    Top = 152
    Width = 100
    Height = 21
    TabOrder = 5
    OnChange = edtUnitPriceOrQuantityChange
    DisplayFormat = ',0;-,0'
  end
  object edtTotalPrice: TRzNumericEdit
    Left = 248
    Top = 152
    Width = 100
    Height = 21
    TabStop = False
    Color = clInfoBk
    ReadOnly = True
    TabOrder = 6
    DisplayFormat = '$ ,0.00;-$ ,0.00'
  end
  object edtOriginalPrice: TRzNumericEdit
    Left = 132
    Top = 96
    Width = 100
    Height = 21
    TabStop = False
    Color = clInfoBk
    ReadOnly = True
    TabOrder = 2
    DisplayFormat = '$ ,0.00;-$ ,0.00'
  end
  object edtStockQuantity: TRzNumericEdit
    Left = 248
    Top = 96
    Width = 100
    Height = 21
    TabStop = False
    Color = clInfoBk
    ReadOnly = True
    TabOrder = 3
    DisplayFormat = ',0;-,0'
  end
  object edtCode: TEdit
    Left = 16
    Top = 96
    Width = 100
    Height = 21
    TabStop = False
    Color = clInfoBk
    ReadOnly = True
    TabOrder = 1
  end
end
