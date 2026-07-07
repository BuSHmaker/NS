object fmPlanTradeRepresentativesReportDetails: TfmPlanTradeRepresentativesReportDetails
  Left = 69
  Top = 189
  Width = 864
  Height = 426
  Caption = 'fmPlanTradeRepresentativesReportDetails'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 856
    Height = 22
    AutoSize = True
    ButtonWidth = 28
    Caption = 'z'
    EdgeBorders = []
    Flat = True
    Images = dmDataModule.ImageList1
    TabOrder = 0
    object Label1: TLabel
      Left = 0
      Top = 0
      Width = 82
      Height = 22
      Caption = #1058#1086#1088#1075#1086#1074#1072#1103' '#1090#1086#1095#1082#1072':'
    end
    object ToolButton5: TToolButton
      Left = 82
      Top = 0
      Width = 21
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object Label2: TLabel
      Left = 103
      Top = 0
      Width = 15
      Height = 22
      Caption = #1058#1055
    end
    object ToolButton1: TToolButton
      Left = 118
      Top = 0
      Width = 28
      Caption = 'ToolButton1'
      ImageIndex = 3
      Style = tbsDivider
    end
    object ToolButton2: TToolButton
      Left = 146
      Top = 0
      Action = AcPrint
    end
    object ToolButton3: TToolButton
      Left = 174
      Top = 0
      Action = AcExit
      ParentShowHint = False
      ShowHint = True
    end
  end
  object grMain: TcxGrid
    Left = 0
    Top = 22
    Width = 856
    Height = 377
    Align = alClient
    TabOrder = 1
    object grMainView: TcxGridDBBandedTableView
      NavigatorButtons.ConfirmDelete = False
      DataController.DataSource = fmPlanTradeRepresentativesReport.dsPlanTRDetail
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skSum
          Column = grMainViewCntDalMonthFact
        end
        item
          Kind = skSum
          Column = grMainViewCntDalMonthPlan
        end
        item
          Kind = skSum
          Column = grMainViewCntDalVisitFact
        end
        item
          Kind = skSum
          Column = grMainViewCntDalVisitPlan
        end
        item
          Format = ',0.'
          Kind = skSum
          Column = grMainViewCntMonthFact
        end
        item
          Format = ',0.'
          Kind = skSum
          Column = grMainViewCntMonthPlan
        end
        item
          Kind = skSum
          Column = grMainViewCntVisitFact
        end
        item
          Kind = skSum
          Column = grMainViewCntVisitPlan
        end
        item
          Kind = skSum
        end
        item
          Kind = skSum
          Column = grMainViewSumVisitFact
        end
        item
          Kind = skSum
          Column = grMainViewSumVisitPlan
        end
        item
          Kind = skSum
          Column = grMainViewSumMonthFact
        end
        item
          Kind = skSum
          Column = grMainViewSumMonthPlan
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntDalMonthRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntDalVisitRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntMonthRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewCntVisitRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewSumMonthRate
        end
        item
          Format = '0.0'
          Kind = skAverage
          Column = grMainViewSumVisitRate
        end
        item
          Format = '0.00'
          Kind = skSum
          FieldName = 'SummaFV'
          Column = grMainViewSumVisitFact
        end
        item
          Format = '0'
          Kind = skCount
          Column = grMainViewNameTovar
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnGrouping = False
      OptionsCustomize.NestedBands = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderEndEllipsis = True
      OptionsView.Indicator = True
      Styles.Footer = fmPlanTradeRepresentativesReport.cxStyle1
      Bands = <
        item
          Caption = #1058#1086#1074#1072#1088
          Hidden = True
          Options.HoldOwnColumnsOnly = True
          Width = 300
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' '#1079#1072' '#1084#1077#1089#1103#1094
          Width = 200
        end
        item
          Caption = #1057#1091#1084#1084#1072' '#1079#1072' '#1084#1077#1089#1103#1094
          Width = 200
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' ('#1076#1072#1083') '#1079#1072' '#1084#1077#1089#1103#1094
          Width = 200
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
          Width = 200
        end
        item
          Caption = #1057#1091#1084#1084#1072' '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
          Width = 200
        end
        item
          Caption = #1050#1086#1083'-'#1074#1086' ('#1076#1072#1083') '#1079#1072' '#1087#1086#1089#1077#1097#1077#1085#1080#1077
          Width = 200
        end>
      object grMainViewNameTovar: TcxGridDBBandedColumn
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1072
        DataBinding.FieldName = 'NameTovar'
        Width = 300
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntMonthRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerKol'
        Options.Editing = False
        Width = 50
        Position.BandIndex = 1
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntMonthPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'KolP'
        Options.Editing = False
        Width = 75
        Position.BandIndex = 1
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntMonthFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'KolF'
        Options.Editing = False
        Width = 75
        Position.BandIndex = 1
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewSumMonthRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerSumma'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Width = 50
        Position.BandIndex = 2
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewSumMonthPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'SummaP'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Width = 75
        Position.BandIndex = 2
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewSumMonthFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'SummaF'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 75
        Position.BandIndex = 2
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewCntDalMonthRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerDal'
        PropertiesClassName = 'TcxButtonEditProperties'
        Properties.Buttons = <
          item
            Default = True
            Kind = bkEllipsis
          end>
        Properties.ReadOnly = True
        Width = 50
        Position.BandIndex = 3
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntDalMonthPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'DalP'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Width = 75
        Position.BandIndex = 3
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntDalMonthFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'DalF'
        Options.Editing = False
        Width = 75
        Position.BandIndex = 3
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewCntVisitRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerKolV'
        Options.Editing = False
        Width = 50
        Position.BandIndex = 4
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntVisitPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'KolPV'
        Options.Editing = False
        Width = 75
        Position.BandIndex = 4
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntVisitFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'KolFV'
        Options.Editing = False
        Width = 75
        Position.BandIndex = 4
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewSumVisitRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerSummaV'
        Options.Editing = False
        Width = 50
        Position.BandIndex = 5
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewSumVisitPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'SummaPV'
        Width = 75
        Position.BandIndex = 5
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewSumVisitFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'SummaFV'
        Width = 75
        Position.BandIndex = 5
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object grMainViewCntDalVisitRate: TcxGridDBBandedColumn
        Caption = '%'
        DataBinding.FieldName = 'PerDalV'
        Options.Editing = False
        Width = 50
        Position.BandIndex = 6
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object grMainViewCntDalVisitPlan: TcxGridDBBandedColumn
        Caption = #1087#1083#1072#1085
        DataBinding.FieldName = 'DalPV'
        Width = 75
        Position.BandIndex = 6
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object grMainViewCntDalVisitFact: TcxGridDBBandedColumn
        Caption = #1092#1072#1082#1090
        DataBinding.FieldName = 'DalFV'
        Width = 75
        Position.BandIndex = 6
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
    end
    object grMainLevel1: TcxGridLevel
      GridView = grMainView
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 608
    object AcExecute: TAction
      Caption = 'AcExecute'
      ImageIndex = 37
      ShortCut = 116
    end
    object AcPrint: TAction
      Caption = 'AcPrint'
      ImageIndex = 0
      OnExecute = AcPrintExecute
    end
    object AcExit: TAction
      Caption = 'AcExit'
      ImageIndex = 2
      OnExecute = AcExitExecute
    end
    object acDetails: TAction
      Caption = 'acDetails'
      ImageIndex = 1
      ShortCut = 114
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42283.502010219900000000
    ReportOptions.LastChange = 42283.546389583330000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 256
    Top = 144
    Datasets = <
      item
        DataSet = frxDBPlanDetail
        DataSetName = 'frxDBPlanDetail'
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
          Width = 642.520100000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[TradePointName]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 642.520100000000000000
          Width = 404.409710000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SotrudName]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBPlanDetail
        DataSetName = 'frxDBPlanDetail'
        RowCount = 0
        object Memo16: TfrxMemoView
          Width = 377.953000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPlanDetail."NameTovar"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 377.953000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataField = 'PerKol'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDetail."PerKol"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'KolP'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[frxDBPlanDetail."KolP"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 491.338900000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'KolF'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[frxDBPlanDetail."KolF"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 566.929499999999900000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataField = 'PerSumma'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDetail."PerSumma"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'SummaP'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[frxDBPlanDetail."SummaP"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'SummaF'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[frxDBPlanDetail."SummaF"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 755.906000000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataField = 'PerDal'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBPlanDetail."PerDal"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 793.701300000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'DalP'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[frxDBPlanDetail."DalP"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 869.291900000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'DalF'
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[frxDBPlanDetail."DalF"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 64.252010000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Width = 377.953000000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 377.953000000000000000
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
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#183#1056#176' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 566.929499999999900000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#183#1056#176' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 755.906000000000000000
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
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1169#1056#176#1056#187' '#1056#183#1056#176' '#1056#1112#1056#181#1057#1027#1057#1039#1057#8224)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 377.953000000000000000
          Top = 18.897650000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '%')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 415.748300000000000000
          Top = 18.897650000000000000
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
            #1056#1111#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 491.338900000000000000
          Top = 18.897650000000000000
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
            #1057#8222#1056#176#1056#1108#1057#8218)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 566.929499999999900000
          Top = 18.897650000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '%')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 604.724800000000000000
          Top = 18.897650000000000000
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
            #1056#1111#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 680.315400000000000000
          Top = 18.897650000000000000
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
            #1057#8222#1056#176#1056#1108#1057#8218)
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 755.906000000000000000
          Top = 18.897650000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '%')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 793.701300000000000000
          Top = 18.897650000000000000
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
            #1056#1111#1056#187#1056#176#1056#1029)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 869.291900000000000000
          Top = 18.897650000000000000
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
            #1057#8222#1056#176#1056#1108#1057#8218)
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        object Memo26: TfrxMemoView
          Left = 377.953000000000000000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBPlanDetail."KolP">,MasterData1) > 0,SUM(<frxDBPla' +
              'nDetail."KolF">,MasterData1)  /  SUM(<frxDBPlanDetail."KolP">,Ma' +
              'sterData1) *100 , 0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[SUM(<frxDBPlanDetail."KolP">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 491.338900000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[SUM(<frxDBPlanDetail."KolF">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 566.929499999999900000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBPlanDetail."SummaP">,MasterData1) > 0,SUM(<frxDBP' +
              'lanDetail."SummaF">,MasterData1)  /  SUM(<frxDBPlanDetail."Summa' +
              'P">,MasterData1) *100 , 0)]'
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[SUM(<frxDBPlanDetail."SummaP">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[SUM(<frxDBPlanDetail."SummaF">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Width = 377.953000000000000000
          Height = 22.677180000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo33: TfrxMemoView
          Left = 755.906000000000000000
          Width = 37.795300000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(SUM(<frxDBPlanDetail."DalP">,MasterData1) > 0,SUM(<frxDBPla' +
              'nDetail."DalF">,MasterData1)  /  SUM(<frxDBPlanDetail."DalP">,Ma' +
              'sterData1) *100 , 0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 793.701300000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[SUM(<frxDBPlanDetail."DalP">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 869.291900000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPlanDetail
          DataSetName = 'frxDBPlanDetail'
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
            '[SUM(<frxDBPlanDetail."DalF">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBPlanDetail: TfrxDBDataset
    UserName = 'frxDBPlanDetail'
    CloseDataSource = False
    DataSet = fmPlanTradeRepresentativesReport.spPlanTRDetail
    Left = 432
    Top = 152
  end
end
