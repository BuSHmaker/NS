object fmInputPlanArticles: TfmInputPlanArticles
  Left = 6
  Top = 104
  Width = 790
  Height = 472
  Caption = #1055#1083#1072#1085' '#1087#1088#1086#1095#1080#1093' '#1076#1086#1093#1086#1076#1086#1074' '#1080' '#1079#1072#1090#1088#1072#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 42
    Width = 782
    Height = 396
    Align = alClient
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 780
      Height = 394
      Align = alClient
      DataSource = dsInputPlanArticles
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = [fsBold]
      FooterRowCount = 1
      FrozenCols = 1
      ParentFont = False
      PopupMenu = PopupMenu1
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnDblClick = acSelectExecute
      OnGetCellParams = DBGridEh1GetCellParams
      Columns = <
        item
          EditButtons = <>
          FieldName = 'DESCR'
          Footer.Alignment = taRightJustify
          Footer.Value = #1048#1090#1086#1075#1086':'
          Footer.ValueType = fvtStaticText
          Footers = <>
          ReadOnly = True
          Title.Caption = #1057#1090#1072#1090#1100#1080' '#1076#1086#1093#1086#1076#1086#1074' '#1080' '#1079#1072#1090#1088#1072#1090
          Width = 300
        end
        item
          EditButtons = <>
          FieldName = 'SummaPred'
          Footer.ValueType = fvtStaticText
          Footers = <>
          ReadOnly = True
          Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090
          Width = 84
        end
        item
          EditButtons = <>
          FieldName = 'SummaPlanPred'
          Footer.ValueType = fvtStaticText
          Footers = <>
          ReadOnly = True
          Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085
          Width = 73
        end
        item
          EditButtons = <>
          FieldName = 'PercentPred'
          Footer.ValueType = fvtStaticText
          Footers = <>
          Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|% '#1074#1099#1087#1086#1083'- '#1085#1077#1085#1080#1103
        end
        item
          EditButtons = <>
          FieldName = 'SummaCurr'
          Footer.ValueType = fvtStaticText
          Footers = <>
          ReadOnly = True
          Title.Caption = #1058#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090
          Width = 79
        end
        item
          Color = clBtnFace
          EditButtons = <>
          FieldName = 'SummaPlan'
          Footer.ValueType = fvtStaticText
          Footers = <>
          Title.Caption = #1058#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085
          Width = 81
        end
        item
          EditButtons = <>
          FieldName = 'PercentCurr'
          Footer.ValueType = fvtStaticText
          Footers = <>
          Title.Caption = #1058#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|% '#1074#1099#1087#1086#1083'- '#1085#1077#1085#1080#1103
        end>
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 782
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 778
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 765
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 60
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Action = acSelect
      end
      object ToolButton2: TToolButton
        Left = 60
        Top = 0
        Action = acPrint
      end
      object ToolButton1: TToolButton
        Left = 120
        Top = 0
        Action = acExit
      end
    end
  end
  object spInputPlanArticles: TStoredProc
    CachedUpdates = True
    AfterPost = spInputPlanArticlesAfterPost
    OnCalcFields = spInputPlanArticlesCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanArticles'
    UpdateObject = UpdateSQL1
    Left = 448
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
      end>
    object spInputPlanArticlesGroupArticleID: TSmallintField
      FieldName = 'GroupArticleID'
    end
    object spInputPlanArticlesDESCR: TStringField
      FieldName = 'DESCR'
      FixedChar = True
      Size = 100
    end
    object spInputPlanArticlesParentArticleID: TSmallintField
      FieldName = 'ParentArticleID'
    end
    object spInputPlanArticlesSummaPred: TBCDField
      FieldName = 'SummaPred'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanArticlesSummaCurr: TBCDField
      FieldName = 'SummaCurr'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanArticlesSummaPlan: TBCDField
      FieldName = 'SummaPlan'
      OnChange = spInputPlanArticlesSummaPlanChange
      DisplayFormat = '#,##0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanArticlesSummaPlanPred: TBCDField
      FieldName = 'SummaPlanPred'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanArticlesLevelNo: TIntegerField
      FieldName = 'LevelNo'
    end
    object spInputPlanArticlesArticleID: TSmallintField
      FieldName = 'ArticleID'
    end
    object spInputPlanArticlesExistChild: TBooleanField
      FieldName = 'ExistChild'
    end
    object spInputPlanArticlesPercentPrev: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentPred'
      DisplayFormat = '0.00'
      Calculated = True
    end
    object spInputPlanArticlesPercentCurr: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentCurr'
      DisplayFormat = '0.00'
      Calculated = True
    end
  end
  object dsInputPlanArticles: TDataSource
    DataSet = spInputPlanArticles
    Left = 448
    Top = 165
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 608
    Top = 157
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acSelect: TAction
      Caption = #1044#1074#1080#1078#1077#1085#1080#1077
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acSelectExecute
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 448
    Top = 218
  end
  object quUpdatePlan: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists(select * from Budget_PlanArticles where DatePlan=:Date' +
        'Plan and ArticleID=:ArticleID)'
      ' begin'
      '  update Budget_PlanArticles set SummaPlan=:SummaPlan'
      '  where DatePlan  = :DatePlan and'
      '        ArticleID = :ArticleID'
      ' end'
      'else'
      ' begin'
      '  insert into Budget_PlanArticles'
      '   (DatePlan,ArticleID,SummaPlan)'
      '  values'
      '   (:DatePlan,:ArticleID,:SummaPlan)'
      ' end;')
    Left = 320
    Top = 120
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'ArticleID'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'SummaPlan'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'ArticleID'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'ArticleID'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'SummaPlan'
        ParamType = ptInput
      end>
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dsInputPlanArticles
    Left = 592
    Top = 250
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38853.620701006940000000
    ReportOptions.LastChange = 38853.685530682870000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 536
    Top = 218
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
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
        Width = 718.009912533333200000
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Top = 7.559060000000000000
          Width = 710.551640000000000000
          Height = 45.354360000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 302.362400000000000000
        Width = 718.009912533333200000
        object Memo18: TfrxMemoView
          Left = 264.567100000000000000
          Width = 79.369983540000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaPred]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 343.937230000000000000
          Width = 79.369983540000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaPlanPred]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 423.307360000000000000
          Width = 68.031393540000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[PercentPred]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 491.338900000000000000
          Width = 79.369983540000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaCurr]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 570.709030000000000000
          Width = 79.369983540000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaPlan]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 650.079160000000000000
          Width = 68.031393540000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[PercentCurr]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115':')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 56.692950000000000000
        Top = 105.826840000000000000
        Width = 718.009912533333200000
        object Memo2: TfrxMemoView
          Width = 264.567100000000000000
          Height = 56.692950000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#176#1057#8218#1057#1034#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 264.567100000000000000
          Width = 226.771653540000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[PrevMonth]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 491.338900000000000000
          Width = 226.771653540000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CurrMonth]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 264.567100000000000000
          Top = 30.236240000000000000
          Width = 79.369983540000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#8222#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 343.937230000000000000
          Top = 30.236240000000000000
          Width = 79.369983540000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1111#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 423.307360000000000000
          Top = 30.236240000000000000
          Width = 68.031393540000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1030#1057#8249#1056#1111'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 491.338900000000000000
          Top = 30.236240000000000000
          Width = 79.369983540000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1057#8222#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 570.709030000000000000
          Top = 30.236240000000000000
          Width = 79.369983540000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1111#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 650.079160000000000000
          Top = 30.236240000000000000
          Width = 68.031393540000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1030#1057#8249#1056#1111'.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 718.009912533333200000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo11: TfrxMemoView
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."DESCR"]')
        end
        object Memo12: TfrxMemoView
          Left = 264.567100000000000000
          Width = 79.369983540000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."SummaPred"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 343.937230000000000000
          Width = 79.369983540000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."SummaPlanPred"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 423.307360000000000000
          Width = 68.031393540000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."PercentPred"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 491.338900000000000000
          Width = 79.369983540000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."SummaCurr"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 570.709030000000000000
          Width = 79.369983540000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."SummaPlan"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 650.079160000000000000
          Width = 68.031393540000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[frxDBDataset1."PercentCurr"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 408
    Top = 274
    object N1: TMenuItem
      Action = acSelect
    end
    object N2: TMenuItem
      Action = acPrint
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N3: TMenuItem
      Action = acExit
    end
  end
end
