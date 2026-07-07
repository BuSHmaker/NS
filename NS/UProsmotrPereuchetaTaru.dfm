object fmProsmotrPereucheTara: TfmProsmotrPereucheTara
  Left = 183
  Top = 193
  BorderStyle = bsSingle
  Caption = #1055#1088#1086#1089#1084#1086#1090#1088' '#1087#1077#1088#1077#1091#1095#1077#1090#1072' '#1090#1072#1088#1099
  ClientHeight = 474
  ClientWidth = 714
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 17
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 38
    Width = 714
    Height = 436
    Align = alClient
    DataSource = DataSource1
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NameTara'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 369
      end
      item
        EditButtons = <>
        FieldName = 'KolCalc'
        Footers = <>
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1088#1072#1089#1095'.'
        Title.TitleButton = True
        Width = 99
      end
      item
        EditButtons = <>
        FieldName = 'KolPere'
        Footers = <>
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1092#1072#1082#1090'.'
        Title.TitleButton = True
        Width = 98
      end
      item
        DisplayFormat = '0.00#'
        EditButtons = <>
        FieldName = 'PriceOut'
        Footers = <>
        Title.Caption = #1062#1077#1085#1072
        Title.TitleButton = True
        Width = 99
      end>
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 714
    Height = 38
    ButtonHeight = 36
    ButtonWidth = 49
    Caption = 'ToolBar1'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Images = dmDataModule.ImageList1
    ParentFont = False
    ShowCaptions = True
    TabOrder = 1
    object CBSklad: TComboBox
      Left = 0
      Top = 7
      Width = 145
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = CBSkladChange
    end
    object CBDatePere: TComboBox
      Left = 145
      Top = 7
      Width = 145
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      OnChange = CBDatePereChange
    end
    object ToolButton2: TToolButton
      Left = 290
      Top = 0
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      OnClick = ToolButton2Click
    end
    object ToolButton1: TToolButton
      Left = 339
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton1Click
    end
  end
  object QSklad: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select OtdelNo, NameOtdel from SkladsTara order by OtdelNo')
    Macros = <>
    Left = 680
    Top = 48
  end
  object QDataPereucheta: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DatePere from Tara_Pereuchet'
      'where  OtdelNo=:OtdelNo'
      'group by  DatePere'
      'order by  DatePere Desc')
    Macros = <>
    Left = 712
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'OtdelNo'
        ParamType = ptInput
        Value = '1'
      end>
  end
  object DataSource1: TDataSource
    DataSet = spViewPereuchet
    Left = 64
    Top = 176
  end
  object spViewPereuchet: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.Tara_InputPere'
    Left = 248
    Top = 200
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@OtdelNo'
        ParamType = ptInput
        Value = '1'
      end
      item
        DataType = ftDateTime
        Name = '@DatePere'
        ParamType = ptInput
        Value = '02.02.2007'
      end>
    object spViewPereuchetTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object spViewPereuchetOstatokIn: TBCDField
      FieldName = 'OstatokIn'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetKolPrih: TBCDField
      FieldName = 'KolPrih'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetKolZak: TBCDField
      FieldName = 'KolZak'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetKolPrihM: TBCDField
      FieldName = 'KolPrihM'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetKolRasM: TBCDField
      FieldName = 'KolRasM'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetKolCalc: TBCDField
      FieldName = 'KolCalc'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetKolPere: TBCDField
      FieldName = 'KolPere'
      Precision = 32
      Size = 3
    end
    object spViewPereuchetPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 3
    end
    object spViewPereuchetNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object frxDBTara_InputPere: TfrxDBDataset
    UserName = 'frxDBTara_InputPere'
    CloseDataSource = False
    DataSet = spViewPereuchet
    Left = 400
    Top = 160
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39330.569021493100000000
    ReportOptions.LastChange = 39330.704791967590000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 144
    Top = 280
    Datasets = <
      item
        DataSet = frxDBTara_InputPere
        DataSetName = 'frxDBTara_InputPere'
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
        '30,23624'
        '230,55133'
        '279,68522'
        '396,85065'
        '340,1577'
        '449,76407'
        '502,67749'
        '555,59091'
        '612,28386'
        '665,19728')
      object ReportTitle1: TfrxReportTitle
        Height = 83.149660000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000001000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#1027#1057#8218' '#1074#8222#8211'[PAGE#]')
        end
        object Memo3: TfrxMemoView
          Top = 30.236240000000000000
          Width = 30.236240000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'/'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 30.236240000000000000
          Top = 30.236240000000000000
          Width = 200.315090000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
          Left = 230.551330000000000000
          Top = 30.236240000000000000
          Width = 49.133890000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 279.685220000000000000
          Top = 30.236239999999990000
          Width = 117.165430000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 279.685220000000000000
          Top = 64.252010000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 340.157700000000000000
          Top = 64.252010000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 396.850650000000000000
          Top = 30.236239999999990000
          Width = 105.826840000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230'. '#1057#1107#1057#8225#1056#181#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 396.850650000000000000
          Top = 64.252010000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 449.764070000000000000
          Top = 64.252010000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 502.677490000000000000
          Top = 30.236239999999990000
          Width = 109.606370000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#183#1056#187#1056#1105#1057#8364#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 502.677490000000000000
          Top = 64.252010000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 555.590910000000000000
          Top = 64.252010000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 612.283860000000000000
          Top = 30.236239999999990000
          Width = 105.826840000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1057#8225#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 612.283860000000000000
          Top = 64.252010000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 665.197280000000000000
          Top = 64.252010000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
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
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 162.519790000000000000
        Width = 718.110700000000000000
        DataSet = frxDBTara_InputPere
        DataSetName = 'frxDBTara_InputPere'
        RowCount = 0
        object Memo1: TfrxMemoView
          Width = 30.236240000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 30.236240000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          DataField = 'NameTara'
          DataSet = frxDBTara_InputPere
          DataSetName = 'frxDBTara_InputPere'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBTara_InputPere."NameTara"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 230.551330000000000000
          Width = 49.133890000000000000
          Height = 15.118120000000000000
          DataField = 'PriceOut'
          DataSet = frxDBTara_InputPere
          DataSetName = 'frxDBTara_InputPere'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTara_InputPere."PriceOut"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 279.685220000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataField = 'KolPere'
          DataSet = frxDBTara_InputPere
          DataSetName = 'frxDBTara_InputPere'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTara_InputPere."KolPere"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 340.157700000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[<frxDBTara_InputPere."KolPere">*<frxDBTara_InputPere."PriceOut"' +
              '>]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 396.850650000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DataField = 'KolCalc'
          DataSet = frxDBTara_InputPere
          DataSetName = 'frxDBTara_InputPere'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBTara_InputPere."KolCalc"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 449.764070000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[<frxDBTara_InputPere."KolCalc">*<frxDBTara_InputPere."PriceOut"' +
              '>]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 502.677490000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolPere"> > <frxDBTara_InputPere."Kol' +
              'Calc">,<frxDBTara_InputPere."KolPere">-<frxDBTara_InputPere."Kol' +
              'Calc">,0)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 555.590910000000000000
          Width = 56.692950000000010000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolPere"> > <frxDBTara_InputPere."Kol' +
              'Calc">,(<frxDBTara_InputPere."KolPere"> - <frxDBTara_InputPere."' +
              'KolCalc">)*<frxDBTara_InputPere."PriceOut">,0)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 612.283860000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolCalc"> >= <frxDBTara_InputPere."Ko' +
              'lPere">,<frxDBTara_InputPere."KolCalc"> - <frxDBTara_InputPere."' +
              'KolPere">,0)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 665.197280000000000000
          Width = 52.913420000000000000
          Height = 15.118120000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBTara_InputPere."KolCalc"> >= <frxDBTara_InputPere."Ko' +
              'lPere">,(<frxDBTara_InputPere."KolCalc">-<frxDBTara_InputPere."K' +
              'olPere">)*<frxDBTara_InputPere."PriceOut">,0)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 718.110700000000000000
          Width = 7.559060000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[mmm]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 245.669450000000000000
        Top = 238.110390000000000000
        Width = 718.110700000000000000
        object Memo28: TfrxMemoView
          Left = 7.559060000000000000
          Top = 52.913419999999920000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#181#1057#1027#1056#1108#1056#1109#1056#181' '#1056#1029#1056#176#1056#187#1056#1105#1057#8225#1056#1105#1056#181':')
        end
        object Memo29: TfrxMemoView
          Left = 181.417440000000000000
          Top = 52.913420000000030000
          Width = 589.440907150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaOstStr]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 7.559060000000000000
          Top = 75.590600000000050000
          Width = 211.653680000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026#1057#1027#1056#1108#1056#1109#1056#1110#1056#1109' '#1057#1107#1057#8225#1056#181#1057#8218#1056#176':')
        end
        object Memo31: TfrxMemoView
          Left = 240.490428360000000000
          Top = 75.590600000000050000
          Width = 501.210871640000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[SummaCalcStr]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 37.795300000000000000
          Top = 105.826840000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1056#181#1056#1169#1056#176#1057#8218#1056#181#1056#187#1057#1034' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'_______________________' +
              '_____')
        end
        object Memo33: TfrxMemoView
          Left = 37.795300000000000000
          Top = 128.504020000000000000
          Width = 370.393940000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#167#1056#187#1056#181#1056#1029#1057#8249' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105'____________________________')
        end
        object Memo34: TfrxMemoView
          Left = 143.622140000000000000
          Top = 147.401670000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo35: TfrxMemoView
          Left = 143.622140000000000000
          Top = 170.078850000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo36: TfrxMemoView
          Left = 143.622140000000000000
          Top = 192.756030000000100000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftBottom]
        end
        object Memo37: TfrxMemoView
          Left = 7.559060000000000000
          Top = 30.236240000000010000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1056#1111#1056#1105#1057#1027#1056#1105':')
        end
        object Memo38: TfrxMemoView
          Left = 11.338590000000000000
          Top = 215.433210000000100000
          Width = 400.630180000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1114#1056#176#1057#8218#1056#181#1057#1026#1056#1105#1056#176#1056#187#1057#1034#1056#1029#1056#1109' '#1056#1109#1057#8218#1056#1030#1056#181#1057#8218#1057#1027#1057#8218#1056#1030#1056#181#1056#1029#1056#1029#1056#1109#1056#181' '#1056#187#1056#1105#1057#8224#1056#1109'______' +
              '__________________')
        end
        object Memo39: TfrxMemoView
          Left = 185.196970000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
        end
        object Memo40: TfrxMemoView
          Left = 279.685220000000000000
          Width = 117.165430000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBTara_InputPere."KolPere">*<frxDBTara_InputPere."Price' +
              'Out">,MasterData1)]')
        end
        object Memo41: TfrxMemoView
          Left = 396.850650000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            
              '[SUM(<frxDBTara_InputPere."KolCalc">*<frxDBTara_InputPere."Price' +
              'Out">,MasterData1)]')
        end
        object Memo42: TfrxMemoView
          Left = 502.677490000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaIzl]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 612.283860000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaNed]')
          ParentFont = False
        end
      end
    end
  end
end
