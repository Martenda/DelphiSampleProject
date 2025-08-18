object FrmMain: TFrmMain
  Left = 0
  Top = 0
  Caption = 'Delphi Sample Project'
  ClientHeight = 661
  ClientWidth = 1184
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object pnlBackgroundImg: TPanel
    Left = 0
    Top = 0
    Width = 1184
    Height = 661
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Your Brand Here'
    Color = clWhite
    ParentBackground = False
    TabOrder = 0
    object imgBackgroundImg: TImage
      Left = 0
      Top = 0
      Width = 1184
      Height = 661
      Align = alClient
      Center = True
      ExplicitLeft = 10
      ExplicitTop = 57
      ExplicitWidth = 979
      ExplicitHeight = 277
    end
  end
  object pgcPageControlMain: TRzPageControl
    Left = 0
    Top = 0
    Width = 1184
    Height = 661
    Hint = ''
    Align = alClient
    AllowTabDragging = True
    BoldCurrentTab = True
    ShowCloseButton = True
    ShowCloseButtonOnActiveTab = True
    ShowMenuButton = True
    SortTabMenu = False
    ShowFocusRect = False
    SoftCorners = True
    TabHeight = 23
    TabOrder = 1
    TextColors.Selected = 8404992
    FixedDimension = 23
  end
  object tbfTabFormsMain: TTabForms
    PageControl = pgcPageControlMain
    Left = 56
    Top = 24
  end
  object Styles: TcxStyleRepository
    Left = 56
    Top = 80
    PixelsPerInch = 96
    object StyleAL_Background: TcxStyle
      AssignedValues = [svColor]
      Color = 16382457
    end
    object StyleAL_Content: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      TextColor = clBlack
    end
    object StyleAL_Title: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 13118896
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      TextColor = clWhite
    end
    object StyleAL_Selection: TcxStyle
      AssignedValues = [svColor, svTextColor]
      Color = 16574701
      TextColor = clNone
    end
    object cxStyle_Blue: TcxStyle
      AssignedValues = [svTextColor]
      TextColor = clBlue
    end
    object cxStyle_Grey: TcxStyle
      AssignedValues = [svTextColor]
      TextColor = clGray
    end
    object StyleAL_InativeSelection: TcxStyle
      AssignedValues = [svColor]
      Color = 16574701
    end
    object cxStyle_Bold: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clDefault
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
    end
    object StyleAL_Indicator: TcxStyle
      AssignedValues = [svColor]
      Color = 13118896
    end
    object StyleAL_Odd: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 16382457
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      TextColor = clBlack
    end
    object cxStyle_Header_Red: TcxStyle
      AssignedValues = [svColor]
      Color = clRed
    end
    object cxStyle_Red: TcxStyle
      AssignedValues = [svTextColor]
      TextColor = clRed
    end
    object cxStyle_Purple: TcxStyle
      AssignedValues = [svTextColor]
      TextColor = clPurple
    end
    object StyleAL_BandTitle: TcxStyle
      AssignedValues = [svColor, svFont, svTextColor]
      Color = 8930304
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnHighlight
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      TextColor = clWhite
    end
    object StyleAL: TcxGridTableViewStyleSheet
      Styles.Background = StyleAL_Background
      Styles.Content = StyleAL_Content
      Styles.ContentOdd = StyleAL_Odd
      Styles.Header = StyleAL_Title
      Styles.Inactive = StyleAL_InativeSelection
      Styles.Indicator = StyleAL_Indicator
      Styles.Selection = StyleAL_Selection
      BuiltIn = True
    end
    object StyleALBand: TcxGridBandedTableViewStyleSheet
      Styles.Background = StyleAL_Background
      Styles.Content = StyleAL_Content
      Styles.ContentOdd = StyleAL_Odd
      Styles.Header = StyleAL_Title
      Styles.Inactive = StyleAL_InativeSelection
      Styles.Indicator = StyleAL_Indicator
      Styles.Selection = StyleAL_Selection
      BuiltIn = True
    end
  end
  object damCustomizedDialogs: TDam
    DamPadrao = True
    NomeUnit = 'damDialogMessages'
    Left = 56
    Top = 136
    object _ConfirmDelete: TDamMsg
      Icone = diPerg
      Mensagem = 'Are you sure you want to delete this [P0]?'
      Botoes = dbSimNao
      Dam = damCustomizedDialogs
    end
  end
end
