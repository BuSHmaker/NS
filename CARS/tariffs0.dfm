object fmTariffs: TfmTariffs
  Left = 68
  Top = 298
  Width = 863
  Height = 455
  Caption = #1058#1072#1088#1080#1092#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object Panel2: TPanel
    Left = 0
    Top = 46
    Width = 855
    Height = 357
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvSpace
    BevelWidth = 2
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 4
      Top = 4
      Width = 847
      Height = 349
      Align = alClient
      DataSource = dmDataModule.dsTariffs
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      OnDblClick = acEditExecute
      OnTitleBtnClick = DBGridEh1TitleBtnClick
      Columns = <
        item
          EditButtons = <>
          FieldName = 'CarNoLC'
          Footers = <>
          Title.TitleButton = True
          Width = 350
        end
        item
          EditButtons = <>
          FieldName = 'DriverNoLC'
          Footers = <>
          Title.TitleButton = True
          Width = 360
        end
        item
          EditButtons = <>
          FieldName = 'FirstCity'
          Footers = <>
          Title.Caption = #1057#1090#1086#1080#1084#1086#1089#1090#1100' '#1093#1086#1076#1082#1080', '#1075#1088#1085'.|'#1092#1080#1082#1089#1080#1088#1086#1074#1072#1085#1085#1072#1103'|1-'#1072#1103
          Width = 93
        end
        item
          EditButtons = <>
          FieldName = 'SecondCity'
          Footers = <>
          Title.Caption = #1057#1090#1086#1080#1084#1086#1089#1090#1100' '#1093#1086#1076#1082#1080', '#1075#1088#1085'.|'#1092#1080#1082#1089#1080#1088#1086#1074#1072#1085#1085#1072#1103'|2-'#1072#1103
          Width = 92
        end
        item
          EditButtons = <>
          FieldName = 'CostOfkm'
          Footers = <>
          Title.Caption = #1057#1090#1086#1080#1084#1086#1089#1090#1100' '#1093#1086#1076#1082#1080', '#1075#1088#1085'.|'#1089#1076#1077#1083#1100#1085#1072#1103'|'#1079#1072' 1 '#1082#1084
          Width = 92
        end
        item
          EditButtons = <>
          FieldName = 'CostOfHour'
          Footers = <>
          Title.Caption = #1057#1090#1086#1080#1084#1086#1089#1090#1100' '#1093#1086#1076#1082#1080', '#1075#1088#1085'.|'#1089#1076#1077#1083#1100#1085#1072#1103'|'#1079#1072' 1 '#1095#1072#1089
          Width = 93
        end>
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 403
    Width = 855
    Height = 19
    Panels = <>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 855
    Height = 46
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 42
        Width = 851
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 838
      Height = 42
      AutoSize = True
      ButtonHeight = 40
      ButtonWidth = 71
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acNew
      end
      object ToolButton2: TToolButton
        Left = 71
        Top = 0
        Action = acEdit
      end
      object ToolButton3: TToolButton
        Left = 142
        Top = 0
        Action = acDel
      end
      object ToolButton6: TToolButton
        Left = 213
        Top = 0
        Width = 19
        Caption = 'ToolButton6'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 232
        Top = 0
        Action = acPrint
      end
      object ToolButton7: TToolButton
        Left = 303
        Top = 0
        Width = 17
        Caption = 'ToolButton7'
        ImageIndex = 17
        Style = tbsSeparator
      end
      object ToolButton5: TToolButton
        Left = 320
        Top = 0
        Action = acExit
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 280
    Top = 109
    object acNew: TAction
      Caption = #1053#1086#1074#1072#1103
      ImageIndex = 12
      ShortCut = 45
      OnExecute = acNewExecute
    end
    object acEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 13
      ShortCut = 13
      OnExecute = acEditExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDelExecute
    end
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
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDatasetTariffs'
    CloseDataSource = False
    DataSet = dmDataModule.quTariffs
    Left = 256
    Top = 186
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38698.812436967600000000
    ReportOptions.LastChange = 38849.496882118060000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 232
    Top = 138
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDatasetTariffs'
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
        Height = 113.385900000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Top = 18.897650000000000000
          Width = 680.315400000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#1105#1057#8222#1057#8249)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 68.031540000000000000
          Width = 272.126160000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 272.126160000000000000
          Top = 68.031540000000000000
          Width = 188.976500000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 461.102660000000000000
          Top = 68.031540000000000000
          Width = 226.771653543307000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105#1056#1112#1056#1109#1057#1027#1057#8218#1057#1034' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#1105', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 461.102660000000000000
          Top = 90.708720000000000000
          Width = 56.692913385826800000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '1-'#1056#176#1057#1039' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 517.795610000000000000
          Top = 90.708720000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2-'#1056#176#1057#1039' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 574.488560000000000000
          Top = 90.708720000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#183#1056#176' '#1056#1108#1056#1112)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 631.181510000000000000
          Top = 90.708720000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#183#1056#176' '#1057#8225#1056#176#1057#1027)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDatasetTariffs'
        RowCount = 0
        Stretched = True
        object Memo9: TfrxMemoView
          Width = 272.126160000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'CarName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDatasetTariffs'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."CarName"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 272.126160000000000000
          Width = 188.976500000000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'DriverName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDatasetTariffs'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."DriverName"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 461.102660000000000000
          Width = 56.692913385826800000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'FirstCity'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDatasetTariffs'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."FirstCity"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 517.795610000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'SecondCity'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDatasetTariffs'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."SecondCity"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 574.488560000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDatasetTariffs'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'#39'%'#39
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."CostOfkm"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 631.181510000000000000
          Width = 56.692913390000000000
          Height = 22.677180000000000000
          StretchMode = smMaxHeight
          DataField = 'CostOfHour'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDatasetTariffs'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDatasetTariffs."CostOfHour"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 275.905690000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 612.183072530000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
        end
      end
    end
  end
  object frxXLSExport1: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    Left = 336
    Top = 202
  end
  object frxXMLExport1: TfrxXMLExport
    UseFileCache = True
    ShowProgress = True
    Background = True
    Creator = 'FastReport'
    EmptyLines = True
    Left = 392
    Top = 226
  end
end
