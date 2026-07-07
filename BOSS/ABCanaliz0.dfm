object fmABC: TfmABC
  Left = 277
  Top = 194
  BorderStyle = bsSingle
  Caption = #1040#1042#1057'-'#1072#1085#1072#1083#1080#1079' '#1087#1088#1086#1076#1072#1078
  ClientHeight = 681
  ClientWidth = 680
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 17
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 356
    Height = 620
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 0
    object GroupBox4: TGroupBox
      Left = 10
      Top = 20
      Width = 336
      Height = 60
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 16
        Top = 25
        Width = 9
        Height = 16
        Caption = #1089
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 167
        Top = 25
        Width = 19
        Height = 16
        Caption = #1087#1086
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DateTimePicker1: TDateTimePicker
        Left = 30
        Top = 20
        Width = 129
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 197
        Top = 20
        Width = 129
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
    object GroupBox5: TGroupBox
      Left = 10
      Top = 502
      Width = 336
      Height = 110
      Caption = #1058#1080#1087
      TabOrder = 1
      object cbBigKassa: TCheckBox
        Left = 30
        Top = 79
        Width = 119
        Height = 21
        Caption = #1050#1040#1057#1057#1040
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object cbKassa: TCheckBox
        Left = 30
        Top = 20
        Width = 119
        Height = 21
        Caption = #1082#1072#1089#1089#1072
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object cbBank: TCheckBox
        Left = 30
        Top = 49
        Width = 119
        Height = 21
        Caption = #1041#1072#1085#1082
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
    object GroupBox6: TGroupBox
      Left = 10
      Top = 89
      Width = 336
      Height = 168
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 2
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 18
        Width = 332
        Height = 148
        Align = alClient
        ItemHeight = 17
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 18
        Width = 332
        Height = 148
        Align = alClient
        ItemHeight = 17
        TabOrder = 1
      end
    end
    object GroupBox7: TGroupBox
      Left = 10
      Top = 258
      Width = 336
      Height = 130
      Caption = #1040#1085#1072#1083#1080#1079#1080#1088#1091#1077#1084#1099#1081' '#1087#1072#1088#1072#1084#1077#1090#1088
      TabOrder = 3
      object RadioButton1: TRadioButton
        Left = 30
        Top = 30
        Width = 139
        Height = 20
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
        TabOrder = 0
      end
      object RadioButton2: TRadioButton
        Left = 30
        Top = 59
        Width = 139
        Height = 21
        Caption = #1057#1091#1084#1084#1072' '#1087#1088#1086#1076#1072#1078
        Checked = True
        TabOrder = 1
        TabStop = True
      end
      object RadioButton3: TRadioButton
        Left = 30
        Top = 89
        Width = 139
        Height = 21
        Caption = #1057#1091#1084#1084#1072' '#1087#1088#1080#1073#1099#1083#1080
        TabOrder = 2
      end
    end
    object GroupBox8: TGroupBox
      Left = 10
      Top = 389
      Width = 336
      Height = 114
      Caption = #1040#1042#1057'-'#1082#1083#1072#1089#1089#1099
      TabOrder = 4
      object Label3: TLabel
        Left = 101
        Top = 26
        Width = 9
        Height = 17
        Alignment = taRightJustify
        Caption = 'A'
      end
      object Label4: TLabel
        Left = 101
        Top = 54
        Width = 9
        Height = 17
        Alignment = taRightJustify
        Caption = 'B'
      end
      object Label5: TLabel
        Left = 101
        Top = 82
        Width = 9
        Height = 17
        Alignment = taRightJustify
        Caption = 'C'
      end
      object Label6: TLabel
        Left = 226
        Top = 30
        Width = 12
        Height = 17
        Caption = '%'
      end
      object Label7: TLabel
        Left = 226
        Top = 54
        Width = 12
        Height = 17
        Caption = '%'
      end
      object Label8: TLabel
        Left = 226
        Top = 82
        Width = 12
        Height = 17
        Caption = '%'
      end
      object ceC: TRxCalcEdit
        Left = 118
        Top = 79
        Width = 100
        Height = 26
        AutoSize = False
        DisplayFormat = ',0.00'
        ButtonWidth = 25
        NumGlyphs = 2
        TabOrder = 2
      end
      object ceA: TRxCalcEdit
        Left = 118
        Top = 20
        Width = 100
        Height = 26
        AutoSize = False
        DisplayFormat = ',0.00'
        ButtonWidth = 25
        NumGlyphs = 2
        TabOrder = 0
      end
      object ceB: TRxCalcEdit
        Left = 118
        Top = 49
        Width = 100
        Height = 26
        AutoSize = False
        DisplayFormat = ',0.00'
        ButtonWidth = 25
        NumGlyphs = 2
        TabOrder = 1
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 356
    Top = 0
    Width = 317
    Height = 620
    Align = alLeft
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
    TabOrder = 1
    object clbCompany: TCheckListBox
      Left = 2
      Top = 19
      Width = 313
      Height = 599
      Align = alClient
      ItemHeight = 17
      TabOrder = 0
      OnKeyDown = clbCompanyKeyDown
    end
  end
  object GroupBox3: TGroupBox
    Left = 0
    Top = 620
    Width = 680
    Height = 61
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 207
      Top = 20
      Width = 92
      Height = 30
      Caption = 'OK'
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object BitBtn2: TBitBtn
      Left = 404
      Top = 20
      Width = 92
      Height = 30
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 136
    Top = 120
    object quPointPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quPointPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
    object quPointDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.Points.DataBaseName'
      FixedChar = True
      Size = 50
    end
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT CompanyNo, LTRIM(CompanyName ) CompanyName1 '
      'FROM  Company '
      'ORDER BY CompanyName')
    Macros = <>
    Left = 440
    Top = 104
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quCompanyCompanyName1: TStringField
      FieldName = 'CompanyName1'
      FixedChar = True
    end
  end
  object spABC: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ABC_Analiz'
    Left = 408
    Top = 208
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
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftSmallint
        Name = '@Tip'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = '@A'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = '@B'
        ParamType = ptInput
      end
      item
        DataType = ftCurrency
        Name = '@C'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Filter'
        ParamType = ptInput
        Value = '1=1'
      end>
    object spABCRank: TAutoIncField
      FieldName = 'Rank'
    end
    object spABCTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spABCNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spABCCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spABCKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object spABCSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 3
    end
    object spABCPart: TBCDField
      FieldName = 'Part'
      Precision = 32
      Size = 16
    end
    object spABCPartSum: TBCDField
      FieldName = 'PartSum'
      Precision = 32
      Size = 16
    end
    object spABCClass: TStringField
      FieldName = 'Class'
      FixedChar = True
      Size = 1
    end
  end
  object dsABC: TDataSource
    DataSet = spABC
    Left = 416
    Top = 264
  end
  object frxDbABC: TfrxDBDataset
    UserName = 'frxDbABC'
    CloseDataSource = False
    DataSet = spABC
    Left = 416
    Top = 328
  end
  object frxABC: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 41695.471855289400000000
    ReportOptions.LastChange = 41695.619243379630000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxABCGetValue
    Left = 504
    Top = 320
    Datasets = <
      item
        DataSet = frxDbABC
        DataSetName = 'frxDbABC'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 755.905999999999900000
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Width = 752.126470000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#8217#1056#1038'-'#1056#176#1056#1029#1056#176#1056#187#1056#1105#1056#183' [Tip] '#1057#1027' [DateBegin] '#1056#1111#1056#1109' [DateEnd] ')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 30.236240000000000000
        Top = 64.252010000000000000
        Width = 755.905999999999900000
        object Memo11: TfrxMemoView
          Width = 37.795300000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'/'#1056#1111)
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 37.795300000000000000
          Width = 37.795300000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1030' '#1056#1110#1057#1026'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 75.590599999999990000
          Width = 317.480520000000000000
          Height = 30.236240000000000000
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
        end
        object Memo14: TfrxMemoView
          Left = 393.071120000000000000
          Width = 105.826840000000000000
          Height = 30.236240000000000000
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
        object Memo15: TfrxMemoView
          Left = 498.897960000000000000
          Width = 68.031540000000010000
          Height = 30.236240000000000000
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
        object Memo16: TfrxMemoView
          Left = 566.929500000000000000
          Width = 83.149660000000000000
          Height = 30.236240000000000000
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
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 650.079160000000000000
          Width = 52.913420000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 702.992580000000000000
          Width = 52.913420000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1057#1039' '#1056#1029#1056#176#1056#1108#1056#1109#1056#1111'.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 196.535560000000000000
        Width = 755.905999999999900000
        DataSet = frxDbABC
        DataSetName = 'frxDbABC'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 75.590599999999990000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDbABC
          DataSetName = 'frxDbABC'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDbABC."NameTovar"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 393.071120000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          DataField = 'CompanyName'
          DataSet = frxDbABC
          DataSetName = 'frxDbABC'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDbABC."CompanyName"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 498.897960000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDbABC
          DataSetName = 'frxDbABC'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbABC."Kol"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 566.929500000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DataField = 'Summa'
          DataSet = frxDbABC
          DataSetName = 'frxDbABC'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbABC."Summa"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 650.079160000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'Part'
          DataSet = frxDbABC
          DataSetName = 'frxDbABC'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbABC."Part"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 702.992580000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DataField = 'PartSum'
          DataSet = frxDbABC
          DataSetName = 'frxDbABC'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbABC."PartSum"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 37.795300000000000000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 154.960730000000000000
        Width = 755.905999999999900000
        Condition = 'frxDbABC."Class"'
        object Memo4: TfrxMemoView
          Width = 755.905999999999900000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#1113#1056#187#1056#176#1057#1027#1057#1027' [frxDbABC."Class"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 238.110390000000000000
        Width = 755.905999999999900000
        object Memo19: TfrxMemoView
          Left = 498.897960000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbABC."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 566.929500000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbABC."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 650.079160000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbABC."Part">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 702.992580000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Width = 498.897960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1030' '#1056#1108#1056#187#1056#176#1057#1027#1057#1027#1056#181' [COUNT(MasterData1)] '#1056#1029#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030 +
              #1056#176#1056#1029#1056#1105#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 317.480520000000000000
        Width = 755.905999999999900000
        object Memo24: TfrxMemoView
          Left = 498.897960000000000000
          Width = 68.031540000000010000
          Height = 22.677180000000000000
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbABC."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Width = 498.897960000000000000
          Height = 22.677180000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
        end
        object Memo26: TfrxMemoView
          Left = 566.929500000000000000
          Width = 83.149660000000000000
          Height = 22.677180000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbABC."Summa">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 650.079160000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDbABC."Part">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 702.992580000000000000
          Width = 52.913420000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
end
