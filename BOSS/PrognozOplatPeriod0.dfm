object fmPrognozOplatPeriod: TfmPrognozOplatPeriod
  Left = 18
  Top = 29
  Width = 748
  Height = 511
  Caption = #1055#1088#1086#1075#1085#1086#1079' '#1086#1087#1083#1072#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 740
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 736
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 723
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      DesignSize = (
        723
        22)
      object deDateBegin: TDateEdit
        Left = 0
        Top = 0
        Width = 89
        Height = 22
        Hint = #1044#1072#1090#1072' '#1085#1072#1095#1072#1083#1072
        Ctl3D = True
        NumGlyphs = 2
        ParentCtl3D = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
      end
      object ToolButton3: TToolButton
        Left = 89
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object deDateEnd: TDateEdit
        Left = 97
        Top = 0
        Width = 89
        Height = 22
        Hint = #1044#1072#1090#1072' '#1082#1086#1085#1094#1072
        NumGlyphs = 2
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
      end
      object ToolButton2: TToolButton
        Left = 186
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object ComboEdit1: TComboEdit
        Left = 194
        Top = 0
        Width = 360
        Height = 22
        Hint = #1055#1086#1076#1088#1072#1079#1076#1077#1083#1077#1085#1080#1103
        DirectInput = False
        GlyphKind = gkDropDown
        Anchors = [akLeft, akTop, akRight]
        NumGlyphs = 1
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        Text = 'ComboEdit1'
        OnButtonClick = ComboEdit1ButtonClick
      end
      object ToolButton5: TToolButton
        Left = 554
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 562
        Top = 0
        Action = acCount
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton6: TToolButton
        Left = 585
        Top = 0
        Caption = #1055#1077#1095#1072#1090#1100' '#1089#1074#1105#1088#1085#1091#1090#1086#1075#1086' '#1086#1090#1095#1077#1090#1072
        DropdownMenu = PopupMenu3
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        Style = tbsDropDown
      end
      object ToolButton7: TToolButton
        Left = 621
        Top = 0
        Action = acExportToExcel
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton8: TToolButton
        Left = 644
        Top = 0
        Action = acExporttoExcelExt
      end
      object ToolButton9: TToolButton
        Left = 667
        Top = 0
        Action = acExportExcelGroupByPoint
      end
      object ToolButton4: TToolButton
        Left = 690
        Top = 0
        Action = acExit
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 458
    Width = 740
    Height = 19
    Panels = <
      item
        Width = 400
      end
      item
        Width = 50
      end>
    object ProgressBar1: TProgressBar
      Left = 0
      Top = 2
      Width = 400
      Height = 17
      TabOrder = 0
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 28
    Width = 740
    Height = 430
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 2
    TabStop = False
    object TabSheet1: TTabSheet
      Caption = #1057#1074#1077#1088#1085#1091#1090#1086
      object RxDBGrid2: TDBGridEh
        Left = 0
        Top = 0
        Width = 732
        Height = 402
        Align = alClient
        DataSource = dsPrognozGroup
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        PopupMenu = PopupMenu1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnDblClick = acInfoExecute
        OnGetBtnParams = RxDBGrid2GetBtnParams
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 1
      object RxDBGrid1: TDBGridEh
        Left = 0
        Top = 0
        Width = 732
        Height = 402
        Align = alClient
        DataSource = dsPrognoz
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        PopupMenu = PopupMenu2
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnGetBtnParams = RxDBGrid1GetBtnParams
      end
    end
    object TabSheet3: TTabSheet
      Caption = #1055#1088#1086#1075#1085#1086#1079' '#1087#1086#1089#1090#1091#1087#1083#1077#1085#1080#1103' '#1076#1077#1085#1077#1075
      ImageIndex = 2
      TabVisible = False
      object DBGrid1: TDBGrid
        Left = 0
        Top = 0
        Width = 732
        Height = 409
        Align = alClient
        DataSource = DSPostupOplat
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
      end
    end
    object TabSheet4: TTabSheet
      Caption = #1056#1072#1079#1074#1105#1088#1085#1091#1090#1086' 2'
      ImageIndex = 3
      object cxGrid1: TcxGrid
        Left = 0
        Top = 0
        Width = 732
        Height = 402
        Align = alClient
        TabOrder = 0
        object cxGrid1DBTableView1: TcxGridDBTableView
          NavigatorButtons.ConfirmDelete = False
          DataController.DataSource = dsPrognoz
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsSelection.CellSelect = False
          OptionsView.CellEndEllipsis = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.Indicator = True
          Styles.Footer = dmDataModule.cxStyle2
          Styles.Group = dmDataModule.cxStyle1
        end
        object cxGrid1Level1: TcxGridLevel
          Caption = #1055#1088#1086#1075#1085#1086#1079' '#1086#1087#1083#1072#1090
          GridView = cxGrid1DBTableView1
        end
      end
      object cxButton1: TcxButton
        Left = 640
        Top = 8
        Width = 65
        Height = 17
        Caption = #1044#1077#1081#1089#1090#1074#1080#1103
        TabOrder = 1
        DropDownMenu = PopupMenu4
        Kind = cxbkDropDown
      end
    end
    object TabSheet5: TTabSheet
      Caption = 'TabSheet5'
      ImageIndex = 4
      object DBGrid2: TDBGrid
        Left = 0
        Top = 0
        Width = 732
        Height = 402
        Align = alClient
        DataSource = DataSource1
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
      end
    end
  end
  object clbPoints: TCheckListBox
    Left = 208
    Top = 64
    Width = 121
    Height = 97
    ItemHeight = 13
    TabOrder = 3
    Visible = False
    OnExit = clbPointsExit
    OnKeyDown = clbPointsKeyDown
  end
  object mdPrognoz: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdPrognozFilterRecord
    Left = 136
    Top = 104
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 96
    Top = 384
    object acCount: TAction
      Caption = 'acCount'
      Hint = #1047#1072#1087#1091#1089#1090#1080#1090#1100' '#1085#1072' '#1074#1099#1087#1086#1083#1085#1077#1085#1080#1077
      ImageIndex = 1
      OnExecute = acCountExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acOnlyTovarKredit: TAction
      Caption = #1058#1086#1083#1100#1082#1086' '#1087#1072#1088#1090#1085#1077#1088#1099' '#1089' '#1090#1086#1074#1072#1088#1085#1099#1084' '#1082#1088#1077#1076#1080#1090#1086#1084
      OnExecute = acOnlyTovarKreditExecute
    end
    object acOnlyTovarKreditDetail: TAction
      Caption = #1058#1086#1083#1100#1082#1086' '#1087#1072#1088#1090#1085#1077#1088#1099' '#1089' '#1090#1086#1074#1072#1088#1085#1099#1084' '#1082#1088#1077#1076#1080#1090#1086#1084
      OnExecute = acOnlyTovarKreditDetailExecute
    end
    object acPrintGroup: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1089#1074#1105#1088#1085#1091#1090#1086#1075#1086' '#1086#1090#1095#1077#1090#1072
      Hint = #1055#1077#1095#1072#1090#1100' '#1089#1078#1072#1090#1086#1075#1086' '#1086#1090#1095#1105#1090#1072
      ImageIndex = 0
      OnExecute = acPrintGroupExecute
    end
    object acInfo: TAction
      Caption = 'acInfo'
      Hint = #1048#1085#1092#1086#1088#1084#1072#1094#1080#1103' '#1087#1086' '#1082#1083#1080#1077#1085#1090#1091
      OnExecute = acInfoExecute
    end
    object acPrintDetails: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1088#1072#1079#1074#1105#1088#1085#1091#1090#1086#1075#1086' '#1086#1090#1095#1077#1090#1072
      Hint = #1055#1077#1095#1072#1090#1100' '#1088#1072#1079#1074#1105#1088#1085#1091#1090#1086#1075#1086' '#1086#1090#1095#1105#1090#1072
      OnExecute = acPrintDetailsExecute
    end
    object acPrintExport: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1086#1090#1095#1077#1090#1072' '#1076#1083#1103' '#1101#1082#1089#1087#1086#1088#1090#1072
      Hint = #1055#1077#1095#1072#1090#1100' '#1073#1077#1079' '#1096#1072#1087#1082#1080
      OnExecute = acPrintExportExecute
    end
    object acExportToExcel: TAction
      Caption = 'acExportToExcel'
      Hint = #1069#1082#1089#1087#1086#1088#1090' '#1090#1072#1073#1083#1080#1094#1099' '#1074' MSExcel'
      ImageIndex = 21
      OnExecute = ToolButton7Click
    end
    object acExporttoExcelExt: TAction
      Caption = 'acExporttoExcelExt'
      Hint = #1069#1082#1089#1087#1086#1088#1090' '#1074' EXCEL '#1088#1072#1079#1096#1080#1088#1077#1085#1085#1099#1081
      ImageIndex = 22
      OnExecute = acExporttoExcelExtExecute
    end
    object acExportExcelGroupByPoint: TAction
      Caption = #1057#1073#1088#1086#1089' '#1074' Excel '#1089#1074#1077#1088#1085#1091#1090#1086' '#1087#1086' '#1092#1080#1083#1080#1072#1083#1072#1084
      Hint = #1069#1082#1089#1087#1086#1088#1090' '#1089#1074#1077#1088#1085#1091#1090#1086' '#1087#1086' '#1092#1080#1083#1080#1072#1083#1072#1084
      ImageIndex = 21
      OnExecute = acExportExcelGroupByPointExecute
    end
    object acPrintPlanPlat: TAction
      Caption = #1055#1083#1072#1085' '#1086#1087#1083#1072#1090' '#1089#1074#1077#1088#1085#1091#1090#1086
      OnExecute = acPrintPlanPlatExecute
    end
    object acPrintPlanPlatDetail: TAction
      Caption = #1055#1083#1072#1085' '#1086#1087#1083#1072#1090' '#1088#1072#1079#1074#1077#1088#1085#1091#1090#1086
      OnExecute = acPrintPlanPlatDetailExecute
    end
  end
  object dsPrognoz: TDataSource
    DataSet = mdPrognoz
    Left = 136
    Top = 144
  end
  object spPrognozOplatEx: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrognozOplatEx'
    Left = 96
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.2005'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2005'
      end>
    object spPrognozOplatExPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spPrognozOplatExOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object spPrognozOplatExNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object spPrognozOplatExSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spPrognozOplatExDayDelay: TSmallintField
      FieldName = 'DayDelay'
    end
    object spPrognozOplatExTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatExSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatExSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatExSummaOstTov: TBCDField
      FieldName = 'SummaOstTov'
      Precision = 18
      Size = 2
    end
    object spPrognozOplatExPointName: TStringField
      FieldKind = fkLookup
      FieldName = 'PointName'
      LookupDataSet = dmDataModule.quPoints
      LookupKeyFields = 'PointNo'
      LookupResultField = 'PointName'
      KeyFields = 'PointNo'
      Lookup = True
    end
  end
  object mdPrognozGroup: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdPrognozGroupFilterRecord
    Left = 36
    Top = 92
    object mdPrognozGroupSum: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Sum'
      Calculated = True
    end
  end
  object dsPrognozGroup: TDataSource
    DataSet = mdPrognozGroup
    Left = 36
    Top = 132
  end
  object PopupMenu1: TPopupMenu
    Left = 44
    Top = 228
    object N1: TMenuItem
      Action = acOnlyTovarKredit
    end
    object N8: TMenuItem
      Caption = '-'
    end
    object N6: TMenuItem
      Action = acPrintPlanPlat
    end
    object N7: TMenuItem
      Action = acPrintPlanPlatDetail
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 132
    Top = 228
    object N2: TMenuItem
      Action = acOnlyTovarKreditDetail
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset16'
    CloseDataSource = False
    DataSource = dsPrognozGroup
    Left = 588
    Top = 300
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    OnCheckEOF = frxUserDataset1CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 620
    Top = 300
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38657.707001689800000000
    ReportOptions.LastChange = 39002.495158958340000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 588
    Top = 340
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset16'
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
      VGuides.Strings = (
        '453,5436')
      object ReportTitle1: TfrxReportTitle
        Height = 60.472480000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        Stretched = True
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Top = 3.779530000000000000
          Width = 820.158010000000000000
          Height = 26.456710000000000000
          Memo.UTF8 = (
            '[Title]')
        end
        object Memo2: TfrxMemoView
          Left = 26.456710000000000000
          Top = 30.236240000000000000
          Width = 820.158010000000000000
          Height = 22.677180000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[Title2]')
        end
        object Memo3: TfrxMemoView
          Left = 880.630490000000000000
          Top = 3.779530000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1111#1056#181#1057#8225#1056#176#1057#8218#1056#176#1056#1029#1056#1109' [Date] [Time]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        Height = 30.236240000000000000
        Top = 139.842610000000000000
        Width = 1046.929810000000000000
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Top = 0.000000000000007633
          Width = 200.315090000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 222.992270000000000000
          Top = 0.000000000000007633
          Width = 86.929190000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#176#1057#1039' '#1057#1027#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1169#1056#1109#1056#187#1056#1110#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 309.921460000000000000
          Top = 0.000000000000007633
          Width = 98.267780000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#181#1056#1108#1057#1107#1057#8240#1056#176#1057#1039' '#1057#1027#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1108' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 453.543600000000000000
          Top = 0.000000000000007633
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8 = (
            '[dateCell]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 453.543600000000000000
          Top = 18.897650000000010000
          Width = 90.708720000000000000
          Height = 11.338590000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[Week]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 619.842920000000000000
          Top = 0.000000000000007633
          Width = 90.708720000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#183#1056#176' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset16'
        RowCount = 0
        object Memo7: TfrxMemoView
          Left = 22.677180000000000000
          Top = 0.000000000000009756
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset16."NamePost"]')
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 222.992270000000000000
          Top = 0.000000000000009756
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset16."SummaDolg"]')
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 309.921460000000000000
          Top = 0.000000000000009756
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset16."SummaKOplat"]')
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 453.543600000000000000
          Top = 0.000000000000009756
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Cell]')
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 619.842920000000000000
          Top = 0.000000000000009756
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Itogo]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        Height = 102.047310000000000000
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
        object Memo10: TfrxMemoView
          Left = 22.677180000000000000
          Top = 0.000000000000001263
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1169#1056#1029#1057#1039#1056#1112':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 222.992270000000000000
          Top = 0.000000000000001263
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoSummaDolg]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 309.921460000000000000
          Top = 0.000000000000001263
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoSummaKOplat]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 453.543600000000000000
          Top = 0.000000000000001263
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Summ]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 619.842920000000000000
          Top = 0.000000000000001263
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummItogo]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 453.543600000000000000
          Top = 22.677179999999990000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoDayPostOpl1]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 453.543600000000000000
          Top = 41.574829999999990000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoDayPostOpl2]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 453.543600000000000000
          Top = 60.472479999999990000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoDayPostOpl3]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 619.842920000000000000
          Top = 22.677179999999990000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoPostOpl1]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 619.842920000000000000
          Top = 41.574829999999990000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoPostOpl2]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 619.842920000000000000
          Top = 60.472479999999990000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoPostOpl3]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 453.543600000000000000
          Top = 83.149660000000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoDayPostOpl]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 619.842920000000000000
          Top = 83.149660000000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ItogoPostOpl]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 351.496290000000000000
          Top = 22.677179999999990000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1108#1056#176#1057#1027#1057#1027#1056#176':')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 351.496290000000000000
          Top = 41.574829999999990000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8216#1056#1106#1056#1116#1056#1113':')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 351.496290000000000000
          Top = 60.472479999999990000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1113#1056#1106#1056#1038#1056#1038#1056#1106':')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 351.496290000000000000
          Top = 83.149660000000010000
          Width = 56.692950000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 22.677180000000000000
          Top = 22.677179999999990000
          Width = 328.819110000000000000
          Height = 79.370130000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1110#1056#1029#1056#1109#1056#183' '#1056#1111#1056#1109#1057#1027#1057#8218#1057#1107#1056#1111#1056#187#1056#181#1056#1029#1056#1105#1057#1039' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218':')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 385.512060000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 453.543600000000000000
        Vertical = True
        Width = 90.708720000000000000
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
        RowCount = 0
      end
      object Footer2: TfrxFooter
        Height = 718.110700000000000000
        Left = 612.283860000000000000
        Vertical = True
        Width = 98.267780000000000000
      end
    end
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDataset2'
    CloseDataSource = False
    DataSet = mdPrognoz
    Left = 548
    Top = 300
  end
  object frxXLSExport1: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    Left = 588
    Top = 260
  end
  object PopupMenu3: TPopupMenu
    Left = 612
    Top = 108
    object acPrintGroup1: TMenuItem
      Action = acPrintGroup
    end
    object acPrintDetails1: TMenuItem
      Action = acPrintDetails
    end
    object acPrintExport1: TMenuItem
      Action = acPrintExport
    end
  end
  object DSPostupOplat: TDataSource
    DataSet = mdPrognozPlat
    Left = 444
    Top = 84
  end
  object spPrognozPlatP: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrognozPlatP'
    Left = 444
    Top = 132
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
        Name = '@Points'
        ParamType = ptInput
      end>
  end
  object mdPrognozPlat: TRxMemoryData
    FieldDefs = <>
    Left = 444
    Top = 180
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = cxGrid1
    PopupMenus = <>
    Left = 356
    Top = 188
  end
  object PopupMenu4: TPopupMenu
    Left = 668
    Top = 164
    object N3: TMenuItem
      Action = acOnlyTovarKreditDetail
    end
    object N4: TMenuItem
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1100' '#1090#1072#1073#1083#1080#1094#1091
      OnClick = N3Click
    end
    object N5: TMenuItem
      Caption = #1057#1074#1077#1088#1085#1091#1090#1100' '#1090#1072#1073#1083#1080#1094#1091
      OnClick = N4Click
    end
  end
  object spSummaDo: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SummaDo'
    Left = 132
    Top = 296
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@PointNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftDateTime
        Name = '@DateToPlat'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@OKPO'
        ParamType = ptInput
        Value = '45'
      end>
    object spSummaDoSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 2
    end
  end
  object spNaklPOnDay: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.NaklPOnDay'
    Left = 204
    Top = 292
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@PointNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftString
        Name = '@OKPO'
        ParamType = ptInput
        Value = '323564545'
      end
      item
        DataType = ftSmallint
        Name = '@DayDelay'
        ParamType = ptInput
        Value = '10'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.2006'
      end>
    object spNaklPOnDayDateToPlat: TDateTimeField
      FieldName = 'DateToPlat'
    end
    object spNaklPOnDaySumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 2
    end
  end
  object mdPrognozGroupByPoint: TRxMemoryData
    FieldDefs = <>
    Left = 452
    Top = 252
  end
  object DataSource1: TDataSource
    DataSet = mdPrognozGroupByPoint
    Left = 452
    Top = 300
  end
end
