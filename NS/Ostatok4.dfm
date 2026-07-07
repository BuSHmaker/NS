object fmOstatok4: TfmOstatok4
  Left = 22
  Top = 262
  Width = 887
  Height = 478
  Caption = #1058#1086#1074#1072#1088#1099' '#1074' '#1079#1072#1082#1091#1087#1082#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 16
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 41
    Width = 879
    Height = 385
    Align = alClient
    DataSource = dsOstatokAndSale
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentFont = False
    PopupMenu = PopupMenu
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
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
        Width = 217
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Width = 96
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        ReadOnly = True
        Title.Caption = #1054#1089#1090#1072#1090#1086#1082
        Width = 49
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolRashod'
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1085#1086
        Width = 49
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolZakInPak'
        Title.Caption = #1047#1072#1082#1072#1079' '#1074' '#1103#1097'.'
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolZak'
        Title.Caption = #1047#1072#1082#1072#1079
        Width = 42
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
        Title.Caption = #1044#1085'.'
        Width = 25
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolZakaz'
        PickList.Strings = (
          #1047#1072#1082#1072#1079#1072#1085#1086' '#1082#1083#1080#1077#1085#1090#1072#1084#1080)
        Title.Caption = #1047#1072#1082'.'#1082#1083'.'
        Width = 47
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolNorma'
        Title.Caption = #1053#1086#1088#1084#1072
        Width = 39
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
        FieldName = 'KolInZakaz'
        Title.Caption = #1042' '#1079#1072#1082#1072#1079#1077
        Width = 53
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072' '#1087#1088'.'
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nacenka'
        ReadOnly = True
        Title.Caption = #1053#1072#1094' %'
        Width = 37
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price3'
        ReadOnly = True
        Title.Caption = #1062#1077#1085#1072' '#1054#1055#1058
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NacenkaOPT'
        ReadOnly = True
        Title.Caption = #1053#1072#1094' '#1054#1055#1058
        Width = 52
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price5'
        Title.Caption = #1062#1077#1085#1072' '#1054#1055#1058'2'
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NacenkaOPT2'
        Title.Caption = #1053#1072#1094' '#1054#1055#1058'2'
        Width = 56
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPrihod'
        Title.Caption = #1047#1072#1082#1091#1087#1083#1077#1085#1086
        Width = 67
        Visible = True
      end>
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 879
    Height = 41
    AutoSize = True
    ButtonHeight = 39
    ButtonWidth = 86
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = aCard
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton8: TToolButton
      Left = 86
      Top = 0
      Action = aZak
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton3: TToolButton
      Left = 172
      Top = 0
      Action = acAll
    end
    object ToolButton4: TToolButton
      Left = 258
      Top = 0
      Action = acTruncation
    end
    object Panel1: TPanel
      Left = 344
      Top = 0
      Width = 341
      Height = 39
      Align = alClient
      TabOrder = 0
      object RxLabel1: TRxLabel
        Left = 110
        Top = 10
        Width = 18
        Height = 16
        Caption = #1087#1086
      end
      object RxLabel2: TRxLabel
        Left = 4
        Top = 10
        Width = 9
        Height = 16
        Caption = #1089
      end
      object rxlPak: TRxLabel
        Left = 222
        Top = 3
        Width = 46
        Height = 13
        Caption = #1071#1097#1080#1082#1086#1074':'
        Color = clInactiveBorder
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object rxlWeight: TRxLabel
        Left = 223
        Top = 18
        Width = 24
        Height = 13
        Caption = #1042#1077#1089':'
        Color = clInactiveBorder
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object deBegin: TDateEdit
        Left = 16
        Top = 7
        Width = 90
        Height = 21
        NumGlyphs = 2
        TabOrder = 0
        OnExit = deBeginExit
      end
      object deEnd: TDateEdit
        Left = 126
        Top = 7
        Width = 89
        Height = 21
        NumGlyphs = 2
        TabOrder = 1
        OnExit = deEndExit
      end
    end
    object ToolButton2: TToolButton
      Left = 685
      Top = 0
      Action = aExit
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 426
    Width = 879
    Height = 19
    Panels = <
      item
        Width = 100
      end
      item
        Width = 300
      end
      item
        Width = 50
      end>
  end
  object dsOstatokAndSale: TDataSource
    DataSet = spOstatokAndSale
    Left = 544
    Top = 136
  end
  object spOstatokAndSale: TStoredProc
    CachedUpdates = True
    BeforePost = spOstatokAndSaleBeforePost
    AfterPost = spOstatokAndSaleAfterPost
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OstatokAndSaleForDemand'
    UpdateObject = UpdateSQL1
    Left = 544
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDate
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@NaklNo'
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
        DataType = ftSmallint
        Name = '@Tip'
        ParamType = ptInput
        Value = '2'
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
      OnChange = spOstatokAndSaleKolZakChange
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
    object spOstatokAndSaleKolZakInPak: TBCDField
      DisplayLabel = #1047#1072#1082#1072#1079' '#1074' '#1103#1097#1080#1082#1072#1093
      DisplayWidth = 16
      FieldName = 'KolZakInPak'
      OnChange = spOstatokAndSaleKolZakInPakChange
      Precision = 32
      Size = 14
    end
    object spOstatokAndSaleColor: TIntegerField
      FieldName = 'Color'
    end
    object spOstatokAndSaleKolZakaz: TBCDField
      FieldName = 'KolZakaz'
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleKolInZakaz: TBCDField
      FieldName = 'KolInZakaz'
      Precision = 10
      Size = 3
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
    object spOstatokAndSaleKolPrihod: TBCDField
      FieldName = 'KolPrihod'
      Precision = 10
      Size = 3
    end
    object spOstatokAndSaleKolPakOnTray: TSmallintField
      FieldName = 'KolPakOnTray'
    end
  end
  object UpdateSQL1: TUpdateSQL
    Left = 648
    Top = 88
  end
  object quUpdTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'update Tovar set NotBuy=:NotBuy,Color=:Color'
      'where TovarNo=:TovarNo'
      ' '
      ' ')
    Left = 464
    Top = 80
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'NotBuy'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Color'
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
      'update Tovar set KolNorma=:KolNorma'
      'where TovarNo=:TovarNo ')
    Left = 200
    Top = 72
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'KolNorma'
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
    DataSource = dsOstatokAndSale
    Left = 544
    Top = 192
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
    ReportOptions.LastChange = 38729.604156678200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 88
    Top = 360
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
          Top = 3.779530000000001000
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
        Height = 22.677180000000000000
        Top = 158.740260000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBOstatokAndSale."CompanyName"'
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Top = 3.779529999999994000
          Width = 359.055350000000000000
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
        Height = 22.677180000000000000
        Top = 75.590600000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 11.338590000000000000
          Width = 192.756030000000000000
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
          Left = 204.094620000000000000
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
          Left = 287.244280000000000000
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
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 718.110700000000000000
        DataSet = frxDBOstatokAndSale
        DataSetName = 'frxDBOstatokAndSale'
        RowCount = 0
        object Memo6: TfrxMemoView
          Left = 11.338590000000000000
          Width = 192.756030000000000000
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
          Left = 204.094620000000000000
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
          Left = 287.244280000000000000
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
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 245.669450000000000000
        Width = 718.110700000000000000
      end
    end
  end
  object ActionList: TActionList
    Images = dmDataModule.ImageList1
    Left = 744
    Top = 304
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
      ShortCut = 27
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
      Visible = False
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
    object acAll: TAction
      Caption = #1042#1077#1089#1100' '#1090#1086#1074#1072#1088
      ImageIndex = 1
      ShortCut = 16449
      OnExecute = acAllExecute
    end
    object acTruncation: TAction
      Caption = #1054#1082#1088#1091#1075#1083#1077#1085#1080#1077
      ImageIndex = 14
      ShortCut = 16458
      OnExecute = acTruncationExecute
    end
    object acToFirst: TAction
      Caption = #1050' '#1087#1077#1088#1074#1086#1081' '#1085#1077' '#1087#1091#1089#1090#1086#1081
      ImageIndex = 5
      ShortCut = 16454
      OnExecute = acToFirstExecute
    end
    object acFilterColor: TAction
      Caption = #1055#1086' '#1094#1074#1077#1090#1091
      OnExecute = acFilterColorExecute
    end
    object acSetFilter: TAction
      Caption = 'acSetFilter'
      OnExecute = acSetFilterExecute
    end
    object acSetColor: TAction
      Caption = #1055#1086#1084#1077#1090#1080#1090#1100' '#1094#1074#1077#1090#1086#1084
      OnExecute = acSetColorExecute
    end
    object acFilterNotBuy: TAction
      Caption = #1058#1086#1083#1100#1082#1086' '#1087#1086#1084#1077#1090#1082#1086#1081' "'#1079#1072#1082#1091#1087#1072#1090#1100'"'
      OnExecute = acFilterNotBuyExecute
    end
    object acAutoZakaz: TAction
      Caption = 'acAutoZakaz'
      ImageIndex = 7
      ShortCut = 8237
      OnExecute = acAutoZakazExecute
    end
    object acConstructor: TAction
      Caption = #1050#1086#1085#1089#1090#1088#1091#1082#1090#1086#1088
      ShortCut = 16471
      OnExecute = acConstructorExecute
    end
    object acFilterONTipNakl: TAction
      Caption = #1060#1080#1083#1100#1090#1088' '#1087#1086' '#1090#1080#1087#1072#1084' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
      ShortCut = 16462
      OnExecute = acFilterONTipNaklExecute
    end
    object acAutoZakazX: TAction
      Caption = #1040#1074#1090#1086#1079#1072#1082#1072#1079' ('#1055#1088#1072#1074#1080#1083#1086' 1,5)'
      ImageIndex = 25
      ShortCut = 16472
      OnExecute = acAutoZakazXExecute
    end
  end
  object PopupMenu: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 72
    Top = 160
    object N1: TMenuItem
      Action = aCard
    end
    object N3: TMenuItem
      Action = aZak
    end
    object N151: TMenuItem
      Action = acAutoZakazX
    end
    object N2: TMenuItem
      Action = acAll
    end
    object N5: TMenuItem
      Action = acTruncation
    end
    object N9: TMenuItem
      Action = acToFirst
    end
    object N10: TMenuItem
      Caption = #1060#1080#1083#1100#1090#1088
      object N12: TMenuItem
        Action = acFilterColor
      end
      object N13: TMenuItem
        Action = acFilterNotBuy
      end
      object N15: TMenuItem
        Action = acFilterONTipNakl
      end
    end
    object ac1: TMenuItem
      Action = acSetColor
    end
    object N14: TMenuItem
      Action = acConstructor
    end
    object N11: TMenuItem
      Caption = '-'
    end
    object N4: TMenuItem
      Action = aExit
    end
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'xml'
    Filter = 'XML '#1092#1072#1081#1083#1099'|*.xml|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 736
    Top = 80
  end
  object PopupMenuPrint: TPopupMenu
    Left = 72
    Top = 56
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
    ReportOptions.LastChange = 38735.654230717590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 152
    Top = 360
    Datasets = <
      item
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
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
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 26.456710000000000000
          Width = 676.535870000000000000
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
        Width = 718.110700000000000000
        DataSet = frxUserDataset1
        DataSetName = 'frxUserDataset1'
        RowCount = 0
        object Memo7: TfrxMemoView
          Width = 177.637910000000000000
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
          Left = 177.637910000000000000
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
          Left = 355.275820000000000000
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
          Left = 457.323130000000000000
          Width = 128.504020000000000000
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
          Left = 585.827150000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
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
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 177.637910000000000000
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
          Left = 355.275820000000000000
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
          Left = 457.323130000000000000
          Width = 128.504020000000000000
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
          Left = 585.827150000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        object Memo12: TfrxMemoView
          Left = 457.323130000000000000
          Width = 128.504020000000000000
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
          Left = 585.827150000000000000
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
      end
    end
  end
  object frxUserDataset1: TfrxUserDataSet
    UserName = 'frxUserDataset1'
    OnCheckEOF = frxUserDataset1CheckEOF
    OnFirst = frxUserDataset1First
    OnNext = frxUserDataset1Next
    Left = 440
    Top = 136
  end
  object PopupMenuSave: TPopupMenu
    Left = 72
    Top = 104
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
    Left = 744
    Top = 128
  end
  object OpenDialogXML: TOpenDialog
    DefaultExt = 'xml'
    Filter = 'XML '#1092#1072#1081#1083#1099'|*.xml|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 744
    Top = 176
  end
  object quCountPak: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sum(Pak) Pak, Sum(WeightPak) WeightPak'
      'from '
      '(select '
      '(case when Tovar.KolPerPak > 0 '
      '          then DemandD.KolIn/Tovar.KolPerPak '
      '         else 0'
      'end) Pak, '
      '         (DemandD.KolIn *Tovar.Weight) WeightPak'
      'from DemandD, Tovar'
      'where DemandD.TovarNo = Tovar.TovarNo and'
      '           DemandD.NaklNo = :NaklNo) as EE')
    Left = 392
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '0'
      end>
    object quCountPakPak: TBCDField
      FieldName = 'Pak'
      Precision = 32
      Size = 14
    end
    object quCountPakWeightPak: TBCDField
      FieldName = 'WeightPak'
      Precision = 32
      Size = 6
    end
  end
  object ColorDialog1: TColorDialog
    Left = 744
    Top = 224
  end
  object quColTovar: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Sum(Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd' +
        ',0)) Kol'
      'FROM Rashod,NaklR,Sklads'
      'WHERE (NaklR.DateNakl >= :DateBegin)   and'
      '      (NaklR.DateNakl <= :DateEnd)     and'
      '      (NaklR.NaklNo=Rashod.NaklNo)     and'
      '      (Rashod.SkladNo=Sklads.SkladNo)  and'
      '      (Sklads.Priority<>0)             and'
      '      (NaklR.VidNaklNo IN %VidNakl)    and'
      '      (NaklR.Buh <> 4)                 and'
      '      (TovarNo = :TovarNo)')
    Macros = <
      item
        DataType = ftString
        Name = 'VidNakl'
        ParamType = ptInput
        Value = '(1,4,5,6)'
      end>
    Left = 304
    Top = 72
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quColTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
  end
end
