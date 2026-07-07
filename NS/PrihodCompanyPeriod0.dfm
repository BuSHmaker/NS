object fmPrihodCompanyPeriod: TfmPrihodCompanyPeriod
  Left = 184
  Top = 122
  Width = 783
  Height = 533
  Caption = #1055#1088#1080#1093#1086#1076#1099' '#1087#1086' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1103#1084
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 775
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 771
      end>
    Ctl3D = False
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 758
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object DateBegin: TDateTimePicker
        Left = 0
        Top = 0
        Width = 83
        Height = 22
        Date = 38831.582745092600000000
        Time = 38831.582745092600000000
        TabOrder = 0
      end
      object DateEnd: TDateTimePicker
        Left = 83
        Top = 0
        Width = 83
        Height = 22
        Date = 38831.582766250000000000
        Time = 38831.582766250000000000
        TabOrder = 1
      end
      object ToolButton2: TToolButton
        Left = 166
        Top = 0
        Caption = 'ToolButton2'
        ImageIndex = 1
        OnClick = ToolButton2Click
      end
      object ToolButton1: TToolButton
        Left = 189
        Top = 0
        Action = AcPrint
      end
      object ToolButton3: TToolButton
        Left = 212
        Top = 0
        Caption = 'ToolButton3'
        ImageIndex = 2
        OnClick = ToolButton3Click
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 28
    Width = 775
    Height = 471
    ActivePage = tsGroup
    Align = alClient
    TabOrder = 1
    object tsGroup: TTabSheet
      Caption = #1057#1074#1077#1088#1085#1091#1090#1086
      ImageIndex = 1
      object DBGridEhGroup: TDBGridEh
        Left = 0
        Top = 0
        Width = 767
        Height = 443
        Align = alClient
        DataSource = dsGroup
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        OptionsEh = [dghFixed3D, dghHighlightFocus, dghDialogFind]
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        TitleLines = 2
        UseMultiTitle = True
        OnDblClick = acEditExecute
        OnKeyDown = DBGridEhGroupKeyDown
      end
    end
    object tsDetail: TTabSheet
      Caption = #1056#1072#1079#1074#1077#1088#1085#1091#1090#1086
      object DBGridEhDetail: TDBGridEh
        Left = 0
        Top = 0
        Width = 767
        Height = 450
        Align = alClient
        Ctl3D = False
        DataSource = dsPrihodCompanyPeriods
        Flat = True
        FooterColor = clWindow
        FooterFont.Charset = DEFAULT_CHARSET
        FooterFont.Color = clWindowText
        FooterFont.Height = -11
        FooterFont.Name = 'MS Sans Serif'
        FooterFont.Style = []
        FooterRowCount = 1
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
        OptionsEh = [dghFixed3D, dghHighlightFocus, dghDialogFind]
        ParentCtl3D = False
        SumList.Active = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        UseMultiTitle = True
        OnKeyDown = DBGridEhGroupKeyDown
        Columns = <
          item
            EditButtons = <>
            Footers = <>
          end>
      end
    end
  end
  object dsPrihodCompanyPeriods: TDataSource
    DataSet = spPrihodCompanyPeriods
    Left = 176
    Top = 168
  end
  object spPrihodCompanyPeriods: TStoredProc
    DatabaseName = 'Base'
    OnFilterRecord = spPrihodCompanyPeriodsFilterRecord
    StoredProcName = 'dbo.PrihodCompanyPeriods'
    Left = 176
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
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
        Name = '@Vidnakl'
        ParamType = ptInput
      end>
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38833.618121689800000000
    ReportOptions.LastChange = 38840.472889594910000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 360
    Top = 64
    Datasets = <
      item
        DataSet = frxDSPrComPer
        DataSetName = 'frxDSPrComPer'
      end
      item
        DataSet = frxUDSPrComPer
        DataSetName = 'frxUDSPrComPer'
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
          Top = 3.779530000000001000
          Width = 691.653990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[REPTITLE]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 64.252010000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Left = 22.677180000000000000
          Width = 185.196970000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 245.669450000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[HEADER]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 245.669450000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 321.260050000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 1046.929810000000000000
        DataSet = frxDSPrComPer
        DataSetName = 'frxDSPrComPer'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 22.677180000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDSPrComPer."NameTovar"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 245.669450000000000000
          Width = 75.590600000000000000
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
            '[CELL1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 321.260050000000000000
          Width = 75.590600000000000000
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
            '[CELL2]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 185.196970000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 283.464750000000000000
        Width = 1046.929810000000000000
        object Memo6: TfrxMemoView
          Left = 22.677180000000000000
          Top = 3.779530000000022000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 245.669450000000000000
          Top = 3.779530000000022000
          Width = 75.590600000000000000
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
            '[SUMMCELL1]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 321.260050000000000000
          Top = 3.779530000000022000
          Width = 75.590600000000000000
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
            '[SUMMCELL2]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 245.669450000000000000
        Vertical = True
        Width = 151.181200000000000000
        DataSet = frxUDSPrComPer
        DataSetName = 'frxUDSPrComPer'
        RowCount = 0
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDSPrComPer."CompanyNo"'
        object Memo8: TfrxMemoView
          Left = 22.677180000000000000
          Width = 665.197280000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDSPrComPer."CompanyName"]')
          ParentFont = False
        end
      end
    end
  end
  object frxUDSPrComPer: TfrxUserDataSet
    UserName = 'frxUDSPrComPer'
    OnCheckEOF = frxUDSPrComPerCheckEOF
    OnFirst = frxUDSPrComPerFirst
    OnNext = frxUDSPrComPerNext
    Left = 360
    Top = 160
  end
  object frxDSPrComPer: TfrxDBDataset
    UserName = 'frxDSPrComPer'
    CloseDataSource = False
    DataSet = spPrihodCompanyPeriods
    Left = 360
    Top = 112
  end
  object mdGroup: TRxMemoryData
    FieldDefs = <>
    OnFilterRecord = mdGroupFilterRecord
    Left = 204
    Top = 268
  end
  object dsGroup: TDataSource
    DataSet = mdGroup
    Left = 204
    Top = 316
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 388
    Top = 252
    object acEdit: TAction
      Caption = 'acEdit'
      OnExecute = acEditExecute
    end
    object AcPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = AcPrintExecute
    end
  end
  object frxGroup: TfrxDBDataset
    UserName = 'frxGroup'
    CloseDataSource = False
    DataSet = mdGroup
    Left = 260
    Top = 268
  end
  object frxUGroup: TfrxUserDataSet
    UserName = 'frxUGroup'
    OnCheckEOF = frxUGroupCheckEOF
    OnFirst = frxUGroupFirst
    OnNext = frxUGroupNext
    Left = 260
    Top = 316
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38840.396270428200000000
    ReportOptions.LastChange = 38840.453064108800000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 260
    Top = 364
    Datasets = <
      item
        DataSet = frxGroup
        DataSetName = 'frxGroup'
      end
      item
        DataSet = frxUGroup
        DataSetName = 'frxUGroup'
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
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Width = 748.346940000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[REPTITLE]')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 158.740260000000000000
        Width = 1046.929810000000000000
        DataSet = frxGroup
        DataSetName = 'frxGroup'
        RowCount = 0
        object Memo4: TfrxMemoView
          Left = 18.897650000000000000
          Width = 238.110390000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxGroup."CompanyName"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 279.685220000000000000
          Width = 75.590600000000000000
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
            '[CELL1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 355.275820000000000000
          Width = 75.590600000000000000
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
            '[CELL2]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Header1: TfrxHeader
        Height = 718.110700000000000000
        Left = 18.897650000000000000
        Vertical = True
        Width = 238.110390000000000000
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 60.472480000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Width = 238.110390000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 279.685220000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[HEADER]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 279.685220000000000000
          Top = 18.897649999999990000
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
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 355.275820000000000000
          Top = 18.897649999999990000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 279.685220000000000000
        Vertical = True
        Width = 151.181200000000000000
        DataSet = frxUGroup
        DataSetName = 'frxUGroup'
        RowCount = 0
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 234.330860000000000000
        Width = 1046.929810000000000000
        object Memo9: TfrxMemoView
          Left = 18.897650000000000000
          Top = 3.779529999999994000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 279.685220000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[SUMMCELL1]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 355.275820000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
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
          HideZeros = True
          Memo.UTF8 = (
            '[SUMMCELL2]')
          ParentFont = False
        end
      end
    end
  end
end
