object fmProfitByCompany: TfmProfitByCompany
  Left = 1078
  Top = 149
  BorderStyle = bsSingle
  Caption = #1055#1088#1080#1073#1099#1083#1100' '#1087#1086' '#1073#1088#1077#1085#1076#1072#1084
  ClientHeight = 581
  ClientWidth = 525
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 33
    Width = 280
    Height = 548
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object GroupBox4: TGroupBox
      Left = 2
      Top = 15
      Width = 276
      Height = 45
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 12
        Top = 19
        Width = 8
        Height = 13
        Caption = #1089
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 128
        Top = 19
        Width = 15
        Height = 13
        Caption = #1087#1086
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DateTimePicker1: TDateTimePicker
        Left = 23
        Top = 15
        Width = 99
        Height = 21
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 151
        Top = 15
        Width = 98
        Height = 21
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
    object GroupBox5: TGroupBox
      Left = 2
      Top = 479
      Width = 276
      Height = 67
      Align = alBottom
      Caption = #1058#1080#1087
      TabOrder = 1
      object cbBigKassa: TCheckBox
        Left = 23
        Top = 45
        Width = 68
        Height = 16
        Caption = #1050#1040#1057#1057#1040
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object cbKassa: TCheckBox
        Left = 23
        Top = 15
        Width = 61
        Height = 16
        Caption = #1082#1072#1089#1089#1072
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object cbBank: TCheckBox
        Left = 23
        Top = 30
        Width = 68
        Height = 16
        Caption = #1041#1072#1085#1082
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
    object GroupBox6: TGroupBox
      Left = 2
      Top = 60
      Width = 276
      Height = 92
      Align = alTop
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 2
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 15
        Width = 272
        Height = 75
        Align = alClient
        ItemHeight = 13
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 15
        Width = 272
        Height = 75
        Align = alClient
        ItemHeight = 13
        TabOrder = 1
      end
    end
    object GroupBox7: TGroupBox
      Left = 2
      Top = 152
      Width = 276
      Height = 290
      Align = alClient
      Caption = #1050#1086#1083#1086#1085#1082#1080' '#1094#1077#1085
      TabOrder = 3
      object clbColnPrice: TCheckListBox
        Left = 2
        Top = 15
        Width = 272
        Height = 273
        Align = alClient
        ItemHeight = 13
        TabOrder = 0
        OnKeyDown = clbColnPriceKeyDown
      end
    end
    object GroupBox3: TGroupBox
      Left = 2
      Top = 442
      Width = 276
      Height = 37
      Align = alBottom
      TabOrder = 4
      object cxChCBVidNaklR: TcxCheckComboBox
        Left = 8
        Top = 12
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.Items = <>
        TabOrder = 0
        Width = 262
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 280
    Top = 33
    Width = 242
    Height = 548
    Align = alLeft
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
    TabOrder = 1
    object clbCompany: TCheckListBox
      Left = 2
      Top = 15
      Width = 238
      Height = 531
      Align = alClient
      ItemHeight = 13
      PopupMenu = PopupMenu2
      TabOrder = 0
      OnKeyDown = clbCompanyKeyDown
    end
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 525
    Height = 33
    ButtonHeight = 33
    ButtonWidth = 39
    Caption = 'ToolBar1'
    EdgeBorders = [ebLeft, ebRight, ebBottom]
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Hint = #1055#1077#1095#1072#1090#1100
      Caption = #1055#1077#1095#1072#1090#1100
      DropdownMenu = PopupMenu1
      ImageIndex = 0
      Style = tbsDropDown
    end
    object ToolButton3: TToolButton
      Left = 62
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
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
      'SELECT CompanyNo, LTRIM(CompanyName ) CompanyName1, IsBrand'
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
    object quCompanyIsBrand: TBooleanField
      FieldName = 'IsBrand'
    end
  end
  object quColnPrice: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ColnPriceNo, ColnPriceName, Order_'
      'from ColnPrice'
      'Union ALL'
      'select -2,'#39#1042#1093#1086#1076#1085#1072#1103'+2'#39', 1000'
      'order by Order_')
    Left = 128
    Top = 264
    object quColnPriceColnPriceNo: TIntegerField
      FieldName = 'ColnPriceNo'
    end
    object quColnPriceColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      FixedChar = True
    end
    object quColnPriceOrder_: TIntegerField
      FieldName = 'Order_'
    end
  end
  object quVidNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT *'
      'FROM  %_From'
      'ORDER BY VidNaklNo')
    Macros = <
      item
        DataType = ftString
        Name = '_From'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 200
    Top = 320
  end
  object frxProfitByCompany: TfrxReport
    Version = '5.3.1'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41942.477287615700000000
    ReportOptions.LastChange = 42542.455263819440000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxProfitByCompanyGetValue
    Left = 408
    Top = 392
    Datasets = <
      item
        DataSet = frxDbProfitByCompany
        DataSetName = 'frxDbProfitByCompany'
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
        FillType = ftBrush
        Height = 30.236240000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Width = 695.433520000000000000
          Height = 22.677180000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1056#1105' '#1056#1111#1056#1109' '#1056#177#1057#1026#1056#181#1056#1029#1056#1169#1056#176#1056#1112' '#1056#183#1056#176' '#1056#1111#1056#181#1057#1026#1056#1105#1056#1109#1056#1169' c [DateBegi' +
              'n] '#1056#1111#1056#1109' [DateEnd]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 173.858380000000000000
        Width = 718.110700000000000000
        DataSet = frxDbProfitByCompany
        DataSetName = 'frxDbProfitByCompany'
        RowCount = 0
        object Memo3: TfrxMemoView
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          DataField = 'CompanyName'
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDbProfitByCompany."CompanyName"]')
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 188.976500000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataField = 'Kol'
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbProfitByCompany."Kol"]')
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 279.685220000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'SumIn'
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbProfitByCompany."SumIn"]')
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 393.071120000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          DataField = 'SumOut'
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbProfitByCompany."SumOut"]')
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 506.457020000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DataField = 'PercentN'
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbProfitByCompany."PercentN"]')
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 566.929500000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataField = 'Profit'
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbProfitByCompany."Profit"]')
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataField = 'KolTT'
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDbProfitByCompany."KolTT"]')
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 298.582870000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 642.419312533333000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 41.574830000000000000
        Top = 71.811070000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Width = 188.976500000000000000
          Height = 41.574830000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8216#1057#1026#1056#181#1056#1029#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 188.976500000000000000
          Width = 90.708720000000000000
          Height = 41.574830000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 279.685220000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
        object Memo12: TfrxMemoView
          Left = 279.685220000000000000
          Top = 18.897650000000000000
          Width = 113.385900000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1030#1057#8230#1056#1109#1056#1169#1056#1029'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 393.071120000000000000
          Top = 18.897650000000000000
          Width = 113.385900000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1169'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 506.457020000000000000
          Width = 60.472480000000000000
          Height = 41.574830000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1029#1056#176#1057#8224#1056#181#1056#1029#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 566.929500000000000000
          Width = 102.047310000000000000
          Height = 41.574830000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#177#1057#8249#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 41.574830000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1118)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 215.433210000000000000
        Width = 718.110700000000000000
        object Memo16: TfrxMemoView
          Width = 188.976500000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 188.976500000000000000
          Width = 90.708720000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            '[SUM(<frxDbProfitByCompany."Kol">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 279.685220000000000000
          Width = 113.385900000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            '[SUM(<frxDbProfitByCompany."SumIn">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 393.071120000000000000
          Width = 113.385900000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            '[SUM(<frxDbProfitByCompany."SumOut">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 506.457020000000000000
          Width = 60.472480000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            
              '[IIF(SUM(<frxDbProfitByCompany."SumIn">,MasterData1)=0,0,(SUM(<f' +
              'rxDbProfitByCompany."SumOut">,MasterData1)/SUM(<frxDbProfitByCom' +
              'pany."SumIn">,MasterData1)*100-100))]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 566.929500000000000000
          Width = 102.047310000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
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
            '[SUM(<frxDbProfitByCompany."Profit">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 22.677180000000000000
          DataSet = frxDbProfitByCompany
          DataSetName = 'frxDbProfitByCompany'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KolTT]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object spProfitByCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ProfitByCompany'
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
        DataType = ftString
        Name = '@ColnPrice'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Company'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftSmallint
        Name = '@Tip'
        ParamType = ptInput
        Size = 5
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@KolTT'
        ParamType = ptOutput
        Value = 0
      end>
    object spProfitByCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spProfitByCompanyKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object spProfitByCompanySumIn: TBCDField
      FieldName = 'SumIn'
      Precision = 32
      Size = 2
    end
    object spProfitByCompanyProfit: TBCDField
      FieldName = 'Profit'
      Precision = 32
      Size = 2
    end
    object spProfitByCompanySumOut: TBCDField
      FieldName = 'SumOut'
      Precision = 32
      Size = 2
    end
    object spProfitByCompanyNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spProfitByCompanyPercentN: TBCDField
      FieldName = 'PercentN'
      Precision = 18
      Size = 2
    end
    object spProfitByCompanyKolTT: TSmallintField
      FieldName = 'KolTT'
    end
  end
  object dsProfitByCompany: TDataSource
    Left = 416
    Top = 264
  end
  object frxDbProfitByCompany: TfrxDBDataset
    UserName = 'frxDbProfitByCompany'
    CloseDataSource = False
    DataSet = spProfitByCompany
    BCDToCurrency = False
    Left = 416
    Top = 328
  end
  object PopupMenu1: TPopupMenu
    Left = 328
    Top = 152
    object N1: TMenuItem
      Caption = #1055#1086' '#1073#1088#1077#1085#1076#1072#1084
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #1055#1086' '#1090#1086#1074#1072#1088#1072#1084
      OnClick = N2Click
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 328
    Top = 400
    object N3: TMenuItem
      Caption = #1042#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = #1057#1085#1103#1090#1100' '#1074#1089#1077
      OnClick = N4Click
    end
    object N5: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' "'#1073#1088#1077#1085#1076'"'
      OnClick = N5Click
    end
    object N6: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' '#1085#1077' "'#1073#1088#1077#1085#1076'"'
      OnClick = N6Click
    end
  end
end
