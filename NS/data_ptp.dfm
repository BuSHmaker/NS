object DataProject_ptp: TDataProject_ptp
  OldCreateOrder = False
  Left = 845
  Top = 34
  Height = 542
  Width = 752
  object quTPMatrix: TRxQuery
    CachedUpdates = True
    BeforePost = quTPMatrixBeforePost
    BeforeDelete = quTPMatrixBeforeDelete
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      
        'SELECT TPMatrixNo, MonthNo, YearNo, PlanCategoryNo ,TPMonth.TPMo' +
        'nthName'
      
        'FROM TPMatrix join TPMonth on TPMonth.TPMonthNo=TPMatrix.MonthNo' +
        ' '
      'WHERE %_Where'
      'ORDER BY %_OrderBy')
    UpdateObject = upTPMatrix
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'TPMatrix.YearNo, TPMatrix.MonthNo'
      end>
    Left = 48
    Top = 32
    object quTPMatrixTPMatrixNo: TSmallintField
      FieldName = 'TPMatrixNo'
      Origin = 'BASE.TPMatrix.TPMatrixNo'
    end
    object quTPMatrixMonthNo: TSmallintField
      FieldName = 'MonthNo'
      Origin = 'TPMatrix.MonthNo, TPMatrix.YearNo,TPMatrix.PlanCategoryNo '
    end
    object quTPMatrixYearNo: TSmallintField
      FieldName = 'YearNo'
      Origin = 'TPMatrix.YearNo,TPMatrix.MonthNo, TPMatrix.PlanCategoryNo'
    end
    object quTPMatrixPlanCategoryNo: TSmallintField
      FieldName = 'PlanCategoryNo'
      Origin = 'TPMatrix.PlanCategoryNo,TPMatrix.YearNo,TPMatrix.MonthNo'
    end
    object quTPMatrixTPMonthName: TStringField
      FieldName = 'TPMonthName'
      Origin = 'TPMatrix.MonthNo, TPMatrix.YearNo,TPMatrix.PlanCategoryNo '
      FixedChar = True
    end
    object quTPMatrixPlanCategoryLC: TStringField
      FieldKind = fkLookup
      FieldName = 'PlanCategoryLC'
      LookupDataSet = DataProject.quPlanCategory
      LookupKeyFields = 'PlanCategoryNo'
      LookupResultField = 'PlanCategoryName'
      KeyFields = 'PlanCategoryNo'
      Origin = 'TPMatrix.PlanCategoryNo,TPMatrix.YearNo,TPMatrix.MonthNo'
      Size = 50
      Lookup = True
    end
    object quTPMatrixMonthLC: TStringField
      FieldKind = fkLookup
      FieldName = 'MonthLC'
      LookupDataSet = quMonth
      LookupKeyFields = 'TPMonthNo'
      LookupResultField = 'TPMonthName'
      KeyFields = 'MonthNo'
      Lookup = True
    end
  end
  object dsTPMatrix: TDataSource
    DataSet = quTPMatrix
    Left = 48
    Top = 88
  end
  object upTPMatrix: TUpdateSQL
    ModifySQL.Strings = (
      'update TPMatrix'
      'set'
      '  TPMatrixNo = :TPMatrixNo,'
      '  MonthNo = :MonthNo,'
      '  YearNo = :YearNo,'
      '  PlanCategoryNo = :PlanCategoryNo'
      'where'
      '  TPMatrixNo = :OLD_TPMatrixNo')
    InsertSQL.Strings = (
      'insert into TPMatrix'
      '  (TPMatrixNo, MonthNo, YearNo, PlanCategoryNo)'
      'values'
      '  (:TPMatrixNo, :MonthNo, :YearNo, :PlanCategoryNo)')
    DeleteSQL.Strings = (
      'delete from TPMatrix'
      'where'
      '  TPMatrixNo = :OLD_TPMatrixNo')
    Left = 48
    Top = 144
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    SessionName = 'Default'
    Left = 439
    Top = 25
  end
  object quTPMatrixDetail: TRxQuery
    CachedUpdates = True
    BeforePost = quTPMatrixDetailBeforePost
    BeforeDelete = quTPMatrixDetailBeforeDelete
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT md.TPMatrixNo, md.Number, md.TovarNo, md.PlanCount ,'
      ' t.NameTovar, c.CompanyName'
      'FROM TPMatrixDetail md '
      'join Tovar t on t.tovarNo = md.TovarNo'
      'join Company c on t.CompanyNo = c.CompanyNo'
      'WHERE %_Where'
      'ORDER BY %_OrderBy')
    UpdateObject = upTPMatrixDetail
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'md.Number'
      end>
    Left = 184
    Top = 24
    object quTPMatrixDetailTPMatrixNo: TSmallintField
      FieldName = 'TPMatrixNo'
      Origin = 'BASE.TPMatrixDetail.TPMatrixNo'
    end
    object quTPMatrixDetailNumber: TSmallintField
      FieldName = 'Number'
      Origin = 'md.Number'
    end
    object quTPMatrixDetailPlanCount: TBCDField
      FieldName = 'PlanCount'
      Origin = 'BASE.TPMatrixDetail.PlanCount'
      Precision = 12
      Size = 3
    end
    object quTPMatrixDetailNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = ' t.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTPMatrixDetailCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'c.CompanyName'
      FixedChar = True
    end
    object quTPMatrixDetailTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
  end
  object dsTPMatrixDetail: TDataSource
    DataSet = quTPMatrixDetail
    Left = 184
    Top = 88
  end
  object upTPMatrixDetail: TUpdateSQL
    ModifySQL.Strings = (
      'update TPMatrixDetail'
      'set'
      '  TPMatrixNo = :TPMatrixNo,'
      '  Number = :Number,'
      '  TovarNo = :TovarNo,'
      '  PlanCount = :PlanCount'
      'where'
      '  TPMatrixNo = :OLD_TPMatrixNo and'
      '  Number = :OLD_Number')
    InsertSQL.Strings = (
      'insert into TPMatrixDetail'
      '  (TPMatrixNo, Number, TovarNo, PlanCount)'
      'values'
      '  (:TPMatrixNo, :Number, :TovarNo, :PlanCount)')
    DeleteSQL.Strings = (
      'delete from TPMatrixDetail'
      'where'
      '  TPMatrixNo = :OLD_TPMatrixNo and'
      '  Number = :OLD_Number')
    Left = 184
    Top = 144
  end
  object quTPReCulcKoef: TRxQuery
    CachedUpdates = True
    BeforePost = quTPReCulcKoefBeforePost
    BeforeDelete = quTPReCulcKoefBeforeDelete
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT TPReCulcKoefNo, MonthNo, YearNo ,TPMonth.TPMonthName'
      
        'FROM TPReCulcKoef join TPMonth on TPMonth.TPMonthNo=TPReCulcKoef' +
        '.MonthNo '
      'WHERE %_Where'
      'ORDER BY %_OrderBy')
    UpdateObject = upTPReCulcKoef
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'YearNo, MonthNo'
      end>
    Left = 48
    Top = 208
    object quTPReCulcKoefTPReCulcKoefNo: TSmallintField
      FieldName = 'TPReCulcKoefNo'
      Origin = 'BASE.TPReCulcKoef.TPReCulcKoefNo'
    end
    object quTPReCulcKoefMonthNo: TSmallintField
      FieldName = 'MonthNo'
      Origin = 'BASE.TPReCulcKoef.MonthNo'
    end
    object quTPReCulcKoefYearNo: TSmallintField
      FieldName = 'YearNo'
      Origin = 'BASE.TPReCulcKoef.YearNo'
    end
    object quTPReCulcKoefTPMonthName: TStringField
      FieldName = 'TPMonthName'
      Origin = 'BASE.TPMonth.TPMonthName'
      FixedChar = True
    end
    object quTPReCulcKoefMonthLC: TStringField
      FieldKind = fkLookup
      FieldName = 'MonthLC'
      LookupDataSet = quMonth
      LookupKeyFields = 'TPMonthNo'
      LookupResultField = 'TPMonthName'
      KeyFields = 'MonthNo'
      Lookup = True
    end
  end
  object dsTPReCulcKoef: TDataSource
    DataSet = quTPReCulcKoef
    Left = 48
    Top = 272
  end
  object upTPReCulcKoef: TUpdateSQL
    ModifySQL.Strings = (
      'update TPReCulcKoef'
      'set'
      '  TPReCulcKoefNo = :TPReCulcKoefNo,'
      '  MonthNo = :MonthNo,'
      '  YearNo = :YearNo'
      'where'
      '  TPReCulcKoefNo = :OLD_TPReCulcKoefNo')
    InsertSQL.Strings = (
      'insert into TPReCulcKoef'
      '  (TPReCulcKoefNo, MonthNo, YearNo)'
      'values'
      '  (:TPReCulcKoefNo, :MonthNo, :YearNo)')
    DeleteSQL.Strings = (
      'delete from TPReCulcKoef'
      'where'
      '  TPReCulcKoefNo = :OLD_TPReCulcKoefNo')
    Left = 48
    Top = 328
  end
  object quTPReCulcKoefDetail: TRxQuery
    CachedUpdates = True
    BeforePost = quTPReCulcKoefDetailBeforePost
    BeforeDelete = quTPReCulcKoefDetailBeforeDelete
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      
        'SELECT rckd.TPReCulcKoefNo, rckd.Number, rckd.TovarNo, rckd.ReCu' +
        'lcKoef ,'
      ' t.NameTovar, c.CompanyName'
      'FROM TPReCulcKoefDetail rckd'
      'join Tovar t on t.tovarNo = rckd.TovarNo'
      'join Company c on t.CompanyNo = c.CompanyNo'
      'WHERE %_Where'
      'ORDER BY %_OrderBy')
    UpdateObject = upTPReCulcKoefDetail
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'Number'
      end>
    Left = 184
    Top = 208
    object quTPReCulcKoefDetailTPReCulcKoefNo: TSmallintField
      FieldName = 'TPReCulcKoefNo'
      Origin = 'BASE.TPReCulcKoefDetail.TPReCulcKoefNo'
    end
    object quTPReCulcKoefDetailNumber: TSmallintField
      FieldName = 'Number'
      Origin = 'rckd.Number'
    end
    object quTPReCulcKoefDetailReCulcKoef: TBCDField
      FieldName = 'ReCulcKoef'
      Origin = 'BASE.TPReCulcKoefDetail.ReCulcKoef'
      Precision = 12
      Size = 3
    end
    object quTPReCulcKoefDetailNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = ' t.NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTPReCulcKoefDetailCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'c.CompanyName'
      FixedChar = True
    end
    object quTPReCulcKoefDetailTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
  end
  object dsTPReCulcKoefDetail: TDataSource
    DataSet = quTPReCulcKoefDetail
    Left = 184
    Top = 272
  end
  object upTPReCulcKoefDetail: TUpdateSQL
    ModifySQL.Strings = (
      'update TPReCulcKoefDetail'
      'set'
      '  TPReCulcKoefNo = :TPReCulcKoefNo,'
      '  Number = :Number,'
      '  TovarNo = :TovarNo,'
      '  ReCulcKoef = :ReCulcKoef'
      'where'
      '  TPReCulcKoefNo = :OLD_TPReCulcKoefNo and'
      '  Number = :OLD_Number')
    InsertSQL.Strings = (
      'insert into TPReCulcKoefDetail'
      '  (TPReCulcKoefNo, Number, TovarNo, ReCulcKoef)'
      'values'
      '  (:TPReCulcKoefNo, :Number, :TovarNo, :ReCulcKoef)')
    DeleteSQL.Strings = (
      'delete from TPReCulcKoefDetail'
      'where'
      '  TPReCulcKoefNo = :OLD_TPReCulcKoefNo and'
      '  Number = :OLD_Number')
    Left = 184
    Top = 328
  end
  object quMonth: TQuery
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT TPMonthNo, TPMonthName FROM TPMonth')
    Left = 327
    Top = 25
    object quMonthTPMonthNo: TSmallintField
      FieldName = 'TPMonthNo'
      Origin = 'BASE.TPMonth.TPMonthNo'
    end
    object quMonthTPMonthName: TStringField
      FieldName = 'TPMonthName'
      Origin = 'BASE.TPMonth.TPMonthName'
    end
  end
  object spFillTovarToTPReCulcKoef: TStoredProc
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'dbo.FillTovarToTPReCulcKoef'
    Left = 360
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@TPReCulcKoefNo'
        ParamType = ptInput
        Value = 0
      end>
  end
  object spFillCompanyToTPReCulcKoef: TStoredProc
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'dbo.FillCompanyToTPReCulcKoef'
    Left = 352
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@TPReCulcKoefNo'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@CompanyNo'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftFloat
        Name = '@Koef'
        ParamType = ptInput
        Value = 0.000000000000000000
      end>
  end
  object quTPPlan: TRxQuery
    CachedUpdates = True
    BeforePost = quTPPlanBeforePost
    BeforeDelete = quTPPlanBeforeDelete
    OnNewRecord = quTPPlanNewRecord
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT p.TPPlanNo, p.MonthNo, p.YearNo, p.PrevBeginData, '
      
        'p.PrevEndData, p.VidRashNakl ,m.TPMonthName, dbo.GetVidNaklR(p.V' +
        'idRashNakl) VidRashNaklList'
      'FROM TPPlan p join TPMonth m on m.TPMonthNo=p.MonthNo '
      'WHERE %_Where'
      'ORDER BY %_OrderBy')
    UpdateObject = upTPPlan
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'p.YearNo desc, p.MonthNo desc'
      end>
    Left = 344
    Top = 216
    object quTPPlanTPPlanNo: TSmallintField
      FieldName = 'TPPlanNo'
      Origin = 'p.TPPlanNo'
    end
    object quTPPlanMonthNo: TSmallintField
      FieldName = 'MonthNo'
      Origin = 'p.MonthNo'
    end
    object quTPPlanYearNo: TSmallintField
      FieldName = 'YearNo'
      Origin = 'p.YearNo'
    end
    object quTPPlanPrevBeginData: TDateTimeField
      FieldName = 'PrevBeginData'
      Origin = 'p.PrevBeginData'
    end
    object quTPPlanPrevEndData: TDateTimeField
      FieldName = 'PrevEndData'
      Origin = 'p.PrevEndData'
    end
    object quTPPlanTPMonthName: TStringField
      FieldName = 'TPMonthName'
      Origin = 'p.TPMonthName'
      FixedChar = True
    end
    object quTPPlanMonthLC: TStringField
      FieldKind = fkLookup
      FieldName = 'MonthLC'
      LookupDataSet = quMonth
      LookupKeyFields = 'TPMonthNo'
      LookupResultField = 'TPMonthName'
      KeyFields = 'MonthNo'
      Lookup = True
    end
    object quTPPlanVidRashNakl: TStringField
      FieldName = 'VidRashNakl'
      FixedChar = True
      Size = 255
    end
    object quTPPlanVidRashNaklList: TStringField
      FieldName = 'VidRashNaklList'
      FixedChar = True
      Size = 255
    end
  end
  object dsTPPlan: TDataSource
    DataSet = quTPPlan
    Left = 344
    Top = 272
  end
  object upTPPlan: TUpdateSQL
    ModifySQL.Strings = (
      'update TPPlan'
      'set'
      '  TPPlanNo = :TPPlanNo,'
      '  MonthNo = :MonthNo,'
      '  YearNo = :YearNo,'
      '  PrevBeginData = :PrevBeginData,'
      '  PrevEndData = :PrevEndData,'
      '  VidRashNakl = :VidRashNakl'
      'where'
      '  TPPlanNo = :OLD_TPPlanNo')
    InsertSQL.Strings = (
      'insert into TPPlan'
      
        '  (TPPlanNo, MonthNo, YearNo, PrevBeginData, PrevEndData, VidRas' +
        'hNakl)'
      'values'
      
        '  (:TPPlanNo, :MonthNo, :YearNo, :PrevBeginData, :PrevEndData, :' +
        'VidRashNakl)')
    DeleteSQL.Strings = (
      'delete from TPPlan'
      'where'
      '  TPPlanNo = :OLD_TPPlanNo')
    Left = 344
    Top = 328
  end
  object upTPPlanDetail: TUpdateSQL
    ModifySQL.Strings = (
      'update TPPlanDetail'
      'set'
      '  TPPlanNo = :TPPlanNo,'
      '  TradePointNo = :TradePointNo,'
      '  TovarNo = :TovarNo,'
      '  AVGPrice = :AVGPrice,'
      '  PlanCount = :PlanCount'
      'where'
      '  TPPlanNo = :OLD_TPPlanNo and'
      '  TradePointNo = :OLD_TradePointNo and'
      '  TovarNo = :OLD_TovarNo')
    InsertSQL.Strings = (
      'insert into TPPlanDetail'
      '  (TPPlanNo, TradePointNo, TovarNo, AVGPrice, PlanCount)'
      'values'
      '  (:TPPlanNo, :TradePointNo, :TovarNo, :AVGPrice, :PlanCount)')
    DeleteSQL.Strings = (
      'delete from TPPlanDetail'
      'where'
      '  TPPlanNo = :OLD_TPPlanNo and'
      '  TradePointNo = :OLD_TradePointNo and'
      '  TovarNo = :OLD_TovarNo')
    Left = 592
    Top = 336
  end
  object spFillMonthPlanGroup: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'FillMonthPlan'
    Left = 544
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@TPPlanNo'
        ParamType = ptInput
        Value = 2
      end
      item
        DataType = ftSmallint
        Name = '@Mode'
        ParamType = ptInput
        Value = 2
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
        Value = -1
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = 'pd.TovarNo'
      end
      item
        DataType = ftString
        Name = '@TradePointNo'
        ParamType = ptInput
        Value = 2
      end>
    object spFillMonthPlanGroupTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'pd.TovarNo'
    end
    object spFillMonthPlanGroupNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = ' t.NameTovar'
      FixedChar = True
      Size = 50
    end
    object spFillMonthPlanGroupCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'c.CompanyName,  t.NameTovar'
      FixedChar = True
    end
    object spFillMonthPlanGroupReCulcKoef: TBCDField
      FieldName = 'ReCulcKoef'
      Precision = 12
      Size = 3
    end
    object spFillMonthPlanGroupKol: TBCDField
      FieldName = 'Kol'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object spFillMonthPlanGroupSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 32
    end
    object spFillMonthPlanGroupPlanCount: TBCDField
      FieldName = 'PlanCount'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 3
    end
    object spFillMonthPlanGroupPlanSumma: TBCDField
      FieldName = 'PlanSumma'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 5
    end
    object spFillMonthPlanGroupTPPlanNo: TSmallintField
      FieldName = 'TPPlanNo'
    end
    object spFillMonthPlanGroupTradePointCount: TIntegerField
      FieldName = 'TradePointCount'
    end
  end
  object dsFillMonthPlanGroup: TDataSource
    DataSet = spFillMonthPlanGroup
    Left = 536
    Top = 160
  end
  object spFillMonthPlanTovar: TStoredProc
    CachedUpdates = True
    BeforePost = spFillMonthPlanTovarBeforePost
    BeforeDelete = spFillMonthPlanTovarBeforeDelete
    DatabaseName = 'Base'
    SessionName = 'Default'
    StoredProcName = 'FillMonthPlan'
    UpdateObject = upTPPlanDetail
    Left = 592
    Top = 224
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@TPPlanNo'
        ParamType = ptInput
        Value = 2
      end
      item
        DataType = ftSmallint
        Name = '@Mode'
        ParamType = ptInput
        Value = 3
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
        Value = 1
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = 'tp.TradePointNo'
      end>
    object spFillMonthPlanTovarTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
      Origin = 'tp.TradePointNo'
    end
    object spFillMonthPlanTovarAddress: TStringField
      FieldName = 'Address'
      Origin = 'tp.Address'
      FixedChar = True
      Size = 250
    end
    object spFillMonthPlanTovarMainOrganization: TStringField
      FieldName = 'MainOrganization'
      Origin = 'tp.MainOrganization'
      FixedChar = True
      Size = 250
    end
    object spFillMonthPlanTovarPlanCategoryName: TStringField
      FieldName = 'PlanCategoryName'
      Origin = 'tp.PlanCategoryName'
      FixedChar = True
      Size = 100
    end
    object spFillMonthPlanTovarPlanMatrix: TBCDField
      FieldName = 'PlanMatrix'
      DisplayFormat = '0.00'
      Precision = 12
      Size = 3
    end
    object spFillMonthPlanTovarKol: TBCDField
      FieldName = 'Kol'
      DisplayFormat = '0.00'
      Precision = 12
      Size = 3
    end
    object spFillMonthPlanTovarSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 18
    end
    object spFillMonthPlanTovarAVGPrice: TBCDField
      FieldName = 'AVGPrice'
      OnChange = spFillMonthPlanTovarAVGPriceChange
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object spFillMonthPlanTovarPlanCount: TBCDField
      FieldName = 'PlanCount'
      OnChange = spFillMonthPlanTovarPlanCountChange
      DisplayFormat = '0.00'
      Precision = 12
      Size = 3
    end
    object spFillMonthPlanTovarPlanSumma: TBCDField
      FieldName = 'PlanSumma'
      DisplayFormat = '0.00'
      Precision = 23
      Size = 5
    end
    object spFillMonthPlanTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spFillMonthPlanTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spFillMonthPlanTovarTPPlanNo: TSmallintField
      FieldName = 'TPPlanNo'
    end
  end
  object dsFillMonthPlanTovar: TDataSource
    DataSet = spFillMonthPlanTovar
    Left = 592
    Top = 280
  end
end
