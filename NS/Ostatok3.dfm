object fmOstatok3: TfmOstatok3
  Left = 71
  Top = 143
  BorderStyle = bsSingle
  Caption = #1050' '#1079#1072#1082#1091#1087#1082#1077
  ClientHeight = 327
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 640
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 636
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 623
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 68
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = aCard
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton6: TToolButton
        Left = 68
        Top = 0
        Action = aPrint
        DropdownMenu = PopupMenuPrint
        ParentShowHint = False
        ShowHint = True
        Style = tbsDropDown
      end
      object ToolButton8: TToolButton
        Left = 149
        Top = 0
        Action = aZak
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButton3: TToolButton
        Left = 217
        Top = 0
        Hint = #1047#1072#1087#1080#1089#1072#1090#1100' '#1076#1083#1103' '#1087#1077#1088#1077#1076#1072#1095#1080' '#1092#1072#1081#1083
        Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
        DropdownMenu = PopupMenuSave
        ImageIndex = 13
        Style = tbsDropDown
        OnClick = aXMLExecute
      end
      object ToolButton4: TToolButton
        Left = 298
        Top = 0
        Action = acDelZakaz
      end
      object ToolButton5: TToolButton
        Left = 366
        Top = 0
        Action = aReadZakaz
      end
      object ToolButton7: TToolButton
        Left = 434
        Top = 0
        Caption = #1052#1077#1085#1077#1076#1078#1077#1088#1099
        DropdownMenu = PopupMenuSotrud
        ImageIndex = 5
        Style = tbsDropDown
        OnClick = acSotrudsExecute
      end
      object ToolButton2: TToolButton
        Left = 515
        Top = 0
        Action = aExit
      end
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 42
    Width = 640
    Height = 266
    Align = alClient
    DataSource = dsOstatokAndSale
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnCheckButton = RxDBGrid1CheckButton
    OnGetCellParams = RxDBGrid1GetCellParams
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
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
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = 'Microsoft Sans Serif'
        Title.Font.Style = []
        Width = 130
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        ReadOnly = True
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolRashod'
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1085#1086
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolZak'
        Title.Caption = #1047#1072#1082#1072#1079
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPerPak'
        ReadOnly = True
        Title.Caption = #1042' '#1091#1087'-'#1082#1077'.'
        Width = 44
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolDay'
        ReadOnly = True
        Title.Caption = #1044#1085'.'
        Width = 30
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LastPriceIn'
        ReadOnly = True
        Title.Caption = #1055#1086#1089#1083' '#1074#1093'. '#1094#1077#1085#1072
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072' '#1087#1088'.'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nacenka'
        ReadOnly = True
        Title.Caption = #1053#1072#1094' %'
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolNorma'
        Title.Caption = #1053#1086#1088#1084#1072' '#1085#1072' '#1089#1082#1083#1072#1076#1077
        Width = 95
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolMaxOnSklad'
        Title.Caption = #1052#1072#1082#1089#1080#1084#1091#1084' '#1085#1072' '#1089#1082#1083#1072#1076#1077
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price3'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072' '#1054#1055#1058
        Width = -1
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'NacenkaOPT'
        ReadOnly = True
        Title.Caption = #1053#1072#1094' '#1054#1055#1058
        Width = -1
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'Price5'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072' '#1054#1055#1058'2'
        Width = -1
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'NacenkaOPT2'
        ReadOnly = True
        Title.Caption = #1053#1072#1094' '#1054#1055#1058'2'
        Width = -1
        Visible = False
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 308
    Width = 640
    Height = 19
    Panels = <
      item
        Width = 100
      end
      item
        Width = 250
      end
      item
        Width = 150
      end>
  end
  object dsOstatokAndSale: TDataSource
    DataSet = spOstatokAndSale
    Left = 288
    Top = 168
  end
  object spOstatokAndSale: TStoredProc
    CachedUpdates = True
    BeforePost = spOstatokAndSaleBeforePost
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OstatokAndSale'
    UpdateObject = UpdateSQL1
    Left = 288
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
        DataType = ftString
        Name = '@OrderBy'
        ParamType = ptInput
        Value = 'Company.CompanyName, Tovar.NameTovar'
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '@Sotruds'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@TipSelectSotruds'
        ParamType = ptInput
        Value = 1
      end
      item
        DataType = ftString
        Name = '@VidNakls'
        ParamType = ptInput
        Value = '(1,4,5,6)'
      end>
    object spOstatokAndSaleTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spOstatokAndSaleKol: TBCDField
      FieldName = 'Kol'
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleLastPriceIn: TBCDField
      FieldName = 'LastPriceIn'
      DisplayFormat = '0.00##'
      Precision = 10
    end
    object spOstatokAndSaleNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object spOstatokAndSaleCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spOstatokAndSalePrice: TBCDField
      FieldName = 'Price'
      DisplayFormat = '0.00##'
      Precision = 10
    end
    object spOstatokAndSaleNacenka: TBCDField
      FieldName = 'Nacenka'
      DisplayFormat = '0.00'
      Precision = 30
      Size = 15
    end
    object spOstatokAndSalePrice3: TBCDField
      FieldName = 'Price3'
      DisplayFormat = '0.00##'
      Precision = 10
    end
    object spOstatokAndSaleNacenkaOPT: TBCDField
      FieldName = 'NacenkaOPT'
      DisplayFormat = '0.00'
      Precision = 30
      Size = 15
    end
    object spOstatokAndSaleKolRashod: TBCDField
      FieldName = 'KolRashod'
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleKolZak: TBCDField
      FieldName = 'KolZak'
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleNotBuy: TBooleanField
      FieldName = 'NotBuy'
      OnChange = spOstatokAndSaleNotBuyChange
    end
    object spOstatokAndSaleKolNorma: TBCDField
      FieldName = 'KolNorma'
      OnChange = spOstatokAndSaleKolNormaChange
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object spOstatokAndSaleKolDay: TSmallintField
      FieldName = 'KolDay'
    end
    object spOstatokAndSalePrice5: TBCDField
      FieldName = 'Price5'
      DisplayFormat = '0.00##'
      Precision = 10
      Size = 2
    end
    object spOstatokAndSaleNacenkaOPT2: TBCDField
      FieldName = 'NacenkaOPT2'
      DisplayFormat = '0.00'
      Precision = 30
      Size = 13
    end
    object spOstatokAndSaleKolMaxOnSklad: TBCDField
      FieldName = 'KolMaxOnSklad'
      OnChange = spOstatokAndSaleKolNormaChange
      Precision = 18
      Size = 3
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 408
    Top = 144
  end
  object quUpdTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'update Tovar set NotBuy=:NotBuy'
      'where TovarNo=:TovarNo'
      ' ')
    Left = 208
    Top = 112
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'NotBuy'
        ParamType = ptUnknown
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end>
  end
  object quUpdateOstatok: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'update Tovar set KolNorma=:KolNorma, KolMaxOnSklad= :KolMaxOnSkl' +
        'ad'
      'where TovarNo=:TovarNo ')
    Left = 32
    Top = 112
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'KolNorma'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'KolMaxOnSklad'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end>
  end
  object frxDBOstatokAndSale: TfrxDBDataset
    UserName = 'frxDBOstatokAndSale'
    CloseDataSource = False
    DataSet = spOstatokAndSale
    Left = 288
    Top = 216
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.509229687500000000
    ReportOptions.LastChange = 43584.633496238430000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 144
    Top = 272
    Datasets = <
      item
        DataSet = frxDBOstatokAndSale
        DataSetName = 'frxDBOstatokAndSale'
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
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 75.590600000000000000
          Top = 3.779530000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1057#1026#1056#1112#1057#8249)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 154.960730000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBOstatokAndSale."CompanyName"'
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Width = 668.976810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."CompanyName"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 75.590600000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 11.338590000000000000
          Width = 404.409710000000000000
          Height = 18.897650000000000000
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
        end
        object Memo4: TfrxMemoView
          Left = 415.748300000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 498.897960000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#1109#1057#1026#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 582.047620000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1056#1108#1057#1027'. '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 196.535560000000000000
        Width = 718.110700000000000000
        DataSet = frxDBOstatokAndSale
        DataSetName = 'frxDBOstatokAndSale'
        RowCount = 0
        object Memo6: TfrxMemoView
          Left = 11.338590000000000000
          Width = 404.409710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."NameTovar"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 415.748300000000000000
          Width = 83.149660000000000000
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
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."Kol"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 498.897960000000000000
          Width = 83.149660000000000000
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
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."KolNorma"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 582.047620000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DataField = 'KolMaxOnSklad'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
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
            '[frxDBOstatokAndSale."KolMaxOnSklad"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 238.110390000000000000
        Width = 718.110700000000000000
      end
    end
  end
  object ActionList: TActionList
    Images = dmDataModule.ImageList1
    Left = 648
    Top = 96
    object aCard: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072
      Hint = #1050#1072#1088#1090#1086#1095#1082#1072
      ImageIndex = 6
      ShortCut = 16459
      OnExecute = aCardExecute
    end
    object aPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = aPrintExecute
    end
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 16472
      OnExecute = aExitExecute
    end
    object aZak: TAction
      Caption = #1040#1074#1090#1086#1079#1072#1082#1072#1079
      Hint = #1040#1074#1090#1086#1079#1072#1082#1072#1079
      ImageIndex = 7
      ShortCut = 16474
      OnExecute = aZakExecute
    end
    object aXML: TAction
      Caption = #1047#1072#1082#1072#1079' '#1074' XML'
      Hint = #1047#1072#1087#1080#1089#1072#1090#1100' '#1076#1083#1103' '#1087#1077#1088#1077#1076#1072#1095#1080' '#1092#1072#1081#1083
      ImageIndex = 9
      ShortCut = 16467
      OnExecute = aXMLExecute
    end
    object acExcel: TAction
      Caption = #1047#1072#1082#1072#1079' '#1074' Excel'
      ImageIndex = 8
      ShortCut = 16453
      OnExecute = acExcelExecute
    end
    object acExcelOstatki: TAction
      Caption = #1054#1089#1090#1072#1090#1082#1080' '#1074' Excel'
      ImageIndex = 8
      ShortCut = 16463
      OnExecute = acExcelOstatkiExecute
    end
    object aReadZakaz: TAction
      Caption = #1055#1088#1086#1095#1080#1090#1072#1090#1100
      ImageIndex = 12
      ShortCut = 16429
      OnExecute = aReadZakazExecute
    end
    object acDelZakaz: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 16430
      OnExecute = acDelZakazExecute
    end
    object acAutoZakaz: TAction
      Caption = #1040#1074#1090#1086#1079#1072#1082#1072#1079' ('#1087#1088#1103#1084#1086#1081' '#1088#1072#1089#1095#1077#1090')'
      ImageIndex = 7
      ShortCut = 8237
      OnExecute = acAutoZakazExecute
    end
    object acSotruds: TAction
      Caption = #1042#1099#1073#1088#1072#1090#1100' '#1084#1077#1085#1077#1076#1078#1077#1088#1086#1074
      ImageIndex = 5
      ShortCut = 16460
      OnExecute = acSotrudsExecute
    end
    object acNotSotruds: TAction
      Caption = #1048#1089#1082#1083#1102#1095#1080#1090#1100' '#1084#1077#1085#1077#1076#1078#1077#1088#1086#1074
      ShortCut = 16461
      OnExecute = acNotSotrudsExecute
    end
    object acFilterOnVidNaklR: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1090#1080#1087#1072#1084' '#1085#1072#1082#1083#1072#1076#1072#1085#1099#1093
      ShortCut = 16462
      OnExecute = acFilterOnVidNaklRExecute
    end
  end
  object PopupMenu: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 112
    Top = 88
    object N1: TMenuItem
      Action = aCard
    end
    object N14: TMenuItem
      Action = acFilterOnVidNaklR
    end
    object N2: TMenuItem
      Action = aPrint
    end
    object N3: TMenuItem
      Action = aZak
    end
    object N5: TMenuItem
      Action = aXML
    end
    object N10: TMenuItem
      Action = acDelZakaz
    end
    object N9: TMenuItem
      Action = aReadZakaz
    end
    object N11: TMenuItem
      Action = acAutoZakaz
    end
    object N4: TMenuItem
      Action = aExit
    end
  end
  object quColTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT TovarNo,Sum(Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0)) Kol'
      'FROM Rashod,NaklR,Sklads'
      'WHERE (NaklR.DateNakl>=:DateBegin)   and'
      '(NaklR.DateNakl<=:DateEnd)     and'
      '(NaklR.NaklNo=Rashod.NaklNo)   and'
      '(Rashod.SkladNo=Sklads.SkladNo) and'
      '(Sklads.Priority<>0) and'
      '(NaklR.VidNaklNo<>3)  and'
      '(TovarNo = :TovarNo)'
      'GROUP BY TovarNo')
    Left = 120
    Top = 112
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DateEnd'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end>
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'xml'
    Filter = 'XML '#1092#1072#1081#1083#1099'|*.xml|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 400
    Top = 80
  end
  object PopupMenuPrint: TPopupMenu
    Left = 112
    Top = 40
    object N6: TMenuItem
      Caption = #1047#1072#1082#1072#1079
      OnClick = N6Click
    end
    object N7: TMenuItem
      Caption = #1053#1086#1088#1084#1099
      OnClick = N7Click
    end
    object N8: TMenuItem
      Caption = #1054#1089#1090#1072#1090#1082#1080
      OnClick = N8Click
    end
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38729.610482453700000000
    ReportOptions.LastChange = 42730.510823148150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 240
    Top = 272
    Datasets = <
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
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 1084.725110000000000000
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
        RowCount = 0
        object Memo7: TfrxMemoView
          Width = 453.543600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[NAMETOVAR]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 453.543600000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[NAMEPOST]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 631.181510000000000000
          Width = 102.047310000000000000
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
          Memo.UTF8 = (
            '[OSTATOK]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 835.276130000000000000
          Width = 147.401670000000000000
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
          Memo.UTF8 = (
            '[PRICE]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 982.677800000000000000
          Width = 102.047310000000000000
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
          Memo.UTF8 = (
            '[SUM]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 733.228820000000000000
          Width = 102.047310000000000000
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
          Memo.UTF8 = (
            '[RASHOD]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 1084.725110000000000000
        object Memo2: TfrxMemoView
          Width = 453.543600000000000000
          Height = 18.897650000000000000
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
        end
        object Memo3: TfrxMemoView
          Left = 453.543600000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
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
        end
        object Memo4: TfrxMemoView
          Left = 631.181510000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 835.276130000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1057#1027#1056#187#1056#181#1056#1169'. '#1056#1030#1057#8230'.'#1057#8224#1056#181#1056#1029#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 982.677800000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1109#1057#1027#1057#8218#1056#176#1057#8218#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 733.228820000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1056#1105)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 1084.725110000000000000
        object Memo12: TfrxMemoView
          Left = 453.543600000000000000
          Width = 177.637910000000000000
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
        object Memo13: TfrxMemoView
          Left = 982.677800000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ALLSUM]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 631.181510000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ALLOSTATOK]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 733.228820000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[ALLRASHOD]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 835.276130000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '')
          ParentFont = False
        end
      end
    end
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    OnCheckEOF = frxUserDataset1CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 328
    Top = 272
  end
  object PopupMenuSave: TPopupMenu
    Left = 264
    Top = 40
    object XML1: TMenuItem
      Action = aXML
    end
    object Excel1: TMenuItem
      Action = acExcel
    end
    object Excel2: TMenuItem
      Action = acExcelOstatki
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 312
    Top = 80
  end
  object OpenDialogXML: TOpenDialog
    DefaultExt = 'xml'
    Filter = 'XML '#1092#1072#1081#1083#1099'|*.xml|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 184
    Top = 40
  end
  object PopupMenuSotrud: TPopupMenu
    Left = 472
    Top = 40
    object N12: TMenuItem
      Action = acSotruds
    end
    object N13: TMenuItem
      Action = acNotSotruds
    end
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42730.529436493050000000
    ReportOptions.LastChange = 42730.555055231480000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ' if <Print> then'
      '  MasterData1.Visible := True'
      ' else'
      '  MasterData1.Visible := False;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 416
    Top = 272
    Datasets = <
      item
        DataSet = frxDBOstatokAndSale
        DataSetName = 'frxDBOstatokAndSale'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 20.779530000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo17: TfrxMemoView
          Width = 1084.725110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Height = 18.897650000000000000
        ParentFont = False
        Top = 162.519790000000000000
        Width = 1084.725110000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxDBOstatokAndSale
        DataSetName = 'frxDBOstatokAndSale'
        RowCount = 0
        object Memo14: TfrxMemoView
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          DataField = 'TovarNo'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."TovarNo"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 37.795300000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 351.496290000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          DataField = 'CompanyName'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."CompanyName"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 529.134199999999900000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'KolPerPak'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."KolPerPak"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 578.268090000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DataField = 'Weight'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."Weight"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 646.299630000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DataField = 'LastPriceIn'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."LastPriceIn"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 714.331170000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."Kol"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 789.921770000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'KolRashod'
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."KolRashod"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 865.512370000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOstatokAndSale."KolZak"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 937.323440000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[<frxDBOstatokAndSale."KolZak">*<frxDBOstatokAndSale."LastPriceI' +
              'n">]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 1009.134510000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.1f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[<frxDBOstatokAndSale."KolZak">*<frxDBOstatokAndSale."Weight">]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 287.244280000000000000
        Width = 1084.725110000000000000
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 64.252010000000000000
        Width = 1084.725110000000000000
        object Memo2: TfrxMemoView
          Width = 37.795300000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 37.795300000000000000
          Width = 313.700990000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 351.496290000000000000
          Width = 177.637910000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1057#1026#1056#181#1056#1029#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 529.134199999999900000
          Width = 49.133890000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217' '#1057#1107#1056#1111'-'#1056#1108#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 865.512370000000000000
          Width = 219.212740000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1056#176#1056#183)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 714.331170000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 789.921770000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#1029#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 646.299630000000000000
          Width = 68.031540000000010000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#8230'. '#1057#8224#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 578.268090000000000000
          Width = 68.031540000000010000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 865.512370000000000000
          Top = 18.897650000000000000
          Width = 71.811070000000000000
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
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 937.323440000000000000
          Top = 18.897650000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 1009.134510000000000000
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
            #1056#8217#1056#181#1057#1027', '#1056#1108#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 204.094620000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Left = 714.331170000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOstatokAndSale."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 789.921770000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOstatokAndSale."KolRashod">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 865.512370000000000000
          Width = 71.811070000000000000
          Height = 22.677180000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOstatokAndSale."KolZak">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 937.323440000000000000
          Width = 71.811070000000000000
          Height = 22.677180000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBOstatokAndSale."KolZak">*<frxDBOstatokAndSale."LastPr' +
              'iceIn">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 1009.134510000000000000
          Width = 75.590600000000000000
          Height = 22.677180000000000000
          DataSet = frxDBOstatokAndSale
          DataSetName = 'frxDBOstatokAndSale'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBOstatokAndSale."KolZak">*<frxDBOstatokAndSale."Weight' +
              '">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
end
