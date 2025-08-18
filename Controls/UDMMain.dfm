object DMMain: TDMMain
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 313
  Width = 542
  object DBConn: TFDConnection
    ConnectionName = 'dbConn'
    Params.Strings = (
      'User_Name=root'
      'Database=sample_project_db'
      'Password=root'
      'Server=localhost'
      'DriverID=MySQL')
    Left = 64
    Top = 128
  end
  object DBManager: TFDManager
    ConnectionDefFileAutoLoad = False
    WaitCursor = gcrDefault
    FormatOptions.AssignedValues = [fvMapRules]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <>
    Active = True
    Left = 64
    Top = 72
  end
  object iniMySQLConnectionIniFile: TRzRegIniFile
    Left = 64
    Top = 16
  end
end
