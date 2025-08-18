object DMOrderItemDAO: TDMOrderItemDAO
  OldCreateOrder = False
  Height = 429
  Width = 675
  object qryOrderItemGetByOrder: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'SELECT'
      '  ord_it.id,'
      '  pro.id AS product_id,'
      '  pro.code AS product_code,'
      '  pro.name AS product_name,'
      '  pro.price AS product_price,'
      '  pro.stock_quantity AS product_stock_quantity,'
      '  ord_it.unit_price,'
      '  ord_it.quantity,'
      '  (ord_it.unit_price * ord_it.quantity) AS total_item_price'
      ''
      'FROM order_items ord_it'
      ''
      'INNER JOIN products pro ON ord_it.product_id = pro.id'
      ''
      'WHERE'
      '  ord_it.order_id = :order_id;')
    Left = 64
    Top = 16
    ParamData = <
      item
        Name = 'ORDER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryOrderItemInsert: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'INSERT INTO order_items ('
      '  order_id,'
      '  product_id,'
      '  quantity,'
      '  unit_price'
      ') VALUES ('
      '  :order_id,'
      '  :product_id,'
      '  :quantity,'
      '  :unit_price'
      ');')
    Left = 64
    Top = 72
    ParamData = <
      item
        Name = 'ORDER_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCT_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'QUANTITY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'UNIT_PRICE'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryOrderItemDeleteAllByOrder: TFDQuery
    Connection = DMMain.DBConn
    SQL.Strings = (
      'DELETE FROM'
      '  order_items'
      ''
      'WHERE'
      '  order_id = :order_id;')
    Left = 64
    Top = 128
    ParamData = <
      item
        Name = 'ORDER_ID'
        ParamType = ptInput
      end>
  end
  object dsOrderItems: TDataSource
    Left = 176
    Top = 16
  end
end
