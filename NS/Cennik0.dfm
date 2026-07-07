object fmCennikOtdel: TfmCennikOtdel
  Left = 30
  Top = 164
  Width = 917
  Height = 460
  ActiveControl = RxDBGrid1
  Caption = #1055#1077#1095#1072#1090#1100' '#1094#1077#1085#1085#1080#1082#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 42
    Width = 909
    Height = 371
    Align = alClient
    DataSource = dsOstatok
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        Title.Caption = #1050#1086#1076
        Width = 56
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BarCode'
        Title.Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 380
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'kol'
        Title.Caption = #1054#1089#1090#1072#1090#1086#1082
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price1'
        Title.Caption = #1062#1077#1085#1072' '#1088#1086#1079#1085
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price2'
        Title.Caption = #1062#1077#1085#1072' '#1086#1087#1090
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price3'
        Title.Caption = #1062#1077#1085#1072' '#1082#1088'. '#1086#1087#1090
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DatePereoc'
        Title.Caption = #1044#1072#1090#1072' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 909
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 905
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 892
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 43
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Caption = #1055#1077#1095#1072#1090#1100
        DropdownMenu = PopupMenu1
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton2: TToolButton
        Left = 56
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 413
    Width = 909
    Height = 19
    Panels = <>
  end
  object quOstatok: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tovar.TovarNo,Tovar.NameTovar,Tovar.Tip,Company.CompanyNa' +
        'me,Tovar.SurPrice0,'
      '       Tovar.Price0,'
      '       Tovar.Price1,'
      '       Tovar.Price2,'
      '       Tovar.Price3,'
      '       Tovar.Price4,'
      '       Tovar.Price5,'
      '       Tovar.Price6,'
      '       Tovar.Price7,'
      '       Tovar.Price8,'
      '       Tovar.Price9,'
      '       Tovar.Price10,'
      '       Tovar.Price11,'
      '       Tovar.Price12,'
      '       Tovar.Price13,'
      '       Tovar.Price14,'
      '       Tovar.Price15,'
      '       Tovar.Price16,'
      '       Tovar.TipNDS,'
      '       dp.DatePereoc'
      
        'from Tovar left outer join Company on (Company.CompanyNo=Tovar.C' +
        'ompanyNo)'
      
        '                  left join (select TovarNo, MAX(DatePereocen) D' +
        'atePereoc from Pereocenka group by TovarNo)as dp   on Tovar.Tova' +
        'rNo = dp.TovarNo'
      ' order by %_order'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'NameTovar'
      end>
    Left = 128
    Top = 72
    object quOstatokNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 30
    end
    object quOstatokTip: TSmallintField
      FieldName = 'Tip'
      Origin = 'BASE.Tovar.Tip'
    end
    object quOstatokCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
    object quOstatokTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.Ostatok.TovarNo'
    end
    object quOstatokPrice0: TBCDField
      FieldName = 'Price0'
      Origin = 'BASE.Tovar.Price0'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokSurPrice0: TBCDField
      FieldName = 'SurPrice0'
      Origin = 'BASE.Tovar.SurPrice0'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice6: TBCDField
      FieldName = 'Price6'
      Origin = 'BASE.Tovar.Price6'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object quOstatokTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Tovar.TipNDS'
    end
    object quOstatokPrice1: TBCDField
      FieldName = 'Price1'
      Origin = 'BASE.Tovar.Price1'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice2: TBCDField
      FieldName = 'Price2'
      Origin = 'BASE.Tovar.Price2'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice3: TBCDField
      FieldName = 'Price3'
      Origin = 'BASE.Tovar.Price3'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice4: TBCDField
      FieldName = 'Price4'
      Origin = 'BASE.Tovar.Price4'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice5: TBCDField
      FieldName = 'Price5'
      Origin = 'BASE.Tovar.Price5'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice7: TBCDField
      FieldName = 'Price7'
      Origin = 'BASE.Tovar.Price7'
      Precision = 10
      Size = 2
    end
    object quOstatokPrice8: TBCDField
      FieldName = 'Price8'
      Origin = 'BASE.Tovar.Price8'
      Precision = 10
      Size = 2
    end
  end
  object dsOstatok: TDataSource
    DataSet = spPrintPriceTag
    Left = 128
    Top = 120
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.515051620400000000
    ReportOptions.LastChange = 45123.712173368050000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnBeforePrint = frxReport1BeginDoc
    OnGetValue = frxReport1GetValue
    Left = 312
    Top = 264
    Datasets = <
      item
        DataSet = frxDBPrintPriceTag
        DataSetName = 'frxDBPrintPriceTag'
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
      Columns = 2
      ColumnWidth = 90.000000000000000000
      ColumnPositions.Strings = (
        '0'
        '90')
      object MasterData1: TfrxMasterData
        Height = 171.299320000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPrintPriceTag
        DataSetName = 'frxDBPrintPriceTag'
        RowCount = 0
        object Memo2: TfrxMemoView
          ShiftMode = smDontShift
          Left = 9.338590000000000000
          Top = 31.236240000000000000
          Width = 321.260050000000000000
          Height = 56.692950000000000000
          DataField = 'NameTovar'
          DataSet = frxDBPrintPriceTag
          DataSetName = 'frxDBPrintPriceTag'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrintPriceTag."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 9.338590000000000000
          Top = 8.559060000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1108#1056#1109#1056#1169' [frxDBPrintPriceTag."TovarNo"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Left = 1.779530000000000000
          Top = 1.000000000000000000
          Height = 170.299320000000000000
          Frame.Typ = [ftLeft]
          Frame.Width = 2.000000000000000000
        end
        object Line3: TfrxLineView
          Left = 341.157700000000000000
          Top = 1.000000000000000000
          Height = 170.299320000000000000
          Frame.Typ = [ftLeft]
          Frame.Width = 2.000000000000000000
        end
        object Line4: TfrxLineView
          Left = 1.779530000000000000
          Top = 1.000000000000000000
          Width = 340.157700000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Line2: TfrxLineView
          Top = 170.078850000000000000
          Width = 339.378170000000000000
          Frame.Typ = [ftTop]
          Frame.Width = 2.000000000000000000
        end
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 94.488250000000000000
          Width = 147.401670000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#166#1057#8211#1056#1029#1056#176' '#1057#1026#1056#1109#1056#183#1056#1169#1057#1026#1057#8211#1056#177)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Top = 117.165430000000000000
          Width = 147.401670000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#166#1057#8211#1056#1029#1056#176' '#1056#1110#1057#1107#1057#1026#1057#8218#1056#1109#1056#1030#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 18.897650000000000000
          Top = 139.842610000000000000
          Width = 147.401670000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#166#1057#8211#1056#1029#1056#176' '#1056#1030#1056#181#1056#187#1056#1105#1056#1108#1056#176' '#1056#1110#1057#1107#1057#1026#1057#8218#1056#1109#1056#1030#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 173.858380000000000000
          Top = 94.488250000000000000
          Width = 143.622140000000000000
          Height = 22.677180000000000000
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
            '[frxDBPrintPriceTag."Price1"] '#1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 173.858380000000000000
          Top = 117.165430000000000000
          Width = 143.622140000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPrintPriceTag
          DataSetName = 'frxDBPrintPriceTag'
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
            '[frxDBPrintPriceTag."Price2"] '#1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 173.858380000000000000
          Top = 139.842610000000000000
          Width = 143.622140000000000000
          Height = 22.677180000000000000
          DataSet = frxDBPrintPriceTag
          DataSetName = 'frxDBPrintPriceTag'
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
            '[frxDBPrintPriceTag."Price3"] '#1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 102.047310000000000000
          Top = 7.559060000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            #1057#8364#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169'  [frxDBPrintPriceTag."BarCode"]')
          ParentFont = False
        end
      end
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 304
    Top = 184
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 304
    Top = 120
    object N1: TMenuItem
      Caption = #1057#1080#1075#1072#1088#1077#1090#1085#1099#1077
      Visible = False
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1053#1072#1082#1083#1077#1081#1082#1072
      Visible = False
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #1052#1072#1083#1077#1085#1100#1082#1080#1077
      Visible = False
      OnClick = N3Click
    end
    object N20231: TMenuItem
      Caption = #1062#1077#1085#1085#1080#1082#1080' 2023'
      OnClick = N20231Click
    end
  end
  object frxDBOstatok: TfrxDBDataset
    UserName = 'frxDBOstatok'
    CloseDataSource = False
    DataSet = quOstatok
    Left = 128
    Top = 176
  end
  object spPrintPriceTag: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrintPriceTag'
    Left = 504
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@OrderBy'
        ParamType = ptInput
        Value = 'dp.DatePereoc desc, t.NameTovar'
      end>
    object spPrintPriceTagTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spPrintPriceTagNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spPrintPriceTagCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spPrintPriceTagPrice1: TBCDField
      FieldName = 'Price1'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object spPrintPriceTagPrice2: TBCDField
      FieldName = 'Price2'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object spPrintPriceTagPrice3: TBCDField
      FieldName = 'Price3'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
    object spPrintPriceTagDatePereoc: TDateTimeField
      FieldName = 'DatePereoc'
    end
    object spPrintPriceTagBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object spPrintPriceTagkol: TBCDField
      FieldName = 'kol'
      DisplayFormat = '0.000'
      Precision = 32
      Size = 3
    end
  end
  object mdPrintPriceTag: TRxMemoryData
    FieldDefs = <
      item
        Name = 'TovarNo'
        DataType = ftInteger
      end
      item
        Name = 'BarCode'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'NameTovar'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'CompanyName'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'Price1'
        DataType = ftCurrency
      end
      item
        Name = 'Price2'
        DataType = ftCurrency
      end
      item
        Name = 'Price3'
        DataType = ftCurrency
      end>
    Left = 504
    Top = 144
    object mdPrintPriceTagTovarNo: TIntegerField
      FieldName = 'TovarNo'
    end
    object mdPrintPriceTagBarCode: TStringField
      FieldName = 'BarCode'
    end
    object mdPrintPriceTagNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object mdPrintPriceTagCompanyName: TStringField
      FieldName = 'CompanyName'
      Size = 50
    end
    object mdPrintPriceTagPrice1: TCurrencyField
      FieldName = 'Price1'
    end
    object mdPrintPriceTagPrice2: TCurrencyField
      FieldName = 'Price2'
    end
    object mdPrintPriceTagPrice3: TCurrencyField
      FieldName = 'Price3'
    end
  end
  object frxDBPrintPriceTag: TfrxDBDataset
    UserName = 'frxDBPrintPriceTag'
    CloseDataSource = False
    FieldAliases.Strings = (
      'TovarNo=TovarNo'
      'BarCode=BarCode'
      'NameTovar=NameTovar'
      'CompanyName=CompanyName'
      'Price1=Price1'
      'Price2=Price2'
      'Price3=Price3')
    DataSet = mdPrintPriceTag
    Left = 512
    Top = 208
  end
end
