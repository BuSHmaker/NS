object fmPrintHodka: TfmPrintHodka
  Left = 496
  Top = 174
  Width = 696
  Height = 480
  Caption = #1055#1077#1095#1072#1090#1100' '#1093#1086#1076#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object ControlBar1: TControlBar
    Left = 0
    Top = 0
    Width = 680
    Height = 46
    Align = alTop
    AutoSize = True
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 11
      Top = 2
      Width = 422
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 55
      Caption = 'ToolBar1'
      EdgeBorders = []
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 2
        Caption = '  '#1055#1077#1095#1072#1090#1100'  '
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton4: TToolButton
        Left = 70
        Top = 2
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 78
        Top = 2
        Action = acExit
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 423
    Width = 680
    Height = 18
    Align = alBottom
    TabOrder = 1
    object ProgressBar1: TProgressBar
      Left = 1
      Top = 1
      Width = 678
      Height = 16
      Align = alClient
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 46
    Width = 680
    Height = 58
    Align = alTop
    TabOrder = 2
    object GroupBox1: TGroupBox
      Left = 8
      Top = 8
      Width = 73
      Height = 41
      Caption = ' '#8470' '
      TabOrder = 0
      object deNom: TDBEdit
        Left = 8
        Top = 12
        Width = 57
        Height = 21
        DataField = 'Nom'
        DataSource = fmHodki.dsHodkaM
        ReadOnly = True
        TabOrder = 0
      end
    end
    object GroupBox5: TGroupBox
      Left = 103
      Top = 8
      Width = 89
      Height = 41
      Caption = #1044#1072#1090#1072' '
      TabOrder = 1
      object deDateHodka: TDBEdit
        Left = 9
        Top = 13
        Width = 73
        Height = 21
        DataField = 'DateHodka'
        DataSource = fmHodki.dsHodkaM
        ReadOnly = True
        TabOrder = 0
      end
    end
    object GroupBox4: TGroupBox
      Left = 204
      Top = 8
      Width = 233
      Height = 41
      Caption = ' '#1040#1074#1090#1086#1084#1086#1073#1080#1083#1100' '
      TabOrder = 2
      object deCarName: TDBEdit
        Left = 8
        Top = 13
        Width = 217
        Height = 21
        AutoSelect = False
        DataField = 'CarName'
        DataSource = fmHodki.dsHodkaM
        ReadOnly = True
        TabOrder = 0
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 104
    Width = 680
    Height = 319
    Align = alClient
    DataSource = dsHodkaDForPrint
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    PopupMenu = PopupMenu1
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'OnPrint'
        Footers = <>
        Title.Caption = #1053#1072' '#1087#1077#1095#1072#1090#1100
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'OrderNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #8470
        Width = 35
      end
      item
        EditButtons = <>
        FieldName = 'PointName'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1072#1079#1095#1080#1082
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'NaklNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1076' '#1085#1072#1082#1083'.'
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        ReadOnly = True
        Title.Caption = #8470' '#1085#1072#1082#1083
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'DateNakl'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1044#1072#1090#1072' '#1085#1072#1082#1083
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'PostName'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        Width = 160
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 354
      end
      item
        EditButtons = <>
        FieldName = 'Tara'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1058#1072#1088#1072
        Width = 39
      end
      item
        EditButtons = <>
        FieldName = 'Alcohol'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1051#1042#1048
        Width = 39
      end
      item
        EditButtons = <>
        FieldName = 'BuhName'
        Footers = <>
        Title.Caption = #1058#1080#1087
        Width = 90
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 424
    Top = 144
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acPrintPaket: TAction
      Caption = #1055#1072#1082#1077#1090' '#1076#1086#1082#1091#1084#1077#1085#1090#1086#1074' ('#1088'/'#1085' + '#1058#1058#1053')  ('#1083#1072#1079#1077#1088#1085#1099#1081' '#1087#1088#1080#1085#1090#1077#1088')'
      ImageIndex = 0
      OnExecute = acPrintPaketExecute
    end
    object acPrintNaklRFr: TAction
      Caption = #1088'/'#1085' ('#1083#1072#1079#1077#1088#1085#1099#1081' '#1087#1088#1080#1085#1090#1077#1088')'
      ImageIndex = 0
      OnExecute = acPrintNaklRFrExecute
    end
    object acPrintNaklRZr: TAction
      Caption = #1088'/'#1085' ('#1084#1072#1090#1088#1080#1095#1085#1099#1081' '#1087#1088#1080#1085#1090#1077#1088')'
      ImageIndex = 0
      OnExecute = acPrintNaklRZrExecute
    end
    object acSelectAll: TAction
      Caption = #1042#1099#1073#1088#1072#1090#1100' '#1074#1089#1077
      ImageIndex = 3
      SecondaryShortCuts.Strings = (
        '+')
      OnExecute = acSelectAllExecute
    end
    object acDeselectAll: TAction
      Caption = #1054#1090#1084#1077#1085#1080#1090#1100' '#1074#1089#1077
      ImageIndex = 4
      SecondaryShortCuts.Strings = (
        '-')
      OnExecute = acDeselectAllExecute
    end
    object acPrintTTN: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1058#1058#1053
      ImageIndex = 0
      OnExecute = acPrintTTNExecute
    end
    object acPrintKoreshok: TAction
      Caption = #1055#1077#1095#1072#1090#1100' '#1082#1086#1088#1077#1096#1082#1086#1074
      ImageIndex = 0
      OnExecute = acPrintKoreshokExecute
    end
  end
  object quHodkaDForPrint: TStoredProc
    CachedUpdates = True
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectItemHodkaForPrint'
    UpdateObject = UpdateSQL1
    Left = 536
    Top = 200
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftBoolean
        Name = '@Select'
        ParamType = ptInput
      end>
    object quHodkaDForPrintNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quHodkaDForPrintPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quHodkaDForPrintOrderNo: TSmallintField
      FieldName = 'OrderNo'
    end
    object quHodkaDForPrintPostName: TStringField
      FieldName = 'PostName'
      FixedChar = True
      Size = 30
    end
    object quHodkaDForPrintAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quHodkaDForPrintNom: TIntegerField
      FieldName = 'Nom'
    end
    object quHodkaDForPrintDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quHodkaDForPrintAlcohol: TBooleanField
      FieldName = 'Alcohol'
    end
    object quHodkaDForPrintTara: TBooleanField
      FieldName = 'Tara'
    end
    object quHodkaDForPrintDataBaseName: TStringField
      FieldName = 'DataBaseName'
      FixedChar = True
      Size = 50
    end
    object quHodkaDForPrintPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 5
    end
    object quHodkaDForPrintBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quHodkaDForPrintOnPrint: TBooleanField
      FieldName = 'OnPrint'
    end
    object quHodkaDForPrintBuhName: TStringField
      FieldName = 'BuhName'
    end
  end
  object dsHodkaDForPrint: TDataSource
    DataSet = quHodkaDForPrint
    Left = 536
    Top = 256
  end
  object UpdateSQL1: TUpdateSQL
    Left = 536
    Top = 312
  end
  object PopupMenu1: TPopupMenu
    Left = 288
    Top = 312
    object N1: TMenuItem
      Action = acSelectAll
    end
    object N2: TMenuItem
      Action = acDeselectAll
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 280
    Top = 240
  end
  object PopupMenu2: TPopupMenu
    Left = 336
    Top = 256
    object N3: TMenuItem
      Action = acPrintPaket
    end
    object N7: TMenuItem
      Action = acPrintNaklRFr
    end
    object N4: TMenuItem
      Action = acPrintNaklRZr
    end
    object N5: TMenuItem
      Action = acPrintTTN
    end
    object N6: TMenuItem
      Action = acPrintKoreshok
    end
  end
  object PrinterSetupDialog1: TPrinterSetupDialog
    Left = 304
    Top = 184
  end
  object PrintDialog1: TPrintDialog
    Left = 392
    Top = 208
  end
  object quKoreshok: TQuery
    DatabaseName = 'Base'
    Left = 392
    Top = 336
  end
  object spKoreshokForHodka: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.KoreshokForHodka'
    Left = 48
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@HodkaNo'
        ParamType = ptInput
      end>
    object spKoreshokForHodkaDataBaseName: TStringField
      FieldName = 'DataBaseName'
      FixedChar = True
      Size = 50
    end
    object spKoreshokForHodkaKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
    end
  end
  object spKoreshokForHodka2: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.KoreshokForHodka2'
    Left = 160
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@HodkaNo'
        ParamType = ptInput
      end>
    object spKoreshokForHodka2DataBaseName: TStringField
      FieldName = 'DataBaseName'
      FixedChar = True
      Size = 50
    end
    object spKoreshokForHodka2KoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
    end
    object spKoreshokForHodka2Zayavka: TBCDField
      FieldName = 'Zayavka'
      Precision = 18
      Size = 6
    end
    object spKoreshokForHodka2Summa: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 6
    end
    object spKoreshokForHodka2Nom: TIntegerField
      FieldName = 'Nom'
    end
    object spKoreshokForHodka2DateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
    end
    object spKoreshokForHodka2DateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spKoreshokForHodka2SummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object spKoreshokForHodka2NameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object spKoreshokForHodka2Buh: TSmallintField
      FieldName = 'Buh'
    end
    object spKoreshokForHodka2Address: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 100
    end
    object spKoreshokForHodka2SotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 10
    end
  end
  object dsKoreshoks: TDataSource
    DataSet = spKoreshokForHodka2
    Left = 160
    Top = 232
  end
  object frxDBKoreshoks: TfrxDBDataset
    UserName = 'frxDBKoreshoks'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DataBaseName=DataBaseName'
      'KoreshokNo=KoreshokNo'
      'Zayavka=Zayavka'
      'Summa=Summa'
      'Nom=Nom'
      'DateKoreshok=DateKoreshok'
      'DateNakl=DateNakl'
      'SummaDolg=SummaDolg'
      'NameLong=NameLong'
      'Buh=Buh'
      'Address=Address'
      'SotrudName=SotrudName')
    DataSource = dsKoreshoks
    BCDToCurrency = False
    Left = 160
    Top = 304
  end
  object frxReport1: TfrxReport
    Version = '6.8.4'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42275.546926226850000000
    ReportOptions.LastChange = 42275.546926226850000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 160
    Top = 368
    Datasets = <>
    Variables = <>
    Style = <>
  end
end
