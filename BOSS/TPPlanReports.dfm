object fmTPPlanReports: TfmTPPlanReports
  Left = 485
  Top = 302
  Width = 786
  Height = 631
  Caption = 'TP Plan Reports'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 778
    Height = 97
    Align = alTop
    Caption = 'Plan Company'
    TabOrder = 0
  end
  object spTPPlanCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TPPlanCompany'
    Left = 56
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@MonthNo'
        ParamType = ptInput
        Value = 2
      end
      item
        DataType = ftSmallint
        Name = '@YearNo'
        ParamType = ptInput
        Value = 2014
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
        Value = '(1,2,5)'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spTPPlanCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
      Size = 50
    end
    object spTPPlanCompanySummaPlan: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object spTPPlanCompanyKolPlan: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 2
    end
    object spTPPlanCompanyKolPosPlan: TIntegerField
      FieldName = 'KolPosPlan'
    end
    object spTPPlanCompanyKolTradePointPlan: TIntegerField
      FieldName = 'KolTradePointPlan'
    end
    object spTPPlanCompanySummaRas: TBCDField
      FieldName = 'SummaRas'
      Precision = 32
      Size = 2
    end
    object spTPPlanCompanyKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 2
    end
    object spTPPlanCompanyKolPosRas: TIntegerField
      FieldName = 'KolPosRas'
    end
    object spTPPlanCompanyKolTradePointRas: TIntegerField
      FieldName = 'KolTradePointRas'
    end
    object spTPPlanCompanyPercentSumma: TBCDField
      FieldName = 'PercentSumma'
      Precision = 18
      Size = 2
    end
    object spTPPlanCompanyPercentPos: TBCDField
      FieldName = 'PercentPos'
      Precision = 18
      Size = 2
    end
    object spTPPlanCompanyPercentTradePoint: TBCDField
      FieldName = 'PercentTradePoint'
      Precision = 18
      Size = 2
    end
  end
  object dsTPPlanCompany: TDataSource
    DataSet = spTPPlanCompany
    Left = 232
    Top = 24
  end
  object frxDBTPPlanCompany: TfrxDBDataset
    UserName = 'frxDBTPPlanCompany'
    CloseDataSource = False
    DataSource = dsTPPlanCompany
    Left = 432
    Top = 24
  end
  object frxTPPlanCompany: TfrxReport
    Version = '3.20'
    DataSet = frxDBTPPlanCompany
    DataSetName = 'frxDBTPPlanCompany'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    EngineOptions.SilentMode = True
    EngineOptions.NewSilentMode = simSilent
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38657.703537581000000000
    ReportOptions.LastChange = 41938.778369953700000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 640
    Top = 24
    Datasets = <
      item
      end
      item
      end
      item
        DataSet = frxDBTPPlanCompany
        DataSetName = 'frxDBTPPlanCompany'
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
      Columns = 1
      ColumnWidth = 190.000000000000000000
      ColumnPositions.Strings = (
        '0')
      HGuides.Strings = (
        '340,1577'
        '593,38621')
      VGuides.Strings = (
        '204,09462'
        '22,67718'
        '291,02381'
        '377,953'
        '442,20501'
        '506,45702')
      object ReportTitle1: TfrxReportTitle
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo25: TfrxMemoView
          Left = 245.669450000000000000
          Top = 11.338590000000000000
          Width = 510.236550000000000000
          Height = 22.677180000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1119#1056#187#1056#176#1056#1029'-'#1057#8222#1056#176#1056#1108#1057#8218#1056#1029#1057#8249#1056#8470' '#1056#176#1056#1029#1056#176#1056#187#1056#1105#1056#183' '#1056#1111#1056#1109' '#1056#177#1057#1026#1056#181#1056#1029#1056#1169#1056#176#1056#1112' '#1056#183#1056#176'  [' +
              'Month]  [Year] '#1056#1110#1056#1109#1056#1169#1056#176)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 60.472480000000000000
        Top = 90.708720000000000000
        Width = 1046.929810000000000000
        object Memo28: TfrxMemoView
          Left = 22.559060000000000000
          Width = 181.417322830000000000
          Height = 60.472445830000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 204.094620000000000000
          Width = 302.362204720000000000
          Height = 22.677160470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 204.094620000000000000
          Top = 22.677180000000010000
          Width = 86.929133860000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 291.023810000000000000
          Top = 22.677180000000010000
          Width = 86.929133860000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 506.457020000000000000
          Width = 302.362204720000000000
          Height = 22.677160470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 808.819420000000000000
          Width = 238.110236220000000000
          Height = 22.677160470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#8217#1057#8249#1056#1111#1056#1109#1056#187#1056#1029#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 377.953000000000000000
          Top = 22.677180000000010000
          Width = 64.251968500000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 442.205010000000000000
          Top = 22.677180000000010000
          Width = 64.251968500000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1057#8230' '
            #1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 506.457020000000000000
          Top = 22.677180000000010000
          Width = 86.929133860000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 593.386210000000000000
          Top = 22.677180000000010000
          Width = 86.929133860000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 680.315400000000000000
          Top = 22.677179999999990000
          Width = 64.251968500000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 744.567410000000000000
          Top = 22.677180000000010000
          Width = 64.251968500000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1057#8230' '
            #1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 808.819420000000000000
          Top = 22.677180000000010000
          Width = 79.370078740000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 888.189550000000000000
          Top = 22.677180000000010000
          Width = 79.370078740000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1056#1111#1056#1109#1056#183#1056#1105#1057#8224#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 967.559680000000000000
          Top = 22.677180000000010000
          Width = 79.370078740000000000
          Height = 37.795275590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109
            #1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1057#8230' '
            #1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 211.653680000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBTPPlanCompany
        DataSetName = 'frxDBTPPlanCompany'
        RowCount = 0
        Stretched = True
        object Memo13: TfrxMemoView
          Left = 22.559060000000000000
          Width = 181.417322830000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          DataField = 'CompanyName'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."CompanyName"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 204.094620000000000000
          Width = 86.929133860000000000
          Height = 22.677165350000000000
          DataField = 'SummaPlan'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."SummaPlan"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 291.023810000000000000
          Width = 86.929133860000000000
          Height = 22.677165350000000000
          DataField = 'KolPlan'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."KolPlan"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 377.953000000000000000
          Width = 64.251968500000000000
          Height = 22.677165350000000000
          DataField = 'KolPosPlan'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."KolPosPlan"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 442.205010000000000000
          Width = 64.251968500000000000
          Height = 22.677165350000000000
          DataField = 'KolTradePointPlan'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."KolTradePointPlan"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 506.457020000000000000
          Width = 86.929133860000000000
          Height = 22.677165350000000000
          DataField = 'SummaRas'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."SummaRas"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 593.386210000000000000
          Width = 86.929133860000000000
          Height = 22.677165350000000000
          DataField = 'KolRas'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."KolRas"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 680.315400000000000000
          Width = 64.251968500000000000
          Height = 22.677165350000000000
          DataField = 'KolPosRas'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."KolPosRas"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 744.567410000000000000
          Width = 64.251968500000000000
          Height = 22.677165350000000000
          DataField = 'KolTradePointRas'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."KolTradePointRas"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 808.819420000000000000
          Width = 79.370078740000000000
          Height = 22.677165350000000000
          DataField = 'PercentSumma'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."PercentSumma"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 888.189550000000000000
          Width = 79.370078740000000000
          Height = 22.677165350000000000
          DataField = 'PercentPos'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."PercentPos"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 967.559680000000000000
          Width = 79.370078740000000000
          Height = 22.677165350000000000
          DataField = 'PercentTradePoint'
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTPPlanCompany."PercentTradePoint"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 45.354360000000000000
        Top = 294.803340000000000000
        Width = 1046.929810000000000000
        object Memo46: TfrxMemoView
          Left = 26.338590000000000000
          Width = 177.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 204.094620000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."SummaPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 291.023810000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."KolPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 377.953000000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."KolPosPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo4: TfrxSysMemoView
          Left = 442.205010000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."KolTradePointPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo5: TfrxSysMemoView
          Left = 506.457020000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."SummaRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo6: TfrxSysMemoView
          Left = 593.386210000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."KolRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo7: TfrxSysMemoView
          Left = 680.315400000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."KolPosRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo8: TfrxSysMemoView
          Left = 744.567410000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBTPPlanCompany."KolTradePointRas">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
end
