object fmTPPlan: TfmTPPlan
  Left = 70
  Top = 196
  Width = 764
  Height = 656
  Caption = 'Plan of trade points'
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
    Width = 756
    Height = 81
    Align = alTop
    Caption = 'Plan Company'
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 81
    Width = 756
    Height = 80
    Align = alTop
    Caption = 'Plan Company Employee'
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 161
    Width = 756
    Height = 80
    Align = alTop
    Caption = 'Plan Employee Short'
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 0
    Top = 241
    Width = 756
    Height = 80
    Align = alTop
    Caption = 'Plan Employee Long'
    TabOrder = 3
  end
  object GroupBox5: TGroupBox
    Left = 0
    Top = 401
    Width = 756
    Height = 80
    Align = alTop
    Caption = 'Plan Trade Point'
    TabOrder = 4
  end
  object GroupBox6: TGroupBox
    Left = 0
    Top = 321
    Width = 756
    Height = 80
    Align = alTop
    Caption = 'Plan Tovar'
    TabOrder = 5
  end
  object spTPPlanCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TPPlanCompany'
    Left = 96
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
        Value = '(1,2)'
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
    Left = 272
    Top = 24
  end
  object frxDBTPPlanCompany: TfrxDBDataset
    UserName = 'frxDBdsTPPlanCompany'
    CloseDataSource = False
    DataSet = spTPPlanCompany
    Left = 472
    Top = 24
  end
  object frxTPPlan: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    EngineOptions.SilentMode = True
    EngineOptions.NewSilentMode = simSilent
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 41938.838426377300000000
    ReportOptions.LastChange = 42170.733299583330000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxTPPlanGetValue
    Left = 664
    Top = 32
    Datasets = <
      item
        DataSet = frxDBTPPlanEmployeeLong
        DataSetName = 'frxDBdsTPPlanEmployeeLong'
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
      VGuides.Strings = (
        '355,27582')
      object ReportTitle1: TfrxReportTitle
        Height = 41.574830000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Width = 718.110700000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118105350000000000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        DataSet = frxDBTPPlanEmployeeLong
        DataSetName = 'frxDBdsTPPlanEmployeeLong'
        RowCount = 0
        object Memo20: TfrxMemoView
          Left = 355.275820000000000000
          Width = 86.929133859999990000
          Height = 15.118105350000000000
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
            '[frxDBdsTPPlanEmployeeLong."SummaPlan"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 529.252320000000000000
          Width = 75.590543860000000000
          Height = 15.118105350000000000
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
            '[frxDBdsTPPlanEmployeeLong."KolPlan"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 442.323130000000000000
          Width = 86.929133860000000000
          Height = 15.118105350000000000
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
            '[frxDBdsTPPlanEmployeeLong."SummaRas"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 604.724856140000000000
          Width = 75.590543860000000000
          Height = 15.118105350000000000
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
            '[frxDBdsTPPlanEmployeeLong."KolRas"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 680.315400000000000000
          Width = 75.590548740000000000
          Height = 15.118105350000000000
          DataField = 'PercentKol'
          DataSet = frxDBTPPlanEmployeeLong
          DataSetName = 'frxDBdsTPPlanEmployeeLong'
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
            '[frxDBdsTPPlanEmployeeLong."PercentKol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Width = 355.275820000000000000
          Height = 15.118105350000000000
          StretchMode = smMaxHeight
          DataField = 'NameTovar'
          DataSet = frxDBTPPlanEmployeeLong
          DataSetName = 'frxDBdsTPPlanEmployeeLong'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsTPPlanEmployeeLong."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 468.661720000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 971.238422530000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 385.512060000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Width = 355.275820000000000000
          Height = 18.897650000000000000
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBdsTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 355.275820000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsTPPlanEmployeeLong."SummaPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo2: TfrxSysMemoView
          Left = 529.252320000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsTPPlanEmployeeLong."KolPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo5: TfrxSysMemoView
          Left = 442.323130000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsTPPlanEmployeeLong"SummaRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo6: TfrxSysMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsTPPlanEmployeeLong."KolRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo9: TfrxSysMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[100*SUM(<frxDBdsTPPlanEmployeeLong."KolRas">,MasterData1)/SUM(<' +
              'frxDBdsTPPlanEmployeeLong."KolPlan">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 173.858380000000000000
        Width = 755.906000000000000000
        Condition = '<frxDBdsTPPlanEmployeeLong."FIO">'
        KeepTogether = True
        StartNewPage = True
        object Memo31: TfrxMemoView
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBdsTPPlanEmployeeLong."FIO"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 343.937230000000000000
        Width = 755.906000000000000000
        object Memo32: TfrxMemoView
          Width = 355.275820000000000000
          Height = 18.897650000000000000
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBdsTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115' '#1056#1119#1056#1115' '#1056#1038#1056#1115#1056#1118#1056#160#1056#1032#1056#8221#1056#1116#1056#152#1056#1113#1056#1032':')
          ParentFont = False
        end
        object SysMemo12: TfrxSysMemoView
          Left = 355.275820000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."SummaPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo13: TfrxSysMemoView
          Left = 529.134199999999900000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."KolPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo16: TfrxSysMemoView
          Left = 442.205010000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."SummaRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo17: TfrxSysMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."KolRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo20: TfrxSysMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            
              '[100*SUM(<frxDBdsTPPlanEmployeeLong."KolRas">,MasterData1)/SUM(<' +
              'frxDBdsTPPlanEmployeeLong."KolPlan">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 30.236205830000000000
        Top = 83.149660000000000000
        Width = 755.906000000000000000
        object Memo5: TfrxMemoView
          Left = 355.275820000000000000
          Width = 173.858184720000000000
          Height = 15.118100470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 355.275820000000000000
          Top = 15.118120000000010000
          Width = 86.929133860000000000
          Height = 15.118095590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
          Left = 442.205010000000000000
          Top = 15.118120000000010000
          Width = 86.929133860000000000
          Height = 15.118095590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
          Left = 529.134200000000000000
          Width = 226.771800000000000000
          Height = 15.118100470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 680.315400000000000000
          Top = 15.118120000000010000
          Width = 75.590446220000000000
          Height = 15.118100470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#8217#1057#8249#1056#1111#1056#1109#1056#187#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 529.134200000000000000
          Top = 15.118095589999990000
          Width = 75.590543860000000000
          Height = 15.118144410000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 604.724800000000000000
          Top = 15.118120000000010000
          Width = 75.590543860000000000
          Height = 15.118095590000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 0.000117170000000000
          Width = 355.275702830000000000
          Height = 30.236205830000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 219.212740000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBdsTPPlanEmployeeLong."TradePoint"'
        object Memo19: TfrxMemoView
          Width = 755.906000000000000000
          Height = 22.677165350000000000
          StretchMode = smMaxHeight
          DataField = 'TradePoint'
          DataSet = frxDBTPPlanEmployeeLong
          DataSetName = 'frxDBdsTPPlanEmployeeLong'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight]
          Memo.UTF8 = (
            '[frxDBdsTPPlanEmployeeLong."TradePoint"]')
          ParentFont = False
          SuppressRepeated = True
          VAlign = vaCenter
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 302.362400000000000000
        Width = 755.906000000000000000
        object SysMemo3: TfrxSysMemoView
          Left = 355.275820000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."SummaPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo4: TfrxSysMemoView
          Left = 442.205010000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."SummaRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo7: TfrxSysMemoView
          Left = 529.134199999999900000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."KolPlan">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo8: TfrxSysMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            '[SUM(<frxDBdsTPPlanEmployeeLong."KolRas">,MasterData1)]')
          ParentFont = False
        end
        object SysMemo10: TfrxSysMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            
              '[100*SUM(<frxDBdsTPPlanEmployeeLong."KolRas">,MasterData1)/SUM(<' +
              'frxDBdsTPPlanEmployeeLong."KolPlan">,MasterData1)]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Width = 355.275820000000000000
          Height = 18.897650000000000000
          DataSet = frxDBTPPlanCompany
          DataSetName = 'frxDBdsTPPlanCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115' '#1056#1119#1056#1115' '#1056#1118#1056#1115#1056#167#1056#1113#1056#8226':')
          ParentFont = False
        end
      end
    end
  end
  object spTPPlanCompanyEmployee: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TPPlanCompanyEmployee'
    Left = 96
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
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@GroupEmployees'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftString
        Name = '@Employees'
        ParamType = ptInput
        Value = '(1,2,3)'
      end>
    object StringField1: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
      Size = 50
    end
    object BCDField1: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object BCDField2: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 2
    end
    object IntegerField1: TIntegerField
      FieldName = 'KolPosPlan'
    end
    object IntegerField2: TIntegerField
      FieldName = 'KolTradePointPlan'
    end
    object BCDField3: TBCDField
      FieldName = 'SummaRas'
      Precision = 32
      Size = 2
    end
    object BCDField4: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 2
    end
    object IntegerField3: TIntegerField
      FieldName = 'KolPosRas'
    end
    object IntegerField4: TIntegerField
      FieldName = 'KolTradePointRas'
    end
    object BCDField5: TBCDField
      FieldName = 'PercentSumma'
      Precision = 18
      Size = 2
    end
    object BCDField6: TBCDField
      FieldName = 'PercentPos'
      Precision = 18
      Size = 2
    end
    object BCDField7: TBCDField
      FieldName = 'PercentTradePoint'
      Precision = 18
      Size = 2
    end
    object spTPPlanCompanyEmployeeEmployeeNo: TIntegerField
      FieldName = 'EmployeeNo'
    end
    object spTPPlanCompanyEmployeeFIO: TStringField
      FieldName = 'FIO'
      FixedChar = True
      Size = 255
    end
  end
  object dsTPPlanCompanyEmployee: TDataSource
    DataSet = spTPPlanCompanyEmployee
    Left = 280
    Top = 104
  end
  object frxDBTPPlanCompanyEmployee: TfrxDBDataset
    UserName = 'frxDBdsTPPlanCompanyEmployee'
    CloseDataSource = False
    DataSet = spTPPlanCompanyEmployee
    Left = 472
    Top = 96
  end
  object spTPPlanEmployeeShort: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TPPlanEmployeeShort'
    Left = 96
    Top = 184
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
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@GroupEmployees'
        ParamType = ptInput
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@Employees'
        ParamType = ptInput
        Value = '(1,2,3,4,5,6)'
      end>
    object BCDField8: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object BCDField9: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 2
    end
    object IntegerField6: TIntegerField
      FieldName = 'KolTradePointPlan'
    end
    object BCDField10: TBCDField
      FieldName = 'SummaRas'
      Precision = 32
      Size = 2
    end
    object BCDField11: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 2
    end
    object IntegerField8: TIntegerField
      FieldName = 'KolTradePointRas'
    end
    object BCDField12: TBCDField
      FieldName = 'PercentSumma'
      Precision = 18
      Size = 2
    end
    object BCDField14: TBCDField
      FieldName = 'PercentTradePoint'
      Precision = 18
      Size = 2
    end
    object IntegerField9: TIntegerField
      FieldName = 'EmployeeNo'
    end
    object StringField3: TStringField
      FieldName = 'FIO'
      FixedChar = True
      Size = 255
    end
    object spTPPlanEmployeeShortNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
  end
  object dsTPPlanEmployeeShort: TDataSource
    DataSet = spTPPlanEmployeeShort
    Left = 280
    Top = 184
  end
  object frxDBTPPlanEmployeeShort: TfrxDBDataset
    UserName = 'frxDBdsTPPlanEmployeeShort'
    CloseDataSource = False
    DataSet = spTPPlanEmployeeShort
    Left = 472
    Top = 184
  end
  object spTPPlanEmployeeLong: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TPPlanEmployeeLong'
    Left = 96
    Top = 264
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
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@GroupEmployees'
        ParamType = ptInput
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@Employees'
        ParamType = ptInput
        Value = '(1,2,3,4,5)'
      end
      item
        DataType = ftInteger
        Name = '@Group'
        ParamType = ptInput
        Value = '0'
      end>
    object BCDField13: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object BCDField15: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 2
    end
    object BCDField16: TBCDField
      FieldName = 'SummaRas'
      Precision = 32
      Size = 2
    end
    object BCDField17: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 2
    end
    object BCDField18: TBCDField
      FieldName = 'PercentSumma'
      Precision = 18
      Size = 2
    end
    object IntegerField10: TIntegerField
      FieldName = 'EmployeeNo'
    end
    object StringField2: TStringField
      FieldName = 'FIO'
      FixedChar = True
      Size = 255
    end
    object StringField4: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spTPPlanEmployeeLongTradePoint: TStringField
      FieldName = 'TradePoint'
      FixedChar = True
      Size = 255
    end
    object spTPPlanEmployeeLongPercentKol: TBCDField
      FieldName = 'PercentKol'
      Precision = 18
      Size = 2
    end
  end
  object dsTPPlanEmployeeLong: TDataSource
    DataSet = spTPPlanEmployeeLong
    Left = 280
    Top = 264
  end
  object frxDBTPPlanEmployeeLong: TfrxDBDataset
    UserName = 'frxDBdsTPPlanEmployeeLong'
    CloseDataSource = False
    DataSet = spTPPlanEmployeeLong
    Left = 472
    Top = 264
  end
  object spTPPlanTradePoint: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TPPlanTradePoint'
    Left = 104
    Top = 424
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
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = '@TradePoints'
        ParamType = ptInput
        Value = '(1,2,3,4,5)'
      end>
    object spTPPlanTradePointNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spTPPlanTradePointTradePoint: TStringField
      FieldName = 'TradePoint'
      FixedChar = True
      Size = 255
    end
    object spTPPlanTradePointSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object spTPPlanTradePointKolPlan: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 2
    end
    object spTPPlanTradePointSummaRas: TBCDField
      FieldName = 'SummaRas'
      Precision = 32
      Size = 2
    end
    object spTPPlanTradePointKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 2
    end
    object spTPPlanTradePointPercentSumma: TBCDField
      FieldName = 'PercentSumma'
      Precision = 18
      Size = 2
    end
    object spTPPlanTradePointPercentKol: TBCDField
      FieldName = 'PercentKol'
      Precision = 18
      Size = 2
    end
    object spTPPlanTradePointKolPosTovar: TIntegerField
      FieldName = 'KolPosTovar'
    end
  end
  object dsTPPlanTradePoint: TDataSource
    DataSet = spTPPlanTradePoint
    Left = 288
    Top = 424
  end
  object frxDBTPPlanTradePoint: TfrxDBDataset
    UserName = 'frxDBdsTPPlanTradePoint'
    CloseDataSource = False
    DataSet = spTPPlanTradePoint
    Left = 480
    Top = 424
  end
  object frxDBTPPlanTovar: TfrxDBDataset
    UserName = 'frxDBdsTPPlanTovar'
    CloseDataSource = False
    DataSet = spTPPlanTovar
    Left = 480
    Top = 344
  end
  object spTPPlanTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.TPPlanTovar'
    Left = 104
    Top = 344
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
        Value = '(1,2,3,4,5)'
      end
      item
        DataType = ftWideString
        Name = '@Tovars'
        ParamType = ptInput
        Value = '(1,2,3,4,5,6,7,9,8,12,13,14)'
      end>
    object spTPPlanTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spTPPlanTovarTradePoint: TStringField
      FieldName = 'TradePoint'
      FixedChar = True
      Size = 255
    end
    object spTPPlanTovarSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      Precision = 32
      Size = 2
    end
    object spTPPlanTovarKolPlan: TBCDField
      FieldName = 'KolPlan'
      Precision = 32
      Size = 2
    end
    object spTPPlanTovarSummaRas: TBCDField
      FieldName = 'SummaRas'
      Precision = 32
      Size = 2
    end
    object spTPPlanTovarKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 2
    end
    object spTPPlanTovarPercentSumma: TBCDField
      FieldName = 'PercentSumma'
      Precision = 18
      Size = 2
    end
    object spTPPlanTovarPercentKol: TBCDField
      FieldName = 'PercentKol'
      Precision = 18
      Size = 2
    end
    object spTPPlanTovarKolTradePoint: TIntegerField
      FieldName = 'KolTradePoint'
    end
  end
  object dsTPPlanTovar: TDataSource
    DataSet = spTPPlanTovar
    Left = 288
    Top = 344
  end
end
