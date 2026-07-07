object fmEditContractAppendix: TfmEditContractAppendix
  Left = 206
  Top = 167
  Width = 781
  Height = 460
  Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 136
    Top = 132
    Height = 300
  end
  object TreeView1: TTreeView
    Left = 0
    Top = 132
    Width = 136
    Height = 300
    Align = alLeft
    Images = ImageList1
    Indent = 19
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 1
    OnChange = TreeView1Change
  end
  object RxDBGrid1: TRxDBGrid
    Left = 139
    Top = 132
    Width = 634
    Height = 300
    Align = alClient
    DataSource = dsContractAppendixTovar
    PopupMenu = PopupMenu2
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnExit = RxDBGrid1Exit
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'BarCode'
        ReadOnly = True
        Title.Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 370
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Width = 131
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPerPak'
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1074' '#1103#1097'.'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PriceIn'
        Title.Caption = #1062#1077#1085#1072
        Width = 80
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 773
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 769
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 756
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 43
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acPrint
      end
      object ToolButton1: TToolButton
        Left = 43
        Top = 0
        Action = acExit
        AutoSize = True
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 42
    Width = 773
    Height = 90
    Align = alTop
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 8
      Top = 4
      Width = 11
      Height = 13
      Caption = #8470
    end
    object Label2: TLabel
      Left = 79
      Top = 2
      Width = 43
      Height = 13
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object Label3: TLabel
      Left = 8
      Top = 45
      Width = 82
      Height = 13
      Caption = #1044#1072#1090#1072' '#1086#1082#1086#1085#1095#1072#1085#1080#1103
    end
    object Label4: TLabel
      Left = 392
      Top = 3
      Width = 64
      Height = 13
      Caption = #1044#1072#1090#1072' '#1085#1072#1095#1072#1083#1072
    end
    object Label5: TLabel
      Left = 106
      Top = 44
      Width = 100
      Height = 13
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1076#1086#1075#1086#1074#1086#1088#1072
    end
    object Label6: TLabel
      Left = 354
      Top = 45
      Width = 115
      Height = 13
      Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1087#1083#1072#1090#1077#1078#1072', '#1076#1085'.'
    end
    object deNomContract: TDBEdit
      Left = 8
      Top = 17
      Width = 61
      Height = 25
      DataField = 'NomContract'
      DataSource = fmContracts.dsSelectContracts
      TabOrder = 0
    end
    object deDateEndContract: TDBDateEdit
      Left = 8
      Top = 60
      Width = 91
      Height = 20
      DataField = 'DateEndContract'
      DataSource = fmContracts.dsSelectContracts
      ButtonWidth = 20
      NumGlyphs = 2
      TabOrder = 3
    end
    object deDateContract: TDBDateEdit
      Left = 392
      Top = 17
      Width = 91
      Height = 20
      DataField = 'DateContract'
      DataSource = fmContracts.dsSelectContracts
      ButtonWidth = 20
      NumGlyphs = 2
      TabOrder = 2
    end
    object dePost: TDBEdit
      Left = 78
      Top = 17
      Width = 307
      Height = 25
      DataField = 'Name'
      DataSource = fmContracts.dsSelectContracts
      TabOrder = 1
      OnDblClick = dePostDblClick
      OnEnter = dePostEnter
      OnKeyDown = dePostKeyDown
    end
    object deNameContract: TDBEdit
      Left = 106
      Top = 60
      Width = 234
      Height = 25
      DataField = 'NameContract'
      DataSource = fmContracts.dsSelectContracts
      TabOrder = 4
    end
    object RxDBCalcEdit1: TRxDBCalcEdit
      Left = 354
      Top = 58
      Width = 114
      Height = 20
      DataField = 'DelayDay'
      DataSource = fmContracts.dsSelectContracts
      ButtonWidth = 19
      NumGlyphs = 2
      TabOrder = 5
    end
  end
  object quContractAppendix: TQuery
    CachedUpdates = True
    BeforePost = quContractAppendixBeforePost
    BeforeDelete = quContractAppendixBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ContractNo,AppendixNo,DateAppendix'
      'from ContractAppendix'
      'where ContractNo=:ContractNo'
      'order by DateAppendix'
      ' '
      ' ')
    UpdateObject = UpdateContactAppendix
    Left = 64
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ContractNo'
        ParamType = ptInput
      end>
    object quContractAppendixContractNo: TSmallintField
      FieldName = 'ContractNo'
      Origin = 'BASE.ContractAppendix.ContractNo'
    end
    object quContractAppendixAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
      Origin = 'BASE.ContractAppendix.AppendixNo'
    end
    object quContractAppendixDateAppendix: TDateTimeField
      FieldName = 'DateAppendix'
      Origin = 'BASE.ContractAppendix.DateAppendix'
    end
  end
  object ImageList1: TImageList
    Left = 48
    Top = 104
    Bitmap = {
      494C010101000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008484840084848400C6C6C600C6C6
      C600C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00000000008484840084848400C6C6
      C600C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00848484008484
      8400C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF008484
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C6000000000000000000000000000000
      0000848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00E001000000000000C001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8001000000000000800100000000000080010000000000008001000000000000
      8003000000000000800700000000000000000000000000000000000000000000
      000000000000}
  end
  object dsContractAppendixTovar: TDataSource
    DataSet = spContractAppendixTovar
    Left = 536
    Top = 272
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnChange = ActionList1Change
    Left = 400
    Top = 152
    object acAddTovar: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acAddTovarExecute
    end
    object acDelTovar: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDelTovarExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acAddAppendix: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddAppendixExecute
    end
    object acDelAppendix: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelAppendixExecute
    end
    object acCopyAppendix: TAction
      Caption = #1057#1082#1086#1087#1080#1088#1086#1074#1072#1090#1100
      OnExecute = acCopyAppendixExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnExecute = acPrintExecute
    end
    object acFilterAll: TAction
      Caption = #1042#1089#1077' '#1090#1086#1074#1072#1088#1099
      Enabled = False
      ShortCut = 16449
      OnExecute = acFilterAllExecute
    end
    object acFilterBuyOnly: TAction
      Caption = #1058#1086#1074#1072#1088' '#1073#1077#1079' '#1087#1086#1084#1077#1090#1082#1080' "'#1042#1088#1077#1084#1077#1085#1085#1086' '#1085#1077' '#1087#1088#1086#1076#1072#1077#1090#1089#1103'"'
      ShortCut = 16450
      OnExecute = acFilterBuyOnlyExecute
    end
    object acFilterNotBuyOnly: TAction
      Caption = #1058#1086#1074#1072#1088' '#1089' '#1087#1086#1084#1077#1090#1082#1086#1081' "'#1042#1088#1077#1084#1077#1085#1085#1086' '#1085#1077' '#1087#1088#1086#1076#1072#1077#1090#1089#1103'"'
      ShortCut = 16462
      OnExecute = acFilterNotBuyOnlyExecute
    end
  end
  object UpdateContractAppendixTovar: TUpdateSQL
    ModifySQL.Strings = (
      'update ContractAppendixTovar'
      'set'
      '  ContractNo = :ContractNo,'
      '  AppendixNo = :AppendixNo,'
      '  BarCode = :BarCode,'
      '  PriceIn = :PriceIn'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo and'
      '  BarCode = :OLD_BarCode')
    InsertSQL.Strings = (
      'insert into ContractAppendixTovar'
      '  (ContractNo, AppendixNo, BarCode, PriceIn)'
      'values'
      '  (:ContractNo, :AppendixNo, :BarCode, :PriceIn)')
    DeleteSQL.Strings = (
      'delete from ContractAppendixTovar'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo and'
      '  BarCode = :OLD_BarCode')
    Left = 440
    Top = 304
  end
  object PopupMenu1: TPopupMenu
    Left = 32
    Top = 272
    object N3: TMenuItem
      Action = acAddAppendix
    end
    object N5: TMenuItem
      Action = acCopyAppendix
    end
    object N4: TMenuItem
      Action = acDelAppendix
    end
  end
  object PopupMenu2: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 328
    Top = 216
    object N1: TMenuItem
      Action = acAddTovar
    end
    object N2: TMenuItem
      Action = acDelTovar
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object N7: TMenuItem
      Caption = #1060#1080#1083#1100#1090#1088#1099
      object N8: TMenuItem
        Action = acFilterAll
      end
      object N9: TMenuItem
        Action = acFilterBuyOnly
      end
      object N10: TMenuItem
        Action = acFilterNotBuyOnly
      end
    end
  end
  object UpdateContactAppendix: TUpdateSQL
    ModifySQL.Strings = (
      'update ContractAppendix'
      'set'
      '  ContractNo = :ContractNo,'
      '  AppendixNo = :AppendixNo,'
      '  DateAppendix = :DateAppendix'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo')
    InsertSQL.Strings = (
      'insert into ContractAppendix'
      '  (ContractNo, AppendixNo, DateAppendix)'
      'values'
      '  (:ContractNo, :AppendixNo, :DateAppendix)')
    DeleteSQL.Strings = (
      'delete from ContractAppendix'
      'where'
      '  ContractNo = :OLD_ContractNo and'
      '  AppendixNo = :OLD_AppendixNo')
    Left = 64
    Top = 160
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 200
    Top = 192
  end
  object frxDBCAT1: TfrxDBDataset
    UserName = 'frxDBCAT1'
    CloseDataSource = False
    DataSource = dsContractAppendixTovar
    Left = 200
    Top = 320
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.435206967600000000
    ReportOptions.LastChange = 39042.702848668980000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 256
    Top = 320
    Datasets = <
      item
        DataSet = frxDBCAT1
        DataSetName = 'frxDBCAT1'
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
      VGuides.Strings = (
        '162,51979'
        '461,10266'
        '551,81138'
        '634,96104')
      object ReportTitle1: TfrxReportTitle
        Height = 52.913420000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779530000000001000
          Width = 438.425480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Top = 26.456710000000000000
          Width = 438.425480000000000000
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
        object Memo3: TfrxMemoView
          Left = 476.220780000000000000
          Top = 3.779530000000001000
          Width = 222.992270000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[DateAppendixStr]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 94.488250000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 162.519790000000000000
          Width = 298.582870000000000000
          Height = 37.795300000000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 461.102660000000000000
          Width = 90.708720000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109
            #1056#1030' '#1057#1039#1057#8240#1056#1105#1056#1108#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Width = 162.519790000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1025#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 551.811380000000000000
          Width = 83.149660000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1057#8249
            #1056#1105#1056#183#1056#1112#1056#181#1057#1026#1056#181#1056#1029#1056#1105#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 634.961040000000000000
          Width = 83.149660000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 192.756030000000000000
        Width = 718.110700000000000000
        DataSet = frxDBCAT1
        DataSetName = 'frxDBCAT1'
        RowCount = 0
        Stretched = True
        object Memo6: TfrxMemoView
          Left = 162.519790000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBCAT1."NameTovar"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 461.102660000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBCAT1."KolPerPak"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBCAT1."BarCode"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 551.811380000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBCAT1."EdIzm"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 634.961040000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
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
            '[frxDBCAT1."PriceIn"] ')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 79.370130000000000000
        Top = 272.126160000000000000
        Width = 718.110700000000000000
        object Memo8: TfrxMemoView
          Left = 15.118120000000000000
          Top = 11.338590000000010000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1057#8240#1056#1105#1056#1108)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 302.362400000000000000
          Top = 11.338590000000010000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 15.118120000000000000
          Top = 34.015770000000030000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[NamePost]')
        end
        object Memo11: TfrxMemoView
          Left = 302.362400000000000000
          Top = 34.015770000000030000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[FirmName]')
        end
        object Memo12: TfrxMemoView
          Left = 15.118120000000000000
          Top = 56.692950000000050000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '______________________/______________/')
        end
        object Memo13: TfrxMemoView
          Left = 302.362400000000000000
          Top = 56.692950000000050000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '______________________/______________/')
        end
      end
    end
  end
  object spContractAppendixTovar: TStoredProc
    CachedUpdates = True
    BeforePost = spContractAppendixTovarBeforePost
    BeforeDelete = spContractAppendixTovarBeforeDelete
    OnNewRecord = spContractAppendixTovarNewRecord
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectContractAppendixTovar'
    UpdateObject = UpdateContractAppendixTovar
    Left = 440
    Top = 248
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
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@ContractNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@AppendixNo'
        ParamType = ptInput
        Value = '1'
      end>
    object spContractAppendixTovarContractNo: TSmallintField
      FieldName = 'ContractNo'
    end
    object spContractAppendixTovarAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
    end
    object spContractAppendixTovarBarCode: TStringField
      FieldName = 'BarCode'
      Origin = '#Tmp.BarCode'
      FixedChar = True
      Size = 30
    end
    object spContractAppendixTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = '#Tmp.NameTovar'
      FixedChar = True
      Size = 50
    end
    object spContractAppendixTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = '#Tmp.CompanyName'
      FixedChar = True
    end
    object spContractAppendixTovarPriceIn: TBCDField
      FieldName = 'PriceIn'
      Origin = 'ContractAppendixTovar.PriceIn'
      DisplayFormat = '0.0000'
      EditFormat = '0.0000'
      Precision = 18
    end
    object spContractAppendixTovarEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object spContractAppendixTovarKolPerPak: TSmallintField
      FieldName = 'KolPerPak'
      Origin = '#Tmp.KolPerPak'
    end
    object spContractAppendixTovarNotBuy: TBooleanField
      FieldName = 'NotBuy'
    end
  end
end
