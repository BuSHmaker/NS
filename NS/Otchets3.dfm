object fmOtchets3: TfmOtchets3
  Left = 32
  Top = 113
  Width = 974
  Height = 431
  Caption = 'fmOtchets3'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object quDetail: TRxQuery
    OnCalcFields = quDetailCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.Summa,NaklR.SummaDolg,NaklR.DateNakl,'
      '       Buh,NaklR.DateOpl,Post.Name,TipNakl.TipName BuhName,'
      
        '       Service.ServiceName,NaklR.Ask,NaklR.SummaBonus,NaklR.Summ' +
        'aSurPrice,'
      '       NaklR.AddressNo,'
      '       case'
      
        '        when (RealDateOpl is null)  and (DateOpl>=floor(convert(' +
        'float,GetDate())) ) then convert(VarChar(5),(convert(int,DateOpl' +
        '-floor(convert(float,GetDate())))))'
      
        '        when RealDateOpl<=DateOpl then convert(VarChar(5),conver' +
        't(int,DateOpl-RealDateOpl))'
      '       else'
      '        convert(VarChar(5),'#39':-('#39')'
      '       end as Delta,'
      '       case'
      
        '        WHEN NaklR.ColnPrice in (0,1,2,6)  then CONVERT(VarChar(' +
        '15),'#39#1042#1085#1077#1096#1085#1103#1103#39')'
      
        '        WHEN NaklR.ColnPrice in (4)        then CONVERT(VarChar(' +
        '15),'#39'VIP'#39')'
      
        '        WHEN NaklR.ColnPrice in (3,5)      then CONVERT(VarChar(' +
        '15),'#39#1054#1055#1058#39')'
      '       end GroupByName,'
      '       NaklR.SummaTara,NaklR.NaklNo,'
      '       NaklR.SummaSaleTara,'
      '       NaklR.SummaRetTara'
      'from NaklR join Post on (Post.PostNo=NaklR.PostNo)'
      '           join TipNakl on (NaklR.Buh=TipNakl.TipNo)'
      
        '           left outer join Service on (Service.ServiceNo=NaklR.S' +
        'erviceNo)'
      'where (NaklR.SotrudNo=:SotrudNo) and'
      '      (SummaDolg>0)              and'
      '      (NaklR.ToArh=0)'
      'order by %_order'
      ''
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'NaklR.DateNakl,Post.Name'
      end>
    Left = 24
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
        Value = '27'
      end>
    object quDetailNom: TIntegerField
      FieldName = 'Nom'
    end
    object quDetailSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quDetailSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.NaklR.SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quDetailDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quDetailDateOpl: TDateTimeField
      FieldName = 'DateOpl'
      Origin = 'BASE.NaklR.DateOpl'
    end
    object quDetailBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quDetailName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quDetailBuhName: TStringField
      FieldName = 'BuhName'
      FixedChar = True
      Size = 6
    end
    object quDetailServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object quDetailAsk: TBooleanField
      FieldName = 'Ask'
    end
    object quDetailSummaBonus: TBCDField
      FieldName = 'SummaBonus'
      Precision = 18
      Size = 2
    end
    object quDetailSummaSurPrice: TBCDField
      FieldName = 'SummaSurPrice'
      Precision = 18
      Size = 2
    end
    object quDetailDelta: TStringField
      FieldName = 'Delta'
      FixedChar = True
      Size = 5
    end
    object quDetailAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quDetailGroupByName: TStringField
      FieldName = 'GroupByName'
      FixedChar = True
      Size = 15
    end
    object quDetailSummaAll: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaAll'
      Size = 2
      Calculated = True
    end
    object quDetailSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quDetailIsVodka: TSmallintField
      FieldKind = fkCalculated
      FieldName = 'IsVodka'
      Calculated = True
    end
    object quDetailSummaTaraCalc: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaTaraCalc'
      Size = 2
      Calculated = True
    end
    object quDetailNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quDetailSummaPivo: TBCDField
      FieldKind = fkLookup
      FieldName = 'SummaPivo'
      LookupDataSet = quPivo
      LookupKeyFields = 'NaklNo'
      LookupResultField = 'Summa'
      KeyFields = 'NaklNo'
      Size = 2
      Lookup = True
    end
    object quDetailSummaTobaco: TBCDField
      FieldKind = fkLookup
      FieldName = 'SummaTobaco'
      LookupDataSet = quTobaco
      LookupKeyFields = 'NaklNo'
      LookupResultField = 'Summa'
      KeyFields = 'NaklNo'
      Size = 2
      Lookup = True
    end
    object quDetailSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Precision = 18
      Size = 2
    end
    object quDetailSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Precision = 18
      Size = 2
    end
    object quDetailCountKEGDolg: TIntegerField
      FieldKind = fkLookup
      FieldName = 'CountKEGDolg'
      LookupDataSet = quDolgKEG
      LookupKeyFields = 'NaklNo'
      LookupResultField = 'CountKEGDolg'
      KeyFields = 'NaklNo'
      Lookup = True
    end
  end
  object quSotrud: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudName'
      'from Sotrud'
      'where SotrudNo=:SotrudNo')
    Left = 744
    Top = 304
    ParamData = <
      item
        DataType = ftInteger
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object frxDBDetail: TfrxDBDataset
    UserName = 'frxDBDetail'
    CloseDataSource = False
    DataSource = dsDetail
    Left = 24
    Top = 104
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517858703700000000
    ReportOptions.LastChange = 38875.462354814800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    StoreInDFM = False
    OnGetValue = frxReport1GetValue
    Left = 8
    Top = 352
    Datasets = <
      item
        DataSet = frxDBDetail
        DataSetName = 'frxDBDetail'
      end
      item
        DataSet = frxDBSotrud
        DataSetName = 'frxDBSotrud'
      end>
    Variables = <>
    Style = <>
  end
  object dsDetail: TDataSource
    DataSet = quDetail
    Left = 24
    Top = 56
  end
  object dsRashodPost: TDataSource
    DataSet = quRashodPost
    Left = 96
    Top = 56
  end
  object frxDBRashodPost: TfrxDBDataset
    UserName = 'frxDBRashodPost'
    CloseDataSource = False
    DataSource = dsRashodPost
    Left = 96
    Top = 104
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517858877300000000
    ReportOptions.LastChange = 42703.391838831020000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 72
    Top = 352
    Datasets = <
      item
        DataSet = frxDBRashodPost
        DataSetName = 'frxDBRashodPost'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 30.236240000000000000
          Top = 7.559059999999999000
          Width = 653.858690000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 109.606370000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Top = 3.779529999999994000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 332.598640000000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 418.377538260000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 504.156436520000000000
          Top = 3.779529999999994000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1057#1039#1057#8240'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 584.348203480000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 670.127101740000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBRashodPost."CompanyName"'
        object Memo8: TfrxMemoView
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashodPost."CompanyName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 755.906000000000000000
        DataSet = frxDBRashodPost
        DataSetName = 'frxDBRashodPost'
        RowCount = 0
        object Memo9: TfrxMemoView
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodPost."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 332.598640000000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodPost."Kol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 418.377538260000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodPost."Summa"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 504.156436520000000000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodPost."KolInPak"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 584.348203480000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodPost."Weight"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 670.127101740000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodPost."Liters"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 755.906000000000000000
        object Memo15: TfrxMemoView
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 332.598640000000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 418.377538260000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 504.156436520000000000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."KolInPak">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 584.348203480000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Weight">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 670.127101740000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Liters">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        object Memo21: TfrxMemoView
          Top = 3.779530000000022000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 332.598640000000000000
          Top = 3.779530000000022000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 418.377538260000000000
          Top = 3.779530000000022000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 504.156436520000000000
          Top = 3.779530000000022000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."KolInPak">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 584.348203480000000000
          Top = 3.779530000000022000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Weight">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 670.127101740000000000
          Top = 3.779530000000022000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodPost."Liters">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object quRashodTovar: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl,Post.Name,AddressPo' +
        'st.Address,'
      '       convert(decimal(18,2),Sum(Rashod.Kol-'
      '                                 ISNULL(Rashod.KolBreak,0)+'
      '                                 ISNULL(Rashod.KolAdd,0)-'
      '                                 ISNULL(Rashod.KolSub,0))) Kol,'
      
        '       convert(decimal(18,2),Sum(Rashod.Kol*Tovar.Liters)) Liter' +
        's,'
      
        '       Sum((Rashod.Kol-ISNULL(Rashod.KolBreak,0)+ISNULL(Rashod.K' +
        'olAdd,0)-ISNULL(Rashod.KolSub,0))*PriceOut) Summa,'
      '       Sotrud.SotrudName,'
      '       NaklR.SotrudNo'
      'FROM NaklR,Post,Rashod,Tovar,Sotrud,AddressPost'
      'WHERE (NaklR.DateNakl>=:DateBegin)    and'
      '      (NaklR.DateNakl<=:DateEnd)      and'
      '      (NaklR.PostNoFirst=Post.PostNo) and'
      '      (NaklR.PostNoFirst=AddressPost.PostNo)  and'
      '      (NaklR.AddressNo=AddressPost.AddressNo) and'
      '      (NaklR.SotrudNo in %Sotruds)    and'
      '      (NaklR.VidNaklNo=1)             and'
      '      (NaklR.NaklNo=Rashod.NaklNo)    and'
      '      (Rashod.TovarNo=:TovarNo)       and'
      '      (Sotrud.SotrudNo=NaklR.SotrudNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo)'
      
        'GROUP BY NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl,Post.Name,Address' +
        'Post.Address,NaklR.SotrudNo,Sotrud.SotrudName'
      'ORDER BY SotrudName,Post.Name,NaklR.DateNakl'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 264
    Top = 8
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quRashodTovarNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quRashodTovarNom: TIntegerField
      FieldName = 'Nom'
    end
    object quRashodTovarDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quRashodTovarName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRashodTovarAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quRashodTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 2
    end
    object quRashodTovarLiters: TBCDField
      FieldName = 'Liters'
      Precision = 18
      Size = 2
    end
    object quRashodTovarSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quRashodTovarSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quRashodTovarSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
  end
  object dsRashodTovar: TDataSource
    DataSet = quRashodTovar
    Left = 264
    Top = 56
  end
  object frxDBRashodTovar: TfrxDBDataset
    UserName = 'frxDBRashodTovar'
    CloseDataSource = False
    DataSource = dsRashodTovar
    Left = 264
    Top = 104
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517858877300000000
    ReportOptions.LastChange = 39281.680241550920000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 128
    Top = 352
    Datasets = <
      item
        DataSet = frxDBRashodTovar
        DataSetName = 'frxDBRashodTovar'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 30.236240000000000000
          Top = 7.559059999999999000
          Width = 650.079160000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 75.590600000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 162.519790000000000000
          Top = 3.779529999999994000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 430.866420000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 498.897960000000000000
          Top = 3.779529999999994000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 566.929500000000000000
          Top = 3.779529999999994000
          Width = 287.244280000001000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Top = 3.779529999999994000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 30.236240000000000000
          Top = 3.779529999999994000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1029#1056#176#1056#1108#1056#187'.')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 86.929190000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 158.740260000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBRashodTovar."SotrudName"'
        object Memo19: TfrxMemoView
          Width = 850.394250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodTovar."SotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 200.315090000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBRashodTovar
        DataSetName = 'frxDBRashodTovar'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 162.519790000000000000
          Width = 268.346630000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodTovar."Name"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 430.866420000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodTovar."Summa"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 498.897960000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodTovar."Kol"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 566.929500000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodTovar."Address"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Line]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 30.236240000000000000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashodTovar."Nom"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 86.929190000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'mm.dd.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodTovar."DateNakl"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 241.889920000000000000
        Width = 1046.929810000000000000
        object Memo15: TfrxMemoView
          Width = 430.866420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 430.866420000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodTovar."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 498.897960000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodTovar."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 566.929500000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 321.260050000000000000
        Width = 1046.929810000000000000
        object Memo21: TfrxMemoView
          Top = 3.779530000000022000
          Width = 430.866420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 566.929500000000000000
          Top = 3.779530000000022000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 430.866420000000000000
          Top = 3.779530000000022000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodTovar."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 498.897960000000000000
          Top = 3.779530000000022000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodTovar."Kol">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 776
    Top = 8
  end
  object spSuperOtchetSotrudCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SuperOtchetSotrudCompany'
    Left = 464
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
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
        Name = '@CompanyGroups'
        ParamType = ptInput
      end>
  end
  object dsSuperOtchetSotrudCompany: TDataSource
    DataSet = spSuperOtchetSotrudCompany
    Left = 464
    Top = 56
  end
  object frxDBSuperOtchetSotrudCompany: TfrxDBDataset
    UserName = 'frxDBSuperOtchetSotrudCompany'
    CloseDataSource = False
    DataSource = dsSuperOtchetSotrudCompany
    Left = 464
    Top = 104
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517858877300000000
    ReportOptions.LastChange = 38756.453400787040000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport4GetValue
    Left = 184
    Top = 352
    Datasets = <
      item
        DataSet = frxDBSuperOtchetSotrudCompany
        DataSetName = 'frxDBSuperOtchetSotrudCompany'
      end
      item
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object Header1: TfrxHeader
        Height = 109.606370000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 22.677180000000000000
          Width = 192.756030000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 22.677180000000000000
          Top = 60.472479999999990000
          Width = 26.456710000000000000
          Height = 49.133890000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo3: TfrxMemoView
          Left = 49.133890000000000000
          Top = 60.472479999999990000
          Width = 166.299320000000000000
          Height = 49.133890000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo5: TfrxMemoView
          Left = 238.110390000000000000
          Top = 60.472479999999990000
          Width = 83.149660000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CompanyName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 355.275820000000000000
          Top = 60.472479999999990000
          Width = 64.671957777777870000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 419.947777777777900000
          Top = 60.472479999999990000
          Width = 60.052532222222300000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1027#1057#8216)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 192.756030000000000000
      end
      object MasterData1: TfrxMasterData
        Height = 34.015770000000010000
        Top = 151.181200000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBSuperOtchetSotrudCompany
        DataSetName = 'frxDBSuperOtchetSotrudCompany'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Width = 26.456710000000000000
          Height = 30.236240000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 49.133890000000000000
          Width = 166.299320000000000000
          Height = 30.236240000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSuperOtchetSotrudCompany."Name"]')
        end
        object Memo7: TfrxMemoView
          Left = 238.110390000000000000
          Width = 24.944898000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellCountCurr]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 238.110390000000000000
          Top = 15.118119999999980000
          Width = 24.944898000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellCountPrev]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 263.055288000000000000
          Width = 58.204762000000030000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[Cell1]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 263.055288000000000000
          Top = 15.118119999999980000
          Width = 58.204762000000030000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[CellPrev]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 355.275820000000000000
          Width = 64.671957777777870000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellRow]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 355.275820000000000000
          Top = 15.118120000000010000
          Width = 64.671957777777870000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellRowPrev]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 419.947777777777900000
          Width = 60.052532222222300000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSuperOtchetSotrudCompany."C0"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 419.947777777777900000
          Top = 15.118120000000010000
          Width = 60.052532222222300000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSuperOtchetSotrudCompany."P0"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 238.110390000000000000
        Vertical = True
        Width = 83.149660000000000000
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 355.275820000000000000
        Vertical = True
        Width = 124.724490000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 75.590600000000000000
        Top = 245.669450000000000000
        Width = 1046.929810000000000000
        object Memo17: TfrxMemoView
          Left = 22.677180000000000000
          Width = 132.283550000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1057#8218#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 154.960730000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 154.960730000000000000
          Top = 18.897649999999970000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 22.677180000000000000
          Top = 37.795299999999970000
          Width = 132.283550000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1057#1026#1056#181#1056#1169#1057#8249#1056#1169#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 154.960730000000000000
          Top = 37.795299999999970000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 154.960730000000000000
          Top = 56.692950000000030000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 238.110390000000000000
          Width = 83.149660000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCell]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 238.110390000000000000
          Top = 18.897649999999970000
          Width = 83.149660000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellKol]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 238.110390000000000000
          Top = 37.795300000000080000
          Width = 83.149660000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellPrev]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 238.110390000000000000
          Top = 56.692950000000190000
          Width = 83.149660000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellKolPrev]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 355.275820000000000000
          Width = 64.671957777777870000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMAllCell]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 419.947777777777900000
          Width = 60.052532222222300000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumC0]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 355.275820000000000000
          Top = 18.897649999999970000
          Width = 124.724490000000200000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 355.275820000000000000
          Top = 37.795299999999970000
          Width = 64.671957777777870000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMAllCellPrev]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 419.947777777777900000
          Top = 37.795299999999970000
          Width = 60.052532222222300000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumP0]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 355.275820000000000000
          Top = 56.692950000000030000
          Width = 124.724490000000200000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
    end
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    OnCheckEOF = frxUserDataset1CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 536
    Top = 104
  end
  object quCompanyGroup: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CompanyGroupName'
      'from CompanyGroup'
      'where CompanyGroupNo=:CompanyGroupNo ')
    Left = 576
    Top = 16
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'CompanyGroupNo'
        ParamType = ptInput
      end>
    object quCompanyGroupCompanyGroupName: TStringField
      FieldName = 'CompanyGroupName'
      Origin = 'BASE.CompanyGroup.CompanyGroupName'
      FixedChar = True
      Size = 50
    end
  end
  object quNaklRBreak: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.NaklNo,NaklR.Nom,NaklR.DateNakl,NaklR.Summa,NaklR.S' +
        'ummaBreak,NaklR.SummaAdd,'
      
        '       NaklR.SummaSub,(Post.Name+'#39'   <'#39'+AddressPost.Address+'#39'>'#39')' +
        ' Name,Rashod.Kol,Rashod.PriceOut,'
      '       Rashod.KolAdd,Rashod.KolSub,Tovar.NameTovar,NaklR.PostNo,'
      '       Sklads.SkladName'
      'from NaklR,Rashod,Post,Tovar,Sklads, AddressPost'
      'where NaklR.DateNakl>=:DateBegin and'
      '      NaklR.DateNakl<=:DateEnd   and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      NaklR.PostNo=Post.PostNo   and'
      '      Rashod.SkladNo=Sklads.SkladNo and'
      '      ((ISNULL(KolAdd,0)<>0)   or'
      '       (ISNULL(KolSub,0)<>0)   ) and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      NaklR.AddressNo = AddressPost.AddressNo and'
      '      Post.PostNo = AddressPost.PostNo'
      'order by NaklR.DateNakl,NaklR.Nom,NaklR.NaklNo,Tovar.NameTovar'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 656
    Top = 176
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
      end>
    object quNaklRBreakNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklRBreakNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRBreakDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRBreakSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRBreakSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Precision = 18
      Size = 2
    end
    object quNaklRBreakSummaAdd: TBCDField
      FieldName = 'SummaAdd'
      Precision = 18
      Size = 2
    end
    object quNaklRBreakSummaSub: TBCDField
      FieldName = 'SummaSub'
      Precision = 18
      Size = 2
    end
    object quNaklRBreakName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRBreakKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quNaklRBreakKolAdd: TBCDField
      FieldName = 'KolAdd'
      Precision = 18
      Size = 3
    end
    object quNaklRBreakKolSub: TBCDField
      FieldName = 'KolSub'
      Precision = 18
      Size = 3
    end
    object quNaklRBreakNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quNaklRBreakPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quNaklRBreakPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quNaklRBreakSkladName: TStringField
      FieldName = 'SkladName'
      FixedChar = True
    end
  end
  object dsNaklRBreak: TDataSource
    DataSet = quNaklRBreak
    Left = 656
    Top = 224
  end
  object frxDBNaklRBreak: TfrxDBDataset
    UserName = 'frxDBNaklRBreak'
    CloseDataSource = False
    DataSource = dsNaklRBreak
    Left = 656
    Top = 272
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517859062500000000
    ReportOptions.LastChange = 40842.750667604170000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport5GetValue
    Left = 240
    Top = 352
    Datasets = <
      item
        DataSet = frxDBNaklRBreak
        DataSetName = 'frxDBNaklRBreak'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 30.236240000000000000
          Width = 854.173780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBNaklRBreak
        DataSetName = 'frxDBNaklRBreak'
        RowCount = 0
        Stretched = True
        object Memo10: TfrxMemoView
          Left = 7.559060000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBNaklRBreak
          DataSetName = 'frxDBNaklRBreak'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          Memo.UTF8 = (
            '[NamePost]')
          ParentFont = False
          SuppressRepeated = True
        end
        object Memo11: TfrxMemoView
          Left = 230.551330000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklRBreak."NameTovar"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 434.645950000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRBreak."Kol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 514.016080000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRBreak."PriceOut"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 585.827150000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRBreak."KolSub"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 661.417750000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRBreak."KolAdd"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 733.228820000000000000
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 925.984850000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklRBreak."SkladName"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 102.047310000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBNaklRBreak."NaklNo"'
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 230.551330000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 434.645950000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 514.016080000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 585.827150000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 661.417750000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 733.228820000000000000
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1112#1056#181#1057#8225#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 925.984850000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 11.338590000000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        object Memo18: TfrxMemoView
          Left = 7.559060000000000000
          Width = 1024.252630000000000000
          Height = 11.338590000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        object Memo19: TfrxMemoView
          Left = 7.559060000000000000
          Width = 427.086890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 434.645950000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 514.016080000000000000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
    end
  end
  object quDolgGroupSotrud: TRxQuery
    OnCalcFields = quDolgGroupSotrudCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sotrud.SotrudName,'
      '       NaklR.SotrudNo,'
      '       SUM(NaklR.SummaDolg) SummaDolg,'
      '       Sotrud.GroupNo,'
      '       SUM(CASE'
      
        '            WHEN ((RealDateOpl is null) and (DateOpl>=floor(conv' +
        'ert(float,GetDate())) )) or  (RealDateOpl<=DateOpl) THEN 0.00'
      '            ELSE SummaDolg'
      '            END) SummaDelta,'
      '       TipNakl.TipName NameBuh,'
      '       NaklR.Buh,'
      '       GroupSotrud.GroupSotrudName'
      
        'from NaklR,Sotrud left outer join GroupSotrud on GroupSotrud.Gro' +
        'upSotrudNo=Sotrud.GroupNo,TipNakl'
      'where (NaklR.SummaDolg>0) and'
      '      (NaklR.Sotrudno=Sotrud.SotrudNo) and'
      '      (ISNULL(Sotrud.GroupNo,0)<>0) and'
      '      (NaklR.ToArh=0) and'
      '      (Sotrud.GroupNo in %Groups ) and'
      '      (NaklR.Buh=TipNakl.TipNo) and'
      '      (NaklR.Buh<>4)  and'
      '      ( '
      
        '         EXISTS (select * from Rashod where Rashod.NaklNo = Nakl' +
        'R.NaklNo) or'
      '         EXISTS (select * from RashodTara, Tara '
      '                      where RashodTara.NaklNo = NaklR.NaklNo'
      '                          and RashodTara.TaraNo = Tara.TaraNo '
      '                          and ISNULL(Tara.TipTaraNo,0) <> 3'
      '                     )'
      '       )'
      ''
      
        'group by Sotrud.GroupNo,NaklR.SotrudNo,Sotrud.SotrudName,TipNakl' +
        '.TipName,NaklR.Buh,GroupSotrud.GroupSotrudName'
      'order by Sotrud.GroupNo,Sotrud.SotrudName,TipNakl.TipName'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'Groups'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 48
    Top = 176
    object quDolgGroupSotrudSotrudName: TStringField
      DisplayWidth = 28
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quDolgGroupSotrudSotrudNo: TSmallintField
      DisplayWidth = 18
      FieldName = 'SotrudNo'
    end
    object quDolgGroupSotrudSummaDolg: TBCDField
      DisplayWidth = 15
      FieldName = 'SummaDolg'
      Precision = 32
      Size = 2
    end
    object quDolgGroupSotrudGroupNo: TSmallintField
      DisplayWidth = 15
      FieldName = 'GroupNo'
    end
    object quDolgGroupSotrudSummaDelta: TBCDField
      DisplayWidth = 14
      FieldName = 'SummaDelta'
      Precision = 32
      Size = 2
    end
    object quDolgGroupSotrudSummaPrevMonth: TBCDField
      FieldKind = fkLookup
      FieldName = 'SummaPrevMonth'
      LookupDataSet = quPrevMonthRashod
      LookupKeyFields = 'SotrudNo;Buh'
      LookupResultField = 'Summa'
      KeyFields = 'SotrudNo;Buh'
      Size = 2
      Lookup = True
    end
    object quDolgGroupSotrudPredelSummaDolg: TBCDField
      FieldKind = fkCalculated
      FieldName = 'PredelSummaDolg'
      Size = 2
      Calculated = True
    end
    object quDolgGroupSotrudNameBuh: TStringField
      FieldName = 'NameBuh'
      FixedChar = True
      Size = 6
    end
    object quDolgGroupSotrudBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quDolgGroupSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quDolgGroupSotrudFactPercent: TBCDField
      FieldKind = fkCalculated
      FieldName = 'FactPercent'
      Size = 2
      Calculated = True
    end
  end
  object dsDolgGroupSotrud: TDataSource
    DataSet = quDolgGroupSotrud
    Left = 48
    Top = 232
  end
  object frxDBDolgGroupSotrud: TfrxDBDataset
    UserName = 'frxDBDolgGroupSotrud'
    CloseDataSource = False
    DataSource = dsDolgGroupSotrud
    Left = 48
    Top = 280
  end
  object frxReport6: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517859062500000000
    ReportOptions.LastChange = 38803.729033020830000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport6GetValue
    Left = 296
    Top = 352
    Datasets = <
      item
        DataSet = frxDBDolgGroupSotrud
        DataSetName = 'frxDBDolgGroupSotrud'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Top = 3.779530000000001000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110#1056#1105' '#1056#1029#1056#176' [DATE]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 68.031540000000010000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 75.590551181102360000
          Top = 3.779529999999994000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NamePredel]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 166.299212600000000000
          Top = 3.779529999999994000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 257.007874020000000000
          Top = 3.779529999999994000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1057#1027#1057#1026#1056#1109#1057#8225#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 442.204785430000000000
          Top = 3.779529999999994000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '10%')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Top = 3.968459999999993000
          Width = 75.590551180000000000
          Height = 18.900000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111)
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 347.716760000000000000
          Top = 3.779529999999994000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218' % ')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 120.944960000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDolgGroupSotrud."GroupNo"'
        object Memo7: TfrxMemoView
          Width = 532.913730000000000000
          Height = 18.897650000000000000
          Color = clTeal
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNone
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDolgGroupSotrud."GroupSotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 211.653680000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgGroupSotrud
        DataSetName = 'frxDBDolgGroupSotrud'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 75.590551180000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDolgGroupSotrud."PredelSummaDolg"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Width = 75.590551181102360000
          Height = 18.900000000000000000
          DataField = 'NameBuh'
          DataSet = frxDBDolgGroupSotrud
          DataSetName = 'frxDBDolgGroupSotrud'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgGroupSotrud."NameBuh"]')
        end
        object Memo10: TfrxMemoView
          Left = 166.299212598425200000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDolgGroupSotrud."SummaDolg"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 257.007874020000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDolgGroupSotrud."SummaDelta"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 442.204785430000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDBDolgGroupSotrud."SummaDolg">*0.1]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 347.716760000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataField = 'FactPercent'
          DataSet = frxDBDolgGroupSotrud
          DataSetName = 'frxDBDolgGroupSotrud'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDolgGroupSotrud."FactPercent"]')
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 317.480520000000000000
        Width = 718.110700000000000000
        object Memo13: TfrxMemoView
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 75.590551181102360000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."PredelSummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 166.299212600000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 257.007874015748000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDelta">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 442.204785430000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDolg">*0.1,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 347.716760000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frxDBDolgGroupSotrud."SummaDolg">)>=0,0,<SUM(<frxDBDo' +
              'lgGroupSotrud."SummaDelta">)>/<SUM(<frxDBDolgGroupSotrud."SummaD' +
              'olg">)>*100)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 362.834880000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Width = 75.590551181102360000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 75.590551181102360000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."PredelSummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 166.299212598425200000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 257.007874015748000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDelta">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 442.204785430000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDolg">*0.1,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 347.716760000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frxDBDolgGroupSotrud."SummaDolg">)>=0,0,<SUM(<frxDBDo' +
              'lgGroupSotrud."SummaDelta">)>/<SUM(<frxDBDolgGroupSotrud."SummaD' +
              'olg">)>*100)]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 18.897637795275590000
        Top = 166.299320000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDolgGroupSotrud."SotrudNo"'
        object Memo8: TfrxMemoView
          Width = 532.913446850000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDolgGroupSotrud."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 19.000000000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        object Memo25: TfrxMemoView
          Left = 75.590551180000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."PredelSummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 166.299212600000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDolg">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 257.007874020000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDelta">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 442.204785430000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDolgGroupSotrud."SummaDolg">*0.1,MasterData1)]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo31: TfrxMemoView
          Left = 347.716760000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<SUM(<frxDBDolgGroupSotrud."SummaDolg">)>=0,0,<SUM(<frxDBDo' +
              'lgGroupSotrud."SummaDelta">)>/<SUM(<frxDBDolgGroupSotrud."SummaD' +
              'olg">)>*100)]')
          ParentFont = False
        end
      end
    end
  end
  object spOtchetPlan: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OtchetPlan'
    Left = 256
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDate
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Groups'
        ParamType = ptInput
        Value = '(1,2)'
      end>
  end
  object dsOtchetPlan: TDataSource
    DataSet = spOtchetPlan
    Left = 256
    Top = 224
  end
  object frxReport7: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517859062500000000
    ReportOptions.LastChange = 38756.429303113430000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport7GetValue
    Left = 352
    Top = 352
    Datasets = <
      item
        DataSet = frxDBOtchetPlan
        DataSetName = 'frxDBOtchetPlan'
      end
      item
        DataSet = frxUserDataset2
        DataSetName = 'frxUserDataset2'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object Header1: TfrxHeader
        Height = 86.929190000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 22.677180000000000000
          Width = 245.669450000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 22.677180000000000000
          Top = 49.133889999999990000
          Width = 245.669450000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1112#1056#1105#1056#187#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 309.921460000000000000
          Top = 49.133889999999990000
          Width = 219.212740000000200000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameMonth]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 309.921460000000000000
          Top = 68.031540000000010000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 382.992373333333400000
          Top = 68.031540000000010000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 456.063286666666800000
          Top = 68.031540000000010000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '+/-')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 128.504020000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBOtchetPlan
        DataSetName = 'frxDBOtchetPlan'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 22.677180000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOtchetPlan."SotrudName"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 309.921460000000000000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellPlan]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 382.992373333333400000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellFact]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 456.063286666666800000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<CellFact>-<CellPlan>]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 245.669450000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 207.874150000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 309.921460000000000000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaCellPlan]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 382.992373333333400000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaCellFact]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 456.063286666666800000
          Width = 73.070913333333380000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<SummaCellFact>-<SummaCellPlan>]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 309.921460000000000000
        Vertical = True
        Width = 219.212739999999900000
        DataSet = frxUserDataset2
        DataSetName = 'frxUserDataset2'
        RowCount = 0
      end
    end
  end
  object frxDBOtchetPlan: TfrxDBDataset
    UserName = 'frxDBOtchetPlan'
    CloseDataSource = False
    DataSource = dsOtchetPlan
    Left = 256
    Top = 272
  end
  object frxUserDataset2: TfrxUserDataSet
    UserName = 'frxUserDataset2'
    OnCheckEOF = frxUserDataset2CheckEOF
    OnFirst = frxUserDataset2First
    OnNext = frxUserDataset2Next
    Left = 160
    Top = 280
  end
  object quPivo: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,SUM(Rashod.Kol*PriceOut) Summa'
      'from NaklR,Rashod,Tovar,VidTov'
      'where NaklR.SotrudNo=:SotrudNo   and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.ToArh=0              and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      Tovar.VidNo=VidTov.VidNo   and'
      '      (VidTov.VidName like '#39#1055#1080#1074#1086'%'#39' or'
      '       VidTov.VidName like '#39#1057#1083#1072#1073#1086#1072#1083#1082#1086#1075#1086'%'#39' or'
      '       VidTov.VidName like '#39#1042#1086#1076#1072'%'#39' or'
      '       VidTov.VidName like '#39#1053#1072#1087#1080#1090'%'#39' )'
      'group by NaklR.NaklNo'
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 744
    Top = 256
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quPivoNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quPivoSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object quTobaco: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,SUM(Rashod.Kol*PriceOut) Summa'
      'from NaklR,Rashod,Tovar,VidTov'
      'where NaklR.SotrudNo=:SotrudNo   and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.ToArh=0              and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      Tovar.VidNo=VidTov.VidNo   and'
      '      VidTov.VidName like '#39#1057#1080#1075#1072#1088'%'#39
      'group by NaklR.NaklNo'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 744
    Top = 160
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'NaklNo'
    end
    object BCDField1: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
  end
  object quRashodVid: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Sum((Rashod.Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNUL' +
        'L(KolAdd,0))*Rashod.PriceOut) Summa,'
      '       VidName,'
      
        '       Sum((Rashod.Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Liters) Liters,'
      
        '       Sum((Rashod.Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Weight) Weight,'
      
        '       Sum((Rashod.Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNUL' +
        'L(KolAdd,0))*InfoParty.PriceIn) SummaIn'
      
        'from Rashod,NaklR,Tovar left outer join VidTov on (VidTov.VidNo=' +
        'Tovar.VidNo),InfoParty'
      'where (Rashod.NaklNo=NaklR.NaklNo)  and'
      '      (DateNakl>=:DateBegin)        and'
      '      (DateNakl<=:DateEnd)          and'
      '      (NaklR.Buh in %Tip)           and'
      '      (NaklR.VidNaklNo in %VidNakl) and'
      '      (NaklR.ServiceNo in %Service) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.TovarNo=InfoParty.TovarNo) and'
      '      (Rashod.PartyNo=InfoParty.PartyNo)'
      'group by VidName'
      'order by VidTov.VidName'
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = 'Service'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 344
    Top = 176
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
      end>
    object quRashodVidVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quRashodVidSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 7
    end
    object quRashodVidLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
    object quRashodVidWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quRashodVidSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 32
      Size = 7
    end
  end
  object dsRashodVid: TDataSource
    DataSet = quRashodVid
    Left = 344
    Top = 224
  end
  object frxDBRashodVid: TfrxDBDataset
    UserName = 'frxDBRashodVid'
    CloseDataSource = False
    DataSource = dsRashodVid
    Left = 344
    Top = 272
  end
  object frxReport8: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517859062500000000
    ReportOptions.LastChange = 38813.479624375000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport8GetValue
    Left = 408
    Top = 352
    Datasets = <
      item
        DataSet = frxDBRashodVid
        DataSetName = 'frxDBRashodVid'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779530000000000000
          Width = 472.441250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 22.677180000000000000
          Width = 472.441250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[VidNakl]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Top = 41.574830000000000000
          Width = 472.441250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Service]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 105.826840000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 230.551330000000000000
          Width = 112.126056670000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 456.063286670000000000
          Width = 112.126056670000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#177#1057#1033#1056#181#1056#1112' '#1056#187'.')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 568.189343330000000000
          Width = 112.126056670000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027' '#1056#1108#1056#1110'.')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 341.937010310000000000
          Top = 0.220470000000000000
          Width = 114.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1030#1057#8230'.')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        DataSet = frxDBRashodVid
        DataSetName = 'frxDBRashodVid'
        RowCount = 0
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodVid."VidName"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 230.551330000000000000
          Width = 112.126056666667000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodVid."Summa"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 456.063286670000000000
          Width = 112.126056670000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodVid."Liters"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 568.189343330000000000
          Width = 112.126056670000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodVid."Weight"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 341.937230000000000000
          Width = 114.385900000000000000
          Height = 18.897650000000000000
          DataField = 'SummaIn'
          DataSet = frxDBRashodVid
          DataSetName = 'frxDBRashodVid'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodVid."SummaIn"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 264.567100000000000000
        Width = 718.110700000000000000
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000020000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 230.551330000000000000
          Top = 3.779530000000020000
          Width = 112.126056666667000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodVid."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 456.063286670000000000
          Top = 3.779530000000000000
          Width = 112.126056670000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodVid."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 568.189343330000000000
          Top = 3.779530000000000000
          Width = 112.126056670000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodVid."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 342.000000000000000000
          Top = 3.432900000000000000
          Width = 114.385900000000000000
          Height = 18.897650000000000000
          DataSet = frxDBRashodVid
          DataSetName = 'frxDBRashodVid'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodVid."SummaIn">)]')
          ParentFont = False
        end
      end
    end
  end
  object quPrevMonthRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklR.SotrudNo,Sum(Rashod.Kol*'
      '                     case Rashod.TovarTip'
      '                      when 1 then Rashod.PriceOut'
      '                      when 2 then Rashod.SurPrice'
      '                      when 3 then Rashod.PriceOutFirst'
      '                     end ) Summa,'
      '      NaklR.Buh'
      'FROM NaklR,Rashod'
      'WHERE (NaklR.DateNakl>=:DateBegin)   and'
      '      (NaklR.DateNakl<=:DateEnd)     and'
      '      (NaklR.NaklNo=Rashod.NaklNo)'
      'GROUP BY NaklR.SotrudNo,NaklR.Buh'
      ' ')
    Left = 160
    Top = 176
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
      end>
    object quPrevMonthRashodSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quPrevMonthRashodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quPrevMonthRashodBuh: TSmallintField
      FieldName = 'Buh'
    end
  end
  object spRashodPostCross: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.RashodPostCross'
    Left = 456
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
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
        DataType = ftSmallint
        Name = '@KolDay'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Buh'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftMemo
        Name = '@Sotruds'
        ParamType = ptInput
      end>
  end
  object dsRashodPostCross: TDataSource
    DataSet = spRashodPostCross
    Left = 456
    Top = 224
  end
  object frxDBRashodPostCross: TfrxDBDataset
    UserName = 'frxDBRashodPostCross'
    CloseDataSource = False
    DataSource = dsRashodPostCross
    Left = 456
    Top = 272
  end
  object frxReport9: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517859247700000000
    ReportOptions.LastChange = 38755.423987430550000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport9GetValue
    Left = 464
    Top = 352
    Datasets = <
      item
        DataSet = frxDBRashodPostCross
        DataSetName = 'frxDBRashodPostCross'
      end
      item
        DataSet = frxUserDataset3
        DataSetName = 'frxUserDataset3'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object Header1: TfrxHeader
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Width = 204.094620000000000000
          Height = 68.031540000000000000
          Memo.UTF8 = (
            '[RepTitle]')
        end
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 68.031540000000010000
          Width = 204.094620000000000000
          Height = 34.015770000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo5: TfrxMemoView
          Left = 249.448980000000000000
          Top = 68.031540000000010000
          Width = 75.590600000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CellHeader]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 18.897650000000000000
        Vertical = True
        Width = 204.094620000000000000
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBRashodPostCross
        DataSetName = 'frxDBRashodPostCross'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 18.897650000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodPostCross."NameTovar"]')
        end
        object Memo7: TfrxMemoView
          Left = 249.448980000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Cell]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBRashodPostCross."CompanyName"'
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop, ftBottom]
          Frame.Width = 1.500000000000000000
          Memo.UTF8 = (
            '[frxDBRashodPostCross."CompanyName"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 249.448980000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 249.448980000000000000
        Vertical = True
        Width = 75.590600000000000000
        DataSet = frxUserDataset3
        DataSetName = 'frxUserDataset3'
        RowCount = 0
      end
    end
  end
  object frxUserDataset3: TfrxUserDataSet
    UserName = 'frxUserDataset3'
    OnCheckEOF = frxUserDataset3CheckEOF
    OnFirst = frxUserDataset3First
    OnNext = frxUserDataset3Next
    Left = 552
    Top = 272
  end
  object quPrihodPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Company.CompanyName,Tovar.NameTovar,'
      '       SUM(Prihod.Kol) Kol,'
      '       SUM(Prihod.Kol*Prihod.Price) SummaIn,'
      '       SUM(Prihod.Kol*Tovar.Liters) Liters,'
      '       SUM(Prihod.Kol*Tovar.Weight) Weight,'
      '       SUM(Prihod.Kol/Tovar.KolPerPak) KolInPak'
      
        'from NaklP,Prihod,Tovar left outer join Company on Tovar.Company' +
        'No=Company.CompanyNo'
      'where (NaklP.PostNo=:PostNo)         and'
      '      (NaklP.NaklNo=Prihod.NaklNo)   and'
      '      (Prihod.TovarNo=Tovar.TovarNo) and'
      '      (NaklP.DateNakl>=:DateBegin)   and'
      '      (NaklP.DateNakl<=:DateEnd)'
      'group by Company.CompanyName,Tovar.NameTovar'
      'order by Company.CompanyName,Tovar.NameTovar'
      ' '
      ' '
      ' '
      ' ')
    Left = 352
    Top = 8
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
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
    object quPrihodPostCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quPrihodPostNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrihodPostKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrihodPostSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 32
      Size = 9
    end
    object quPrihodPostLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
    object quPrihodPostWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quPrihodPostKolInPak: TBCDField
      FieldName = 'KolInPak'
      Precision = 32
      Size = 14
    end
  end
  object dsPrihodPost: TDataSource
    DataSet = quPrihodPost
    Left = 352
    Top = 56
  end
  object frxDBPrihodPost: TfrxDBDataset
    UserName = 'frxDBPrihodPost'
    CloseDataSource = False
    DataSource = dsPrihodPost
    Left = 352
    Top = 104
  end
  object frxReport10: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517859062500000000
    ReportOptions.LastChange = 38754.736225601860000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 520
    Top = 352
    Datasets = <
      item
        DataSet = frxDBPrihodPost
        DataSetName = 'frxDBPrihodPost'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779530000000001000
          Width = 472.441250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 68.031540000000010000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 309.921460000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 389.291590000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1056#177#1057#1033#1056#181#1056#1112' '#1056#187'.')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 468.661720000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027' '#1056#1108#1056#1110'.')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 230.551330000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 188.976500000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPrihodPost
        DataSetName = 'frxDBPrihodPost'
        RowCount = 0
        object Memo8: TfrxMemoView
          Left = 3.779530000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrihodPost."NameTovar"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 309.921460000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrihodPost."SummaIn"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 389.291590000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrihodPost."Liters"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 468.661720000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrihodPost."Weight"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 230.551330000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPrihodPost."Kol"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 309.921460000000000000
        Width = 718.110700000000000000
        object Memo12: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000022000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 309.921460000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."SummaIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 389.291590000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 468.661720000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 230.551330000000000000
          Top = 3.779530000000022000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."Kol">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBPrihodPost."CompanyName"'
        object Memo17: TfrxMemoView
          Left = 3.779530000000000000
          Width = 544.252320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrihodPost."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 230.551330000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Left = 3.779530000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 309.921460000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."SummaIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 389.291590000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."Liters">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 468.661720000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 230.551330000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodPost."Kol">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxUserDataset4: TfrxUserDataSet
    UserName = 'frxUserDataset4'
    OnCheckEOF = frxUserDataset4CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 752
    Top = 104
  end
  object quTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NameTovar'
      'from Tovar'
      'where TovarNo=:TovarNo')
    Left = 744
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 50
    end
  end
  object frxReport11: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517858877300000000
    ReportOptions.LastChange = 38756.469556909720000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport11GetValue
    Left = 584
    Top = 352
    Datasets = <
      item
        DataSet = frxUserDataset4
        DataSetName = 'frxUserDataset4'
      end
      item
        DataSet = frxDBSuperOtchetSotrudTovars
        DataSetName = 'frxDBSuperOtchetSotrudTovars'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object Header1: TfrxHeader
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 22.677180000000000000
          Width = 219.212740000000000000
          Height = 71.811070000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 22.677180000000000000
          Top = 71.811069999999970000
          Width = 30.088023137254890000
          Height = 49.133890000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo3: TfrxMemoView
          Left = 52.765203137254900000
          Top = 71.811069999999970000
          Width = 189.124716862745100000
          Height = 49.133890000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo5: TfrxMemoView
          Left = 268.346630000000000000
          Top = 71.811069999999970000
          Width = 90.708720000000040000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[TovarName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 385.512060000000000000
          Top = 71.811069999999970000
          Width = 72.510982961250040000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 458.023042961250000000
          Top = 71.811069999999970000
          Width = 67.331627038750030000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1027#1057#8216)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 219.212740000000000000
      end
      object MasterData1: TfrxMasterData
        Height = 34.015770000000010000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBSuperOtchetSotrudTovars
        DataSetName = 'frxDBSuperOtchetSotrudTovars'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Width = 30.088023140000000000
          Height = 30.236240000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 52.765203140000000000
          Width = 189.124716860000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSuperOtchetSotrudTovars."Name"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 268.346630000000000000
          Width = 27.212616000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellCountCurr]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 268.346630000000000000
          Top = 15.118120000000010000
          Width = 27.212616000000010000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellCountPrev]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 295.559246000000000000
          Width = 63.496104000000040000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[Cell1]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 295.559246000000000000
          Top = 15.118120000000010000
          Width = 63.496104000000040000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          HideZeros = True
          Memo.UTF8 = (
            '[CellPrev]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 385.512060000000000000
          Width = 72.510982961250040000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellRow]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 385.512060000000000000
          Top = 15.118120000000010000
          Width = 72.510982961250040000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellRowPrev]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 458.023042961250000000
          Width = 67.331627038750030000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSuperOtchetSotrudTovars."C0"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 458.023042961250000000
          Top = 15.118120000000010000
          Width = 67.331627038750030000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSuperOtchetSotrudTovars."P0"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 268.346630000000000000
        Vertical = True
        Width = 90.708719999999990000
        DataSet = frxUserDataset4
        DataSetName = 'frxUserDataset4'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 381.732530000000000000
        Vertical = True
        Width = 143.622140000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 75.590600000000000000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        object Memo17: TfrxMemoView
          Left = 23.195939020000000000
          Width = 149.921356670000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1057#8218#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 173.117295686274500000
          Width = 68.772624313725480000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 173.117295686274500000
          Top = 18.897650000000050000
          Width = 68.772624313725480000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 23.195939020000000000
          Top = 37.795300000000000000
          Width = 149.921356670000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1057#1026#1056#181#1056#1169#1057#8249#1056#1169#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 173.117295686274500000
          Top = 37.795300000000170000
          Width = 68.772624313725480000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 173.117295686274500000
          Top = 56.692950000000280000
          Width = 68.772624313725480000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 268.346630000000000000
          Width = 90.708720000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCell]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 268.346630000000000000
          Top = 18.897650000000050000
          Width = 90.708720000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellKol]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 268.346630000000000000
          Top = 37.795300000000050000
          Width = 90.708720000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellPrev]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 268.346630000000000000
          Top = 56.692950000000050000
          Width = 90.708720000000040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMCellKolPrev]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 385.512060000000000000
          Width = 72.510982961250040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMAllCell]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 458.023042961250000000
          Width = 67.331627038750030000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumC0]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 385.512060000000000000
          Top = 18.897650000000050000
          Width = 139.842610000000100000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 385.512060000000000000
          Top = 37.795300000000050000
          Width = 72.510982961250040000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMAllCellPrev]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 458.023042961250000000
          Top = 37.795300000000050000
          Width = 67.331627038750030000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumP0]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 385.512060000000000000
          Top = 56.692950000000050000
          Width = 139.842610000000100000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
    end
  end
  object frxDBSuperOtchetSotrudTovars: TfrxDBDataset
    UserName = 'frxDBSuperOtchetSotrudTovars'
    CloseDataSource = False
    DataSource = dsSuperOtchetSotrudTovars
    Left = 656
    Top = 104
  end
  object dsSuperOtchetSotrudTovars: TDataSource
    DataSet = spSuperOtchetSotrudTovars
    Left = 656
    Top = 56
  end
  object spSuperOtchetSotrudTovars: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SuperOtchetSotrudTovars'
    Left = 656
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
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
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 688
    Top = 352
  end
  object frxDBSotrud: TfrxDBDataset
    UserName = 'frxDBSotrud'
    CloseDataSource = False
    DataSet = quSotrud
    Left = 640
    Top = 328
  end
  object quDolgKEG: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklNo, Sum(CountKEGDolg) CountKEGDolg'
      'FROM'
      
        '(SELECT NaklR.NaklNo, Sum(RashodTara.Kol-ISNULL(KolSub,0)-ISNULL' +
        '(KolBreak,0)+ISNULL(KolAdd,0)) CountKEGDolg'
      'FROM NaklR, RashodTara, Tara'
      'WHERE NaklR.NaklNo =  RashodTara.NaklNo   AND'
      '      RashodTara.TaraNo = Tara.TaraNo     AND'
      '      Tara.TipTaraNo = 2                 AND'
      '      NaklR.SummaDolg > 0                 AND'
      '      NaklR.SotrudNo = :SotrudNo'
      'GROUP BY NaklR.NaklNo'
      'UNION ALL'
      'SELECT NaklR.NaklNo, -(FLOOR(Sum(NaklPToNaklR.Summa)/'
      '                       (SELECT Max(PrihodTara.Price)'
      '                        FROM PrihodTara, Tara'
      
        '                        WHERE NaklPToNaklR.NaklP_NaklNo =  Priho' +
        'dTara.NaklNo AND'
      
        '                              PrihodTara.TaraNo = Tara.TaraNo   ' +
        '             AND'
      
        '                              Tara.TipTaraNo = 3                ' +
        '          ))) CountKEGDolg'
      'FROM NaklR, NaklPToNaklR'
      'WHERE NaklR.NaklNo =  NaklPToNaklR.NaklR_NaklNo   AND'
      '      NaklR.SummaDolg > 0                         AND'
      '      NaklR.SotrudNo = :SotrudNo'
      'GROUP BY NaklR.NaklNo, NaklPToNaklR.NaklP_NaklNo) TTT'
      'GROUP BY NaklNo'
      'HAVING Sum(CountKEGDolg) > 0'
      '')
    Left = 576
    Top = 176
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quDolgKEGNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quDolgKEGCountKEGDolg: TBCDField
      FieldName = 'CountKEGDolg'
      Precision = 32
      Size = 0
    end
  end
  object quNaklRAddSub: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select HodkaM.DateHodka,PR.Name, PR.Address, PR.NameTovar, PR.Ko' +
        'lBreak,PR.SumBreak,Expeditors.ExpeditorName,'
      
        '       PR.KolSub,PR.SumSub,PR.KolAdd,PR.SumAdd,PR.TipName,Loader' +
        'sHodkaM.LoaderName,'
      '       PR.Kol,AT.KolFact, AT.DateTimeInsert   '
      'from '
      
        '  (select Post.Name, AddressPost.Address, NaklR.PostNo,NaklR.Add' +
        'ressNo, '
      
        '         Tovar.NameTovar, Tovar.TovarNo, TipReason.TipName,Hodka' +
        'D.HodkaNo,'
      
        '         SUM(ISNULL(Rashod.Kol,0)) Kol,  SUM(ISNULL(Rashod.KolAd' +
        'd,0)) KolAdd, SUM(ISNULL(Rashod.KolSub,0)) KolSub, SUM(ISNULL(Ra' +
        'shod.KolBreak,0)) KolBreak,'
      
        '         SUM( ISNULL(Rashod.KolAdd,0)   * CASE Rashod.TovarTip  ' +
        'when 1 then Rashod.PriceOut  when 2 then Rashod.SurPrice  when 3' +
        ' then Rashod.PriceOutFirst  end ) SumAdd,'
      
        '         SUM( ISNULL(Rashod.KolSub,0)   * CASE Rashod.TovarTip  ' +
        'when 1 then Rashod.PriceOut  when 2 then Rashod.SurPrice  when 3' +
        ' then Rashod.PriceOutFirst  end ) SumSub,'
      
        '         SUM( ISNULL(Rashod.KolBreak,0) * CASE Rashod.TovarTip  ' +
        'when 1 then Rashod.PriceOut  when 2 then Rashod.SurPrice  when 3' +
        ' then Rashod.PriceOutFirst  end ) SumBreak'
      ''
      '  from NaklR '
      '       join  Rashod  on NaklR.NaklNo=Rashod.NaklNo'
      '       join  Post on NaklR.PostNo=Post.PostNo'
      '       join  Tovar on Rashod.TovarNo = Tovar.TovarNo'
      '       left  join TipReason on Rashod.ReasonNo = TipReason.TipNo'
      
        '       join  AddressPost on (AddressPost.AddressNo=NaklR.Address' +
        'No and Post.PostNo = AddressPost.PostNo)'
      '       left  join HodkaD on  HodkaD.NaklNo = NaklR.NaklNo  '
      '  where NaklR.DateNakl   between :DateBegin and :DateEnd '
      
        '  group by Post.Name, AddressPost.Address, NaklR.PostNo,NaklR.Ad' +
        'dressNo, '
      
        '           Tovar.NameTovar, Tovar.TovarNo, TipReason.TipName, Ho' +
        'dkaD.HodkaNo'
      
        '  having (SUM(ISNULL(Rashod.KolAdd,0)) <>0) or (SUM(ISNULL(Rasho' +
        'd.KolSub,0)) <>0)   or (SUM(ISNULL(Rashod.KolBreak,0)) <> 0)'
      ' ) as PR'
      '     left  join HodkaM on PR.HodkaNo = HodkaM.HodkaNo'
      
        '     left  join Expeditors on HodkaM.ExpeditorNo = Expeditors.Ex' +
        'peditorNo'
      
        '     left  join LoadersHodkaM on HodkaM.LoaderNo = LoadersHodkaM' +
        '.LoaderNo  '
      
        '     left  join AssemblyTovar AT on (AT.HodkaNo=PR.HodkaNo and A' +
        'T.PostNo=PR.PostNo and AT.AddressNo=PR.AddressNo and AT.TovarNo ' +
        '= PR.TovarNo)'
      ''
      'order by  HodkaM.DateHodka,PR.Name, PR.Address,PR.NameTovar  ')
    Left = 856
    Top = 64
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
      end>
    object quNaklRAddSubDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quNaklRAddSubName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRAddSubAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRAddSubNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quNaklRAddSubKolBreak: TBCDField
      FieldName = 'KolBreak'
      Precision = 32
      Size = 3
    end
    object quNaklRAddSubSumBreak: TBCDField
      FieldName = 'SumBreak'
      Precision = 32
      Size = 9
    end
    object quNaklRAddSubExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quNaklRAddSubKolSub: TBCDField
      FieldName = 'KolSub'
      Precision = 32
      Size = 3
    end
    object quNaklRAddSubSumSub: TBCDField
      FieldName = 'SumSub'
      Precision = 32
      Size = 9
    end
    object quNaklRAddSubKolAdd: TBCDField
      FieldName = 'KolAdd'
      Precision = 32
      Size = 3
    end
    object quNaklRAddSubSumAdd: TBCDField
      FieldName = 'SumAdd'
      Precision = 32
      Size = 9
    end
    object quNaklRAddSubTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 30
    end
    object quNaklRAddSubLoaderName: TStringField
      FieldName = 'LoaderName'
      FixedChar = True
      Size = 50
    end
    object quNaklRAddSubKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quNaklRAddSubKolFact: TBCDField
      FieldName = 'KolFact'
      Precision = 18
      Size = 3
    end
    object quNaklRAddSubDateTimeInsert: TDateTimeField
      FieldName = 'DateTimeInsert'
    end
  end
  object dsNaklRAddSub: TDataSource
    DataSet = quNaklRAddSub
    Left = 864
    Top = 120
  end
  object frxDBNaklRAddSub: TfrxDBDataset
    UserName = 'frxDBNaklRAddSub'
    CloseDataSource = False
    DataSource = dsNaklRAddSub
    Left = 864
    Top = 168
  end
  object frxReport12: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42443.627225046290000000
    ReportOptions.LastChange = 42443.665322141200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 872
    Top = 224
    Datasets = <
      item
        DataSet = frxDBNaklRAddSub
        DataSetName = 'frxDBNaklRAddSub'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 500.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 256
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object PageHeader1: TfrxPageHeader
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -9
        Font.Name = 'Arial'
        Font.Style = []
        Height = 30.236240000000000000
        ParentFont = False
        Top = 18.897650000000000000
        Width = 1851.969700000000000000
        object Memo1: TfrxMemoView
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 45.354360000000000000
          Width = 41.574830000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1057#1026'/'#1056#1029)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 86.929190000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 132.283550000000000000
          Width = 132.283550000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 264.567100000000000000
          Width = 188.976500000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 453.543600000000000000
          Width = 226.771800000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 680.315400000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 725.669760000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470' '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 1345.512680000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108' '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 1239.685840000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183' '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 771.024120000000000000
          Width = 60.472480000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1056#1109#1056#8470' '#1057#1027#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 1285.040200000000000000
          Width = 60.472480000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1056#1030#1056#1109#1056#183' '#1057#1027#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 1390.867040000000000000
          Width = 60.472480000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108' '#1057#1027#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 1534.489180000000000000
          Width = 188.976500000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1057#8218#1057#1026#1056#1109#1056#187#1056#181#1057#1026' '#1057#1027#1056#1108#1056#187#1056#176#1056#1169#1056#176)
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 1058.268400000000000000
          Width = 181.417440000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 1723.465680000000000000
          Width = 56.692950000000010000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1057#1026#1056#1105' '#1057#1027#1056#177#1056#1109#1057#1026#1056#1108#1056#181)
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 1780.158630000000000000
          Width = 71.811070000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1057#1027#1056#177#1056#1109#1057#1026#1056#1108#1056#1105)
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 1451.339520000000000000
          Width = 83.149660000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8225#1056#1105#1056#1029#1056#176' '#1056#1029#1056#181#1057#1027#1056#1109#1056#1109#1057#8218#1056#1030'-'#1056#1105#1057#1039)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 109.606370000000000000
        Width = 1851.969700000000000000
        DataSet = frxDBNaklRAddSub
        DataSetName = 'frxDBNaklRAddSub'
        RowCount = 0
        object Memo6: TfrxMemoView
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'NaklNo'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."NaklNo"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 45.354360000000000000
          Width = 41.574830000000000000
          Height = 15.118120000000000000
          DataField = 'Nom'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."Nom"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 86.929190000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'DateNakl'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."DateNakl"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 132.283550000000000000
          Width = 132.283550000000000000
          Height = 15.118120000000000000
          DataField = 'Name'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."Name"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 264.567100000000000000
          Width = 188.976500000000000000
          Height = 15.118120000000000000
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."Address"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 453.543600000000000000
          Width = 226.771800000000000000
          Height = 15.118120000000000000
          DataField = 'NameTovar'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."NameTovar"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 680.315400000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'PriceOut'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."PriceOut"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 725.669760000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'KolBreak'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."KolBreak"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 1239.685840000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'KolSub'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."KolSub"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 1345.512680000000000000
          Width = 45.354360000000000000
          Height = 15.118120000000000000
          DataField = 'KolAdd'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."KolAdd"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 771.024120000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'SumBreak'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."SumBreak"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 1285.040200000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'SumSub'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."SumSub"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 1390.867040000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'SumAdd'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."SumAdd"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 1534.489180000000000000
          Width = 188.976500000000000000
          Height = 15.118120000000000000
          DataField = 'LoaderName'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."LoaderName"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 1058.268400000000000000
          Width = 181.417440000000000000
          Height = 15.118120000000000000
          DataField = 'ExpeditorName'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."ExpeditorName"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 1723.465680000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          DataField = 'KolFact'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."KolFact"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 1780.158630000000000000
          Width = 71.811070000000000000
          Height = 15.118120000000000000
          DataField = 'DateTimeInsert'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."DateTimeInsert"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 1451.339520000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          DataField = 'TipName'
          DataSet = frxDBNaklRAddSub
          DataSetName = 'frxDBNaklRAddSub'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Frame.Width = 0.500000000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBNaklRAddSub."TipName"]')
          ParentFont = False
        end
      end
    end
  end
  object frxXLSExport1: TfrxXLSExport
    FileName = #1054#1090#1095#1077#1090' '#1087#1086' '#1085#1077#1076#1086#1074#1086#1079#1072#1084
    UseFileCache = True
    ShowProgress = False
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = False
    EmptyLines = True
    Left = 872
    Top = 280
  end
  object quRashodPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Company.CompanyName,Tovar.NameTovar,'
      
        '              SUM((Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL' +
        '(Rashod.KolSub,0)+'
      
        '           ISNULL(Rashod.KolAdd,0) ) ) Kol,  SUM((Rashod.Kol-ISN' +
        'ULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '                                CASE Rashod.TovarTip'
      '                                 WHEN 1 THEN Rashod.PriceOut'
      '                                 WHEN 2 THEN Rashod.SurPrice'
      
        '                                 WHEN 3 THEN Rashod.PriceOutFirs' +
        't'
      '                                END) Summa,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Liters) Liters,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Weight) Weight,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))/Tovar.KolPerPak) KolInPak  /*,'
      '              CONVERT(Decimal(18,2)  ,'
      
        '              SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0' +
        ')+ISNULL(KolAdd,0))*CASE'
      
        '                       WHEN ISNULL(InfoParty.SurPriceIn,0)<>0 TH' +
        'EN InfoParty.SurPriceIn'
      '                       ELSE  InfoParty.PriceIn'
      '                      END)) SumIn */'
      
        'from NaklR, Rashod,InfoParty, Tovar left outer join Company on T' +
        'ovar.CompanyNo=Company.CompanyNo'
      'where (NaklR.PostNo=:PostNo)           and'
      '      (NaklR.NaklNo=Rashod.NaklNo)     and'
      '      (Rashod.TovarNo=Tovar.TovarNo)   and'
      '      (NaklR.DateNakl>=:DateBegin)     and'
      '      Rashod.TovarNo=InfoParty.TovarNo and'
      '      Rashod.PartyNo=InfoParty.PartyNo and'
      '      (NaklR.DateNakl<=:DateEnd)   and'
      '       NaklR.Buh in %_Buh  and'
      '       NaklR.VidNaklNo in %_VidNaklR'
      '       and %_Sotruds'
      'group by Company.CompanyName,Tovar.NameTovar'
      'order by Company.CompanyName,Tovar.NameTovar'
      ' '
      '')
    Macros = <
      item
        DataType = ftString
        Name = '_Buh'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_VidNaklR'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_Sotruds'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 96
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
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
  end
  object quRashodAddressPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select AddressPost.Address,Company.CompanyName,Tovar.NameTovar,'
      
        '              SUM((Rashod.Kol - ISNULL(Rashod.KolBreak,0)-ISNULL' +
        '(Rashod.KolSub,0)+'
      
        '           ISNULL(Rashod.KolAdd,0) ) ) Kol,  SUM((Rashod.Kol-ISN' +
        'ULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '                                CASE Rashod.TovarTip'
      '                                 WHEN 1 THEN Rashod.PriceOut'
      '                                 WHEN 2 THEN Rashod.SurPrice'
      
        '                                 WHEN 3 THEN Rashod.PriceOutFirs' +
        't'
      '                                END) Summa,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Liters) Liters,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Weight) Weight,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))/Tovar.KolPerPak) KolInPak  '
      ''
      
        'from NaklR,Rashod, AddressPost, Tovar left outer join Company on' +
        ' Tovar.CompanyNo=Company.CompanyNo'
      'where NaklR.PostNo=:PostNo           and'
      '           NaklR.NaklNo=Rashod.NaklNo     and'
      '           Rashod.TovarNo=Tovar.TovarNo   and'
      
        '           NaklR.DateNakl  between :DateBegin   AND  :DateEnd   ' +
        'and'
      '           NaklR.Buh in %_Buh  and'
      '           NaklR.VidNaklNo in %_VidNaklR  and'
      '           NaklR.AddressNo = AddressPost.AddressNo and'
      '           AddressPost.PostNo = :PostNo'
      '           and %_Sotruds'
      'group by AddressPost.Address,Company.CompanyName,Tovar.NameTovar'
      'order by AddressPost.Address,Company.CompanyName,Tovar.NameTovar'
      ' '
      '')
    Macros = <
      item
        DataType = ftString
        Name = '_Buh'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_VidNaklR'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '_Sotruds'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 176
    Top = 8
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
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
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
  end
  object dsRashodAddressPost: TDataSource
    DataSet = quRashodAddressPost
    Left = 176
    Top = 56
  end
  object frxDBRashodAddressPost: TfrxDBDataset
    UserName = 'frxDBRashodAddressPost'
    CloseDataSource = False
    DataSource = dsRashodAddressPost
    Left = 176
    Top = 104
  end
  object frxReport13: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517858877300000000
    ReportOptions.LastChange = 42703.467226018520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport11GetValue
    Left = 800
    Top = 352
    Datasets = <
      item
        DataSet = frxDBRashodAddressPost
        DataSetName = 'frxDBRashodAddressPost'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Left = 30.236240000000000000
          Top = 7.559059999999999000
          Width = 653.858690000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 22.677180000000000000
        Top = 109.606370000000000000
        Width = 1084.725110000000000000
        object Memo2: TfrxMemoView
          Left = 188.976500000000000000
          Top = 3.779529999999994000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 521.575140000000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 607.354038260000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 693.132936520000000000
          Top = 3.779529999999994000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1057#1039#1057#8240'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 773.324703480000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 859.103601740000000000
          Top = 3.779529999999994000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Top = 3.779529999999994000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1057#1026#1056#181#1056#1029#1056#1169)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 1084.725110000000000000
        Condition = '<frxDBRashodAddressPost."Address">'
        object Memo8: TfrxMemoView
          Width = 944.882500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."Address"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 234.330860000000000000
        Width = 1084.725110000000000000
        DataSet = frxDBRashodAddressPost
        DataSetName = 'frxDBRashodAddressPost'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 188.976500000000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDBRashodAddressPost
          DataSetName = 'frxDBRashodAddressPost'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 521.575140000000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDBRashodAddressPost
          DataSetName = 'frxDBRashodAddressPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."Kol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 607.354038260000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DataField = 'Summa'
          DataSet = frxDBRashodAddressPost
          DataSetName = 'frxDBRashodAddressPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."Summa"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 693.132936520000000000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          DataField = 'KolInPak'
          DataSet = frxDBRashodAddressPost
          DataSetName = 'frxDBRashodAddressPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."KolInPak"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 773.324703480000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DataField = 'Weight'
          DataSet = frxDBRashodAddressPost
          DataSetName = 'frxDBRashodAddressPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."Weight"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 859.103601740000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DataSet = frxDBRashodAddressPost
          DataSetName = 'frxDBRashodAddressPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."Liters"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          DataField = 'CompanyName'
          DataSet = frxDBRashodAddressPost
          DataSetName = 'frxDBRashodAddressPost'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBRashodAddressPost."CompanyName"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 1084.725110000000000000
        object Memo15: TfrxMemoView
          Width = 521.575140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 521.575140000000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 607.354038260000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 693.132936520000000000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."KolInPak">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 773.324703480000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Weight">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 859.103601740000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Liters">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 355.275820000000000000
        Width = 1084.725110000000000000
        object Memo21: TfrxMemoView
          Width = 521.575140000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 521.575140000000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 607.354038260000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 693.132936520000000000
          Width = 80.191766960000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."KolInPak">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 773.324703480000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Weight">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 859.103601740000000000
          Width = 85.778898260000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBRashodAddressPost."Liters">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
end
