object fmScheduleOfVisitsDetail: TfmScheduleOfVisitsDetail
  Left = 143
  Top = 175
  Width = 704
  Height = 453
  Caption = #1055#1088#1080#1074#1103#1079#1082#1072' '#1090#1086#1095#1077#1082' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1072' '#1085#1072' '#1076#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 41
    Width = 696
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 58
    Caption = 'ToolBar1'
    Flat = True
    Images = DataProject.ImageListForForms
    ShowCaptions = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = aAdd
    end
    object ToolButton2: TToolButton
      Left = 58
      Top = 0
      Action = aEdit
    end
    object ToolButton3: TToolButton
      Left = 116
      Top = 0
      Action = aDel
    end
    object ToolButton5: TToolButton
      Left = 174
      Top = 0
      Action = aPrint
    end
    object ToolButton4: TToolButton
      Left = 232
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 79
    Width = 696
    Height = 347
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = DataProject.dsScheduleOfVisitsDetail
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TradePointNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 44
      end
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'TradePointName'
        Footers = <>
        Title.Caption = #1058#1086#1088#1075#1086#1074#1072#1103' '#1090#1086#1095#1082#1072
        Width = 430
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 350
      end
      item
        EditButtons = <>
        FieldName = 'TimeOnly'
        Footers = <>
        Title.Caption = #1042#1088#1077#1084#1103' '#1087#1086#1089#1077#1097#1077#1085#1080#1103
        Width = 102
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 696
    Height = 41
    Bands = <>
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 56
      Height = 13
      Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082' '
    end
    object Label2: TLabel
      Left = 400
      Top = 8
      Width = 66
      Height = 13
      Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
    end
    object DBText1: TDBText
      Left = 96
      Top = 8
      Width = 281
      Height = 17
      DataField = 'FIO'
      DataSource = DataProject.dsScheduleOfVisits
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText2: TDBText
      Left = 488
      Top = 8
      Width = 97
      Height = 17
      DataField = 'DayofWeekName'
      DataSource = DataProject.dsScheduleOfVisits
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object ActionList1: TActionList
    Images = DataProject.ImageListForForms
    Left = 264
    Top = 120
    object aAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 0
      ShortCut = 45
      OnExecute = aAddExecute
    end
    object aEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 13
      OnExecute = aEditExecute
    end
    object aDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 2
      ShortCut = 46
      OnExecute = aDelExecute
    end
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 4
      OnExecute = aPrintExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N1: TMenuItem
      Action = aAdd
    end
    object N2: TMenuItem
      Action = aDel
    end
    object N3: TMenuItem
      Action = aEdit
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42284.464026990740000000
    ReportOptions.LastChange = 42284.480577743050000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 368
    Top = 168
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 209.973333333333300000
      PaperHeight = 296.968333333333300000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[ReportTitle]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.009912533333500000
        object Memo2: TfrxMemoView
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 56.692950000000010000
          Width = 525.354670000000100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1056#176#1057#1039' '#1057#8218#1056#1109#1057#8225#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 582.047620000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1056#1111#1056#1109#1057#1027#1056#181#1057#8240#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.009912533333500000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        object Memo5: TfrxMemoView
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          DataField = 'TradePointNo'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."TradePointNo"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 56.692950000000010000
          Width = 525.354670000000100000
          Height = 18.897650000000000000
          DataField = 'TradePointName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."TradePointName"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 582.047620000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          DataField = 'TimeOnly'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'hh:mm'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."TimeOnly"]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = DataProject.quScheduleOfVisitsDetail
    Left = 528
    Top = 216
  end
end
