object FrmCreateOrEditOrder: TFrmCreateOrEditOrder
  Left = 0
  Top = 0
  ActiveControl = edtDate
  BorderStyle = bsNone
  Caption = 'New Order'
  ClientHeight = 696
  ClientWidth = 1029
  Color = 16574701
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnResize = FormResize
  OnShow = FormShow
  DesignSize = (
    1029
    696)
  PixelsPerInch = 96
  TextHeight = 13
  object lblDate: TLabel
    Left = 16
    Top = 16
    Width = 54
    Height = 13
    Caption = 'Order Date'
  end
  object lblCustomer: TLabel
    Left = 16
    Top = 72
    Width = 46
    Height = 13
    Caption = 'Customer'
  end
  object pnlButtons: TPanel
    Left = 435
    Top = 656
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
  object edtDate: TRzDateTimeEdit
    Left = 16
    Top = 35
    Width = 100
    Height = 21
    EditType = etDate
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object cbbListCustomers: TRzComboBox
    Left = 16
    Top = 91
    Width = 300
    Height = 26
    Style = csOwnerDrawFixed
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Tahoma'
    Font.Style = []
    ItemHeight = 20
    ParentFont = False
    TabOrder = 1
    OnDrawItem = cbbListCustomersDrawItem
  end
  object lstbxOrderItemsList: TListBox
    AlignWithMargins = True
    Left = 16
    Top = 197
    Width = 997
    Height = 453
    Style = lbOwnerDrawFixed
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 22
    TabOrder = 3
    OnDrawItem = lstbxOrderItemsListDrawItem
  end
  object pnlOrderItemsButtons: TPanel
    Left = 16
    Top = 147
    Width = 997
    Height = 25
    Anchors = [akLeft, akTop, akRight]
    BevelOuter = bvNone
    TabOrder = 2
    DesignSize = (
      997
      25)
    object lblItemsList: TLabel
      Left = 0
      Top = 12
      Width = 58
      Height = 13
      Caption = 'Order Items'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object btnAddOrderItem: TButton
      Left = 756
      Top = 0
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Add Item'
      TabOrder = 0
      OnClick = btnAddOrEditOrderItemClick
    end
    object btnEditOrderItem: TButton
      Left = 839
      Top = 0
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Edit Item'
      TabOrder = 1
      OnClick = btnAddOrEditOrderItemClick
    end
    object btnDeleteOrderItem: TButton
      Left = 922
      Top = 0
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Delete Item'
      TabOrder = 2
      OnClick = btnDeleteOrderItemClick
    end
  end
  object hcOrderItems: THeaderControl
    Left = 16
    Top = 180
    Width = 997
    Height = 17
    Align = alNone
    Anchors = [akLeft, akTop, akRight]
    Sections = <
      item
        Alignment = taCenter
        ImageIndex = -1
        Text = 'Product'
        Width = 255
      end
      item
        Alignment = taCenter
        ImageIndex = -1
        Text = 'Unit Price'
        Width = 150
      end
      item
        Alignment = taCenter
        ImageIndex = -1
        Text = 'Quantity'
        Width = 110
      end
      item
        Alignment = taCenter
        ImageIndex = -1
        Text = 'Total Price'
        Width = 150
      end>
    OnSectionResize = hcOrderItemsSectionResize
  end
end
