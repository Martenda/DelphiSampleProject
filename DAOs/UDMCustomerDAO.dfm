object DMCustomerDAO: TDMCustomerDAO
  OldCreateOrder = False
  Height = 379
  Width = 525
  object qryCustomerGetAll: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'SELECT'
      '  *'
      ''
      'FROM customers'
      ''
      'ORDER BY id;')
    Left = 64
    Top = 16
  end
  object qryCustomerGetByID: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'SELECT'
      '  *'
      ''
      'FROM customers'
      ''
      'WHERE'
      '  id = :id;')
    Left = 64
    Top = 72
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCustomerInsert: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'INSERT INTO customers ('
      '  name,'
      '  email,'
      '  phone'
      ') VALUES ('
      '  :name,'
      '  :email,'
      '  :phone'
      ');')
    Left = 64
    Top = 128
    ParamData = <
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PHONE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCustomerUpdate: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'UPDATE'
      '  customers'
      ''
      'SET'
      '  name = :name,'
      '  email = :email,'
      '  phone = :phone'
      ''
      'WHERE'
      '  id = :id;')
    Left = 64
    Top = 184
    ParamData = <
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EMAIL'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PHONE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryCustomerDelete: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'DELETE FROM'
      '  customers'
      ''
      'WHERE'
      '  id = :id;')
    Left = 64
    Top = 240
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCustomers: TDataSource
    Left = 176
    Top = 16
  end
end
