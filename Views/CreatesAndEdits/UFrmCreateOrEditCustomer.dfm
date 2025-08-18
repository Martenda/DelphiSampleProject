object FrmCreateOrEditCustomer: TFrmCreateOrEditCustomer
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'New Customer'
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
  object lblName: TLabel
    Left = 16
    Top = 16
    Width = 27
    Height = 13
    Caption = 'Name'
  end
  object lblEmail: TLabel
    Left = 16
    Top = 72
    Width = 28
    Height = 13
    Caption = 'E-mail'
  end
  object lblPhone: TLabel
    Left = 16
    Top = 128
    Width = 30
    Height = 13
    Caption = 'Phone'
  end
  object edtName: TEdit
    Left = 16
    Top = 35
    Width = 300
    Height = 21
    TabOrder = 0
  end
  object edtEmail: TEdit
    Left = 16
    Top = 91
    Width = 300
    Height = 21
    TabOrder = 1
  end
  object edtPhone: TEdit
    Left = 16
    Top = 147
    Width = 150
    Height = 21
    TabOrder = 2
  end
  object pnlButtons: TPanel
    Left = 271
    Top = 360
    Width = 158
    Height = 40
    Anchors = [akLeft, akBottom]
    BevelOuter = bvNone
    TabOrder = 3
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
end
