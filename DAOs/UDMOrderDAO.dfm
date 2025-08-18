object DMOrderDAO: TDMOrderDAO
  OldCreateOrder = False
  Height = 405
  Width = 558
  object qryOrderGetAll: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'SELECT'
      '  ord.id,'
      '  ord.order_date,'
      '  cus.id as customer_id,'
      '  cus.name,'
      '  cus.email,'
      '  cus.phone,'
      '  COUNT(its.quantity) AS total_items,'
      '  SUM(its.quantity * its.unit_price) AS total_order_value'
      ''
      'FROM orders ord'
      ''
      'INNER JOIN customers cus ON ord.customer_id = cus.id'
      'LEFT JOIN order_items its ON ord.id = its.order_id'
      ''
      'GROUP BY'
      '  ord.id,'
      '  ord.order_date,'
      '  cus.id,'
      '  cus.name,'
      '  cus.email,'
      '  cus.phone'
      ''
      'ORDER BY ord.id')
    Left = 64
    Top = 16
  end
  object qryOrderGetByID: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'SELECT'
      '  ord.id,'
      '  ord.order_date,'
      '  cus.id as customer_id,'
      '  cus.name,'
      '  cus.email,'
      '  cus.phone,'
      '  SUM(its.quantity) AS total_products,'
      '  SUM(its.quantity * its.unit_price) AS total_order_value'
      ''
      'FROM orders ord'
      ''
      'INNER JOIN customers cus ON ord.customer_id = cus.id'
      'INNER JOIN order_items its ON ord.id = its.order_id'
      ''
      'WHERE'
      '  ord.id = :id'
      ''
      'GROUP BY'
      '  ord.id,'
      '  ord.order_date,'
      '  cus.id,'
      '  cus.name,'
      '  cus.email,'
      '  cus.phone;'
      '')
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
  object qryOrderInsert: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'INSERT INTO orders ('
      '  customer_id,'
      '  order_date'
      ') VALUES ('
      '  :customer_id,'
      '  :order_date'
      ');')
    Left = 64
    Top = 128
    ParamData = <
      item
        Name = 'CUSTOMER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORDER_DATE'
        DataType = ftDate
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryOrderUpdate: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'UPDATE'
      '  orders'
      ''
      'SET'
      '  customer_id = :customer_id,'
      '  order_date = :order_date'
      ''
      'WHERE'
      '  id=:id;')
    Left = 64
    Top = 184
    ParamData = <
      item
        Name = 'CUSTOMER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ORDER_DATE'
        DataType = ftDate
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
  object qryOrderDelete: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'DELETE FROM'
      '  orders'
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
  object dsOrders: TDataSource
    Left = 176
    Top = 16
  end
end
