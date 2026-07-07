object fmPrintPereocenka: TfmPrintPereocenka
  Left = 480
  Top = 366
  Width = 387
  Height = 205
  Caption = 'fmPrintPereocenka'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object quPereocenka: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DatePereocen,UserName,NameTovar, '#39'1'#39' Sur,'
      
        '       PriceOld,Price1Old,Price2Old,Price3Old,Price4Old,Price5Ol' +
        'd,Price6Old,Price7Old,'
      
        '       Price8Old,Price9Old,Price10Old,Price11Old,Price12Old,Pric' +
        'e13Old,Price14Old,'
      
        '       PriceNew,Price1New,Price2New,Price3New,Price4New,Price5Ne' +
        'w,Price6New,Price7New,'
      
        '       Price8New,Price9New,Price10New,Price11New,Price12New,Pric' +
        'e13New,Price14New'
      
        'from Pereocenka left outer join Users on (Users.UserNo=Pereocenk' +
        'a.UserNo),Tovar'
      'where (DatePereocen>=:DateBegin) and'
      '      (DatePereocen<:DateEnd)   and'
      '      (Tovar.TovarNo=Pereocenka.TovarNo) and'
      
        '      (ISNULL(PriceOld,0)  <> PriceNew   or ISNULL(Price1Old,0) ' +
        ' <> Price1New  or ISNULL(Price2Old,0)  <> Price2New  or ISNULL(P' +
        'rice3Old,0) <> Price3New or'
      
        '      ISNULL(Price4Old,0)  <> Price4New  or ISNULL(Price5Old,0) ' +
        ' <> Price5New  or ISNULL(Price6Old,0)  <> Price6New  or ISNULL(P' +
        'rice7Old,0) <> Price7New or'
      
        '      ISNULL(Price8Old,0)  <> Price8New  or ISNULL(Price9Old,0) ' +
        ' <> Price9New  or ISNULL(Price10Old,0) <> Price10New or ISNULL(P' +
        'rice11Old,0) <> Price11New or'
      
        '      ISNULL(Price12Old,0) <> Price12New or ISNULL(Price13Old,0)' +
        ' <> Price13New or ISNULL(Price14Old,0) <> Price14New)'
      ''
      'UNION ALL'
      ''
      'select DatePereocen,UserName,NameTovar, '#39'2'#39' Sur,'
      
        '       SurPriceOld,SurPrice1Old,SurPrice2Old,SurPrice3Old,SurPri' +
        'ce4Old,SurPrice5Old,SurPrice6Old,SurPrice7Old,'
      
        '       SurPrice8Old,SurPrice9Old,SurPrice10Old,SurPrice11Old,Sur' +
        'Price12Old,SurPrice13Old,SurPrice14Old,'
      
        '       SurPriceNew,SurPrice1New,SurPrice2New,SurPrice3New,SurPri' +
        'ce4New,SurPrice5New,SurPrice6New,SurPrice7New,'
      
        '       SurPrice8New,SurPrice9New,SurPrice10New,SurPrice11New,Sur' +
        'Price12New,SurPrice13New,SurPrice14New'
      
        'from Pereocenka left outer join Users on (Users.UserNo=Pereocenk' +
        'a.UserNo),Tovar'
      'where (DatePereocen>=:DateBegin) and'
      '      (DatePereocen<:DateEnd)   and'
      '      (Tovar.TovarNo=Pereocenka.TovarNo) and'
      
        '      (ISNULL(SurPriceOld,0)  <> SurPriceNew   or ISNULL(SurPric' +
        'e1Old,0)  <> SurPrice1New  or ISNULL(SurPrice2Old,0)  <> SurPric' +
        'e2New  or ISNULL(SurPrice3Old,0)  <> SurPrice3New or'
      
        '      ISNULL(SurPrice4Old,0)  <> SurPrice4New  or ISNULL(SurPric' +
        'e5Old,0)  <> SurPrice5New  or ISNULL(SurPrice6Old,0)  <> SurPric' +
        'e6New  or ISNULL(SurPrice7Old,0)  <> SurPrice7New or'
      
        '      ISNULL(SurPrice8Old,0)  <> SurPrice8New  or ISNULL(SurPric' +
        'e9Old,0)  <> SurPrice9New  or ISNULL(SurPrice10Old,0) <> SurPric' +
        'e10New or ISNULL(SurPrice11Old,0) <> SurPrice11New or'
      
        '      ISNULL(SurPrice12Old,0) <> SurPrice12New or ISNULL(SurPric' +
        'e13Old,0) <> SurPrice13New or ISNULL(SurPrice14Old,0) <> SurPric' +
        'e14New)'
      ''
      ''
      ''
      'order by DatePereocen, NameTovar, Sur'
      ''
      ' '
      ''
      ' '
      ' '
      ' ')
    Left = 24
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quPereocenkaDatePereocen: TDateTimeField
      FieldName = 'DatePereocen'
    end
    object quPereocenkaUserName: TStringField
      FieldName = 'UserName'
      FixedChar = True
    end
    object quPereocenkaNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPereocenkaSur: TStringField
      FieldName = 'Sur'
      FixedChar = True
      Size = 1
    end
    object quPereocenkaPriceOld: TBCDField
      FieldName = 'PriceOld'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice1Old: TBCDField
      FieldName = 'Price1Old'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice2Old: TBCDField
      FieldName = 'Price2Old'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice3Old: TBCDField
      FieldName = 'Price3Old'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice4Old: TBCDField
      FieldName = 'Price4Old'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice5Old: TBCDField
      FieldName = 'Price5Old'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice6Old: TBCDField
      FieldName = 'Price6Old'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice7Old: TBCDField
      FieldName = 'Price7Old'
      Precision = 18
      Size = 2
    end
    object quPereocenkaPrice8Old: TBCDField
      FieldName = 'Price8Old'
      Precision = 18
      Size = 2
    end
    object quPereocenkaPrice9Old: TBCDField
      FieldName = 'Price9Old'
      Precision = 18
    end
    object quPereocenkaPrice10Old: TBCDField
      FieldName = 'Price10Old'
      Precision = 18
    end
    object quPereocenkaPrice11Old: TBCDField
      FieldName = 'Price11Old'
      Precision = 18
    end
    object quPereocenkaPrice12Old: TBCDField
      FieldName = 'Price12Old'
      Precision = 18
    end
    object quPereocenkaPrice13Old: TBCDField
      FieldName = 'Price13Old'
      Precision = 18
    end
    object quPereocenkaPriceNew: TBCDField
      FieldName = 'PriceNew'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice1New: TBCDField
      FieldName = 'Price1New'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice2New: TBCDField
      FieldName = 'Price2New'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice3New: TBCDField
      FieldName = 'Price3New'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice4New: TBCDField
      FieldName = 'Price4New'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice5New: TBCDField
      FieldName = 'Price5New'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice6New: TBCDField
      FieldName = 'Price6New'
      Precision = 18
      Size = 6
    end
    object quPereocenkaPrice7New: TBCDField
      FieldName = 'Price7New'
      Precision = 18
      Size = 2
    end
    object quPereocenkaPrice8New: TBCDField
      FieldName = 'Price8New'
      Precision = 18
      Size = 2
    end
    object quPereocenkaPrice9New: TBCDField
      FieldName = 'Price9New'
      Precision = 18
    end
    object quPereocenkaPrice10New: TBCDField
      FieldName = 'Price10New'
      Precision = 18
    end
    object quPereocenkaPrice11New: TBCDField
      FieldName = 'Price11New'
      Precision = 18
    end
    object quPereocenkaPrice12New: TBCDField
      FieldName = 'Price12New'
      Precision = 18
    end
    object quPereocenkaPrice13New: TBCDField
      FieldName = 'Price13New'
      Precision = 18
    end
    object quPereocenkaPrice14Old: TBCDField
      FieldName = 'Price14Old'
      Precision = 18
    end
    object quPereocenkaPrice14New: TBCDField
      FieldName = 'Price14New'
      Precision = 18
    end
  end
  object dsPereocenka: TDataSource
    DataSet = quPereocenka
    Left = 24
    Top = 56
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.509170011600000000
    ReportOptions.LastChange = 42486.627072905090000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure Memo24OnAfterData(Sender: TfrxComponent);'
      'begin'
      ''
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 128
    Top = 56
    Datasets = <
      item
        DataSet = frxDBPereocenkaNew
        DataSetName = 'frxDBPereocenkaNew'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 41.574830000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Top = 7.559059999999999000
          Width = 729.449290000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 83.149660000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Width = 340.157597480000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 434.645950000000000000
          Width = 158.740220940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 593.386210000000000000
          Top = 18.897650000000000000
          Width = 79.370110470000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 593.386210000000000000
          Width = 158.740220940000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' :)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          Left = 434.645950000000000000
          Top = 18.897650000000000000
          Width = 79.370110470000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#1026'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo78: TfrxMemoView
          Left = 514.016080000000000000
          Top = 18.897650000000000000
          Width = 79.370110470000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 672.756340000000000000
          Top = 18.897650000000000000
          Width = 79.370110470000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1056#1030'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 340.157700000000000000
          Width = 94.488250000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111' '#1057#8224#1056#181#1056#1029#1057#8249)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 222.992270000000000000
        Width = 755.906000000000000000
        AllowSplit = True
        DataSet = frxDBPereocenkaNew
        DataSetName = 'frxDBPereocenkaNew'
        RowCount = 0
        Stretched = True
        object Memo8: TfrxMemoView
          Left = 434.645950000000000000
          Width = 79.370110470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."PriceOld"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 340.157700000000000000
          Width = 94.488230470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."ColnPriceName"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 514.016080000000000000
          Width = 79.370110470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."PriceNew"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 593.386210000000000000
          Width = 79.370110470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."SurPriceOld"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 672.756340000000000000
          Width = 79.370110470000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."SurPriceNew"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Width = 340.157700000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy hh:mm'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."NameTovar"]')
          ParentFont = False
          SuppressRepeated = True
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 177.637910000000000000
        Top = 298.582870000000000000
        Width = 755.906000000000000000
        object Memo40: TfrxMemoView
          Top = 22.677180000000020000
          Width = 317.480520000000000000
          Height = 90.708720000000000000
          Memo.UTF8 = (
            '__________________________/_____________/'
            ''
            '__________________________/_____________/'
            ''
            '__________________________/_____________/')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 181.417440000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBPereocenkaNew."DatePereocen"'
        object Memo107: TfrxMemoView
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy hh:mm'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."DatePereocen"]')
          ParentFont = False
        end
        object Memo108: TfrxMemoView
          Left = 113.385900000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBPereocenkaNew."UserName"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBPereocenka: TfrxDBDataset
    UserName = 'frxDBPereocenka'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DatePereocen=DatePereocen'
      'UserName=UserName'
      'NameTovar=NameTovar'
      'Sur=Sur'
      'PriceOld=PriceOld'
      'Price1Old=Price1Old'
      'Price2Old=Price2Old'
      'Price3Old=Price3Old'
      'Price4Old=Price4Old'
      'Price5Old=Price5Old'
      'Price6Old=Price6Old'
      'Price7Old=Price7Old'
      'Price8Old=Price8Old'
      'Price9Old=Price9Old'
      'Price10Old=Price10Old'
      'Price11Old=Price11Old'
      'Price12Old=Price12Old'
      'Price13Old=Price13Old'
      'PriceNew=PriceNew'
      'Price1New=Price1New'
      'Price2New=Price2New'
      'Price3New=Price3New'
      'Price4New=Price4New'
      'Price5New=Price5New'
      'Price6New=Price6New'
      'Price7New=Price7New'
      'Price8New=Price8New'
      'Price9New=Price9New'
      'Price10New=Price10New'
      'Price11New=Price11New'
      'Price12New=Price12New'
      'Price13New=Price13New'
      'Price14Old=Price14Old'
      'Price14New=Price14New')
    OpenDataSource = False
    DataSet = quPereocenka
    Left = 24
    Top = 104
  end
  object quColnPrice: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ColnPriceName'
      'from ColnPrice'
      'where ColnPriceNo=:ColnPriceNo')
    Left = 128
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'ColnPriceNo'
        ParamType = ptInput
      end>
    object quColnPriceColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      Origin = 'BASE.ColnPrice.ColnPriceName'
      FixedChar = True
    end
  end
  object frxDBColnPrice: TfrxDBDataset
    UserName = 'frxDBColnPrice'
    CloseDataSource = False
    DataSet = quColnPrice
    Left = 128
    Top = 104
  end
  object spPrintPereocenka: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrintPereocenka'
    Left = 232
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Tovars'
        ParamType = ptInput
      end>
    object spPrintPereocenkaDatePereocen: TDateTimeField
      FieldName = 'DatePereocen'
    end
    object spPrintPereocenkaUserName: TStringField
      FieldName = 'UserName'
      FixedChar = True
    end
    object spPrintPereocenkaNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spPrintPereocenkaColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      FixedChar = True
    end
    object spPrintPereocenkaColnOrder: TSmallintField
      FieldName = 'ColnOrder'
    end
    object spPrintPereocenkaPriceOld: TBCDField
      FieldName = 'PriceOld'
      Precision = 10
      Size = 2
    end
    object spPrintPereocenkaPriceNew: TBCDField
      FieldName = 'PriceNew'
      Precision = 10
      Size = 2
    end
    object spPrintPereocenkaSurPriceOld: TBCDField
      FieldName = 'SurPriceOld'
      Precision = 10
      Size = 2
    end
    object spPrintPereocenkaSurPriceNew: TBCDField
      FieldName = 'SurPriceNew'
      Precision = 10
      Size = 2
    end
  end
  object frxDBPereocenkaNew: TfrxDBDataset
    UserName = 'frxDBPereocenkaNew'
    CloseDataSource = False
    DataSet = spPrintPereocenka
    Left = 232
    Top = 64
  end
end
