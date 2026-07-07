object dmBudget: TdmBudget
  OldCreateOrder = False
  Left = 106
  Top = 196
  Height = 368
  Width = 626
  object dsBudget_Show_SaleVolume: TDataSource
    DataSet = spBudget_Show_SaleVolume
    Left = 81
    Top = 85
  end
  object spBudget_Show_SaleVolume: TStoredProc
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'dbo.Budget_Show_SaleVolume'
    Left = 81
    Top = 29
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@Year'
        ParamType = ptInput
      end>
  end
  object spBudget_Show_SaleMarkUp: TStoredProc
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'dbo.Budget_Show_SaleMarkUp'
    Left = 281
    Top = 37
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@Year'
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsBudget_Show_SaleMarkUp: TDataSource
    DataSet = spBudget_Show_SaleMarkUp
    Left = 281
    Top = 85
  end
  object spBudget_Show_SalePrimeCost: TStoredProc
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'dbo.Budget_Show_SalePrimeCost'
    Left = 449
    Top = 29
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@Year'
        ParamType = ptInput
      end>
  end
  object dsBudget_Show_SalePrimeCost: TDataSource
    DataSet = spBudget_Show_SalePrimeCost
    Left = 449
    Top = 85
  end
  object spBudget_Show_SalePercentMarkUp: TStoredProc
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'dbo.Budget_Show_SalePercentMarkUp'
    Left = 105
    Top = 149
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@Year'
        ParamType = ptInput
      end>
  end
  object dsBudget_Show_SalePercentMarkUp: TDataSource
    DataSet = spBudget_Show_SalePercentMarkUp
    Left = 105
    Top = 205
  end
end
