object DMProductDAO: TDMProductDAO
  OldCreateOrder = False
  Height = 400
  Width = 529
  object qryProductGetAll: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'SELECT'
      '  *'
      ''
      'FROM products'
      ''
      'ORDER BY id;')
    Left = 64
    Top = 16
  end
  object qryProductGetByID: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'SELECT'
      '  *'
      ''
      'FROM products'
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
  object qryProductInsert: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'INSERT INTO products ('
      '  code,'
      '  name,'
      '  price,'
      '  stock_quantity'
      ') VALUES ('
      '  :code,'
      '  :name,'
      '  :price,'
      '  :stock_quantity'
      ');')
    Left = 64
    Top = 128
    ParamData = <
      item
        Name = 'CODE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRICE'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STOCK_QUANTITY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProductUpdate: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'UPDATE'
      '  products'
      ''
      'SET'
      '  code = :code,'
      '  name = :name,'
      '  price = :price,'
      '  stock_quantity = :stock_quantity'
      ''
      'WHERE'
      '  id = :id;')
    Left = 64
    Top = 184
    ParamData = <
      item
        Name = 'CODE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'NAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRICE'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STOCK_QUANTITY'
        DataType = ftInteger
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
  object qryProductDelete: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'DELETE FROM'
      '  products'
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
  object dsProducts: TDataSource
    Left = 176
    Top = 16
  end
end
