object FrmFooter: TFrmFooter
  Left = 0
  Top = 0
  BorderStyle = bsNone
  Caption = 'FrmFooter'
  ClientHeight = 180
  ClientWidth = 700
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object stbFooter: TRzStatusBar
    Left = 0
    Top = 156
    Width = 700
    Height = 24
    AutoStyle = False
    SimpleFrameStyle = fsNone
    BorderInner = fsNone
    BorderOuter = fsNone
    BorderSides = [sdLeft, sdTop, sdRight, sdBottom]
    BorderWidth = 0
    TabOrder = 0
    VisualStyle = vsGradient
    object fldDateTime: TRzClockStatus
      Left = 573
      Top = 0
      Width = 127
      Height = 24
      FrameStyle = fsStatus
      Align = alRight
      Alignment = taCenter
      BlinkIntervalOff = 250
      BlinkIntervalOn = 250
      ExplicitLeft = 912
    end
    object fldVersion: TRzVersionInfoStatus
      Left = 459
      Top = 0
      Width = 114
      Height = 24
      Align = alRight
      Visible = False
      FieldLabel = 'Version:'
      FieldLabelColor = 9539985
      AutoSize = True
      BlinkIntervalOff = 250
      BlinkIntervalOn = 250
      Field = vifFileVersion
      ExplicitLeft = 1641
    end
    object IcoCS: TImage
      Left = 0
      Top = 0
      Width = 25
      Height = 24
      Align = alLeft
      Center = True
      Picture.Data = {
        07544269746D617036030000424D360300000000000036000000280000001000
        0000100000000100180000000000000300000000000000000000000000000000
        0000FF00FFFF00FFFF00FFDCDCDCCDCDCDCBCBCBCBCBCBCBCBCBCBCBCBCBCBCB
        CBCBCBCDCDCDDCDCDCFF00FFFF00FFFF00FFFF00FFFF00FFACACAC6A6A6A3C3C
        3C3535353334343333333333333434343535353C3C3C6A6A6AACACACFF00FFFF
        00FFFF00FF898A8A3E3E3D585556706E6D8B8987989592A5A2A0A19E9D969291
        8B888772706F5A59583F3E3E898989FF00FFFF00FF39393962605F6F6C6B7977
        75858381918E8C9D9A989A97968F8C8B8582817C797873706F686464393939FF
        00FFFF00FF38383862605F6C696876747282807E8E8B899B98959794938C8988
        827F7E797675706D6C696665373838FF00FFFF00FF373737605E5D686564716F
        6D7D7B798A86849F9D9A93908E8884837D7A797571706D6968676462373737FF
        00FFFF00FF3636366462609E9C9CC7C6C6E1E2E2DFDFDFDDDEDEDDDEDEDFDFE0
        E1E2E2C8C7C79F9E9E6B6768353636FF00FFFF00FF727272D4D4D49A99997A79
        7A6968676F6D6D7674737373716E6D6C6968697B7B799A999AD4D5D4727272FF
        00FFFF00FF6D6D6D3A3938514E4D676564807D7B918D8B9D9A989996958E8B8A
        7F7E7B6B6867545151403D3D6D6D6DFF00FFFF00FF3839396361606D6A687775
        7383817E8F8C8A9B98969794938C8988827F7E7A7776716E6D6A6665383838FF
        00FFFF00FF373838605E5D686564716F6D7D7B798A86849E9D9A938F8E878483
        7D7A797471706D6968676463373737FF00FFFF00FF35353563605F9C9A9AC4C3
        C4DFDFE0DDDDDDDCDCDDDCDDDDDDDDDEDFDFE0C5C4C59E9C9C6A6666353535FF
        00FFFF00FF333333D7D6D6B2B2B1999897898786898786898685898686898786
        898786999897B2B1B0D7D6D6333333FF00FFFF00FF3535358A86838985838683
        80858280858280858280858280858280858280868380898583898683353535FF
        00FFFF00FFA5A5A5424141706F6E8D8B8AA4A19FA3A09EA3A09EA3A09EA3A09E
        A4A19F8D8B8A706F6E424141A5A5A5FF00FFFF00FFFF00FFD5D5D57A7A7A3A3B
        3B3333343333333333333333333333333333343A3B3B7A7A7AD5D5D5FF00FFFF
        00FF}
      Transparent = True
      Visible = False
      ExplicitHeight = 23
    end
    object fldDatabase: TRzFieldStatus
      Left = 25
      Top = 0
      Width = 130
      Height = 24
      FrameStyle = fsStatus
      Align = alLeft
      FieldLabel = 'MySQL Database:'
      FieldLabelColor = 9539985
      AutoSize = True
      BlinkIntervalOff = 250
      BlinkIntervalOn = 250
      Caption = ''
    end
    object fldVersionInfo: TRzFieldStatus
      Left = 494
      Top = 0
      Width = 79
      Height = 24
      FrameStyle = fsStatus
      Align = alRight
      FieldLabel = 'Version:'
      FieldLabelColor = 9539985
      AutoSize = True
      BlinkIntervalOff = 250
      BlinkIntervalOn = 250
      Caption = '1.0.0'
      ExplicitLeft = 488
    end
  end
end
