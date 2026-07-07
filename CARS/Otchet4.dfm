object fmOtchet4: TfmOtchet4
  Left = 194
  Top = 154
  Width = 850
  Height = 644
  Caption = 'fmOtchet4'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 241
    Height = 105
    Caption = #1054#1090#1095#1077#1090' '#1086' '#1074#1099#1074#1086#1079#1077' '#1090#1086#1074#1072#1088#1072' '#1087#1086' '#1076#1085#1103#1084' '#1085#1077#1076#1077#1083#1080
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 120
    Width = 241
    Height = 105
    Caption = #1057#1090#1072#1090#1080#1089#1090#1080#1095#1077#1089#1082#1080#1081' '#1086#1090#1095#1077#1090' '#1087#1086' '#1093#1086#1076#1082#1072#1084
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 256
    Top = 8
    Width = 273
    Height = 105
    Caption = #1057#1090#1072#1090#1080#1089#1090#1080#1082#1072' '#1087#1086' '#1089#1086#1073#1089#1090#1074#1077#1085#1085#1099#1084
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 256
    Top = 120
    Width = 273
    Height = 105
    Caption = #1056#1072#1089#1095#1077#1090' '#1101#1082#1086#1085#1086#1084#1080#1095#1077#1089#1082#1086#1081' '#1101#1092#1092#1077#1082#1090#1080#1074#1085#1086#1089#1090#1080
    TabOrder = 3
  end
  object GroupBox5: TGroupBox
    Left = 8
    Top = 232
    Width = 241
    Height = 145
    Caption = ' '#1040#1082#1090' '
    TabOrder = 4
  end
  object GroupBox6: TGroupBox
    Left = 258
    Top = 232
    Width = 264
    Height = 145
    Caption = #1057#1074#1077#1088#1082#1072' '#1087#1088#1086#1073#1077#1075#1072
    TabOrder = 5
  end
  object GroupBox7: TGroupBox
    Left = 13
    Top = 384
    Width = 189
    Height = 85
    Caption = #1054#1090#1095#1077#1090' '#1088#1072#1079#1074#1077#1088#1085#1091#1090#1086' '#1087#1086' '#1085#1072#1082#1083#1072#1076#1085#1099#1084
    TabOrder = 6
  end
  object GroupBox8: TGroupBox
    Left = 215
    Top = 384
    Width = 169
    Height = 85
    Caption = #1054#1090#1095#1077#1090' '#1087#1086' '#1093#1086#1076#1082#1072#1084' ('#1084#1072#1088#1096#1088#1091#1090#1072#1084')'
    TabOrder = 7
  end
  object GroupBox9: TGroupBox
    Left = 400
    Top = 384
    Width = 185
    Height = 81
    Caption = 'GroupBox9'
    TabOrder = 8
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38741.608581805600000000
    ReportOptions.LastChange = 38806.789564456020000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 152
    Top = 72
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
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
        '287,24428')
      object ReportTitle1: TfrxReportTitle
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 15.118120000000000000
          Width = 699.213050000000000000
          Height = 41.574830000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 593.386210000000000000
        Width = 718.110700000000000000
        object Memo54: TfrxMemoView
          Left = 154.960629921260000000
          Width = 162.519685039370000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115)
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 317.480520000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 351.496290000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 385.512060000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 419.527830000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 453.543600000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 487.559370000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 521.575140000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD7">,MasterData1)]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118110240000000000
        Top = 393.071120000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        Stretched = True
        object Memo16: TfrxMemoView
          Left = 154.960730000000000000
          Width = 132.283550000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'Address'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."Address"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 317.480520000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'WD1'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."WD1"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 351.496290000000000000
          Width = 34.015748030000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'WD2'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."WD2"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 385.512060000000000000
          Width = 34.015748030000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'WD3'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."WD3"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 419.527830000000000000
          Width = 34.015748030000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'WD4'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."WD4"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 453.543600000000000000
          Width = 34.015748030000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'WD5'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."WD5"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 487.559370000000000000
          Width = 34.015748030000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'WD6'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."WD6"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 521.575140000000000000
          Width = 34.015748030000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'WD7'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."WD7"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 555.590910000000000000
          Width = 52.913420000000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          DataField = 'MaxWD'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."MaxWD"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 608.504330000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'WDay'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."WDay"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 661.417750000000000000
          Width = 56.692950000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'WeekDay'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."WeekDay"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 287.244280000000000000
          Width = 30.236240000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataField = 'RegionName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."RegionName"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."PointNo"'
        KeepTogether = True
        OutlineText = 'frxDBDataset1."PointNo"'
        Stretched = True
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DataField = 'PointName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset1."PointName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897637795275600000
        Top = 514.016080000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          Left = 154.960629921260000000
          Width = 162.519685039370000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1109#1057#1026#1056#1110#1056#176#1056#1029#1056#1105#1056#183#1056#176#1057#8224#1056#1105#1056#1105)
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 317.480520000000000000
          Width = 34.015770000000000000
          Height = 18.897637795275600000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 351.496290000000000000
          Width = 34.015748030000000000
          Height = 18.897637795275600000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 385.512060000000000000
          Width = 34.015748030000000000
          Height = 18.897637795275600000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 419.527830000000000000
          Width = 34.015748030000000000
          Height = 18.897637795275600000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 453.543600000000000000
          Width = 34.015748030000000000
          Height = 18.897637795275600000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 487.559370000000000000
          Width = 34.015748030000000000
          Height = 18.897637795275600000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 521.575140000000000000
          Width = 34.015748030000000000
          Height = 18.897637795275600000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD7">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 302.362400000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."SotrudName"'
        OutlineText = 'frxDBDataset1."SotrudName"'
        Stretched = True
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DataField = 'SotrudName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[frxDBDataset1."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 472.441250000000000000
        Width = 718.110700000000000000
        object Memo36: TfrxMemoView
          Left = 154.960629921260000000
          Width = 162.519685039370000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#176#1056#1110#1056#181#1056#1029#1057#8218#1057#1107)
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 317.480520000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 351.496290000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 385.512060000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 419.527830000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 453.543600000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 487.559370000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 521.575140000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD7">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader3: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 347.716760000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset1."Name"'
        OutlineText = 'frxDBDataset1."Name"'
        Stretched = True
        object Memo15: TfrxMemoView
          Left = 3.779530000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DataField = 'Name'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset1."Name"]')
          ParentFont = False
        end
      end
      object GroupFooter3: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 430.866420000000000000
        Width = 718.110700000000000000
        object Memo45: TfrxMemoView
          Left = 154.960629921260000000
          Width = 162.519685039370000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1056#176#1057#1026#1057#8218#1056#1029#1056#181#1057#1026#1057#1107)
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 317.480520000000000000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 351.496290000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 385.512060000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 419.527830000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 453.543600000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 487.559370000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 521.575140000000000000
          Width = 34.015748030000000000
          Height = 18.897650000000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset1."WD7">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 86.929190000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 136.063080000000000000
          Top = 18.897650000000000000
          Width = 151.181200000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 317.480520000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1029#1056#181#1056#1169#1056#181#1056#187#1057#1034#1056#1029#1056#1105#1056#1108)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 351.496290000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#8218#1056#1109#1057#1026#1056#1029#1056#1105#1056#1108)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 385.512060000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#181#1056#1169#1056#176)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 419.527830000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#167#1056#181#1057#8218#1056#1030#1056#181#1057#1026#1056#1110)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 453.543600000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1039#1057#8218#1056#1029#1056#1105#1057#8224#1056#176)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 487.559370000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#177#1056#177#1056#1109#1057#8218#1056#176)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 521.575140000000000000
          Top = 18.897650000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1057#1027#1056#1108#1057#1026#1056#181#1057#1027#1056#181#1056#1029#1057#1034#1056#181)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 555.590910000000000000
          Top = 18.897650000000000000
          Width = 52.913420000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            'MAX'
            #1056#183#1056#1029#1056#176#1057#8225#1056#181'-'
            #1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 608.504330000000000000
          Top = 18.897650000000000000
          Width = 52.913420000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            'MAX'
            #1056#1169#1056#181#1056#1029#1057#1034
            #1056#1029#1056#181#1056#1169#1056#181#1056#187#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 661.417750000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029#1056#1105'-'
            #1057#1026#1057#1107#1056#181#1056#1112#1057#8249#1056#8470
            #1056#1169#1056#181#1056#1029#1057#1034' '
            #1056#1029#1056#181#1056#1169#1056#181#1056#187#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          Top = 18.897650000000000000
          Width = 136.063080000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo2: TfrxSysMemoView
          Left = 619.842920000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[TIME]')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 521.575140000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[DATE]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 287.244280000000000000
          Top = 18.897650000000000000
          Width = 30.236240000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#181#1056#1108#1057#8218#1056#1109#1057#1026)
          ParentFont = False
          Rotation = 90
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 634.961040000000000000
        Width = 718.110700000000000000
        object SysMemo1: TfrxSysMemoView
          Left = 619.842920000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[PAGE#]')
        end
      end
    end
  end
  object spAddressPostWeekDay: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.AddressPostWeekDay'
    Left = 56
    Top = 32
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
        Value = '01.01.2005'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2006'
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
        Value = 
          '#AddressPost.PointNo, #Sotrud.SotrudName, #AddressPost.Name, #Ad' +
          'dressPost.Address'
      end>
    object spAddressPostWeekDayPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spAddressPostWeekDayName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spAddressPostWeekDayAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spAddressPostWeekDayWD1: TIntegerField
      FieldName = 'WD1'
    end
    object spAddressPostWeekDayWD2: TIntegerField
      FieldName = 'WD2'
    end
    object spAddressPostWeekDayWD3: TIntegerField
      FieldName = 'WD3'
    end
    object spAddressPostWeekDayWD4: TIntegerField
      FieldName = 'WD4'
    end
    object spAddressPostWeekDayWD5: TIntegerField
      FieldName = 'WD5'
    end
    object spAddressPostWeekDayWD6: TIntegerField
      FieldName = 'WD6'
    end
    object spAddressPostWeekDayWD7: TIntegerField
      FieldName = 'WD7'
    end
    object spAddressPostWeekDayWD: TSmallintField
      FieldName = 'WD'
    end
    object spAddressPostWeekDayMaxWD: TIntegerField
      FieldName = 'MaxWD'
    end
    object spAddressPostWeekDayPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spAddressPostWeekDayPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object spAddressPostWeekDayAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spAddressPostWeekDayWeekDay: TStringField
      FieldName = 'WeekDay'
      FixedChar = True
    end
    object spAddressPostWeekDayWDay: TStringField
      FieldName = 'WDay'
      FixedChar = True
    end
    object spAddressPostWeekDayWeekDayNo: TSmallintField
      FieldName = 'WeekDayNo'
    end
    object spAddressPostWeekDayRegionName: TStringField
      FieldName = 'RegionName'
      FixedChar = True
      Size = 10
    end
    object spAddressPostWeekDayWeekDay2: TStringField
      FieldName = 'WeekDay2'
      FixedChar = True
    end
    object spAddressPostWeekDaySotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object spStatisticHodki: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StatisticHodki'
    Left = 32
    Top = 144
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
        Name = '@Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    object spStatisticHodkiHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
    object spStatisticHodkiKolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 32
      Size = 3
    end
    object spStatisticHodkiWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 3
    end
    object spStatisticHodkiNom: TIntegerField
      FieldName = 'Nom'
    end
    object spStatisticHodkiDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object spStatisticHodkiSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 50
    end
    object spStatisticHodkiDistanceKM: TBCDField
      FieldName = 'DistanceKM'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiCostExpedition: TBCDField
      FieldName = 'CostExpedition'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiWorkHours: TSmallintField
      FieldName = 'WorkHours'
    end
    object spStatisticHodkiCostHodka: TBCDField
      FieldName = 'CostHodka'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiSalaryDriver: TBCDField
      FieldName = 'SalaryDriver'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object spStatisticHodkiDriverName: TStringField
      FieldName = 'DriverName'
      FixedChar = True
      Size = 50
    end
    object spStatisticHodkiExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object spStatisticHodkiDWeight: TBCDField
      FieldName = 'DWeight'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiCountWeight: TIntegerField
      FieldName = 'CountWeight'
    end
    object spStatisticHodkiAVGWeight: TBCDField
      FieldName = 'AVGWeight'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiPercentWeight: TBCDField
      FieldName = 'PercentWeight'
      Precision = 32
      Size = 6
    end
    object spStatisticHodkiPercentKolPak: TBCDField
      FieldName = 'PercentKolPak'
      Precision = 32
      Size = 6
    end
    object spStatisticHodkiTrays: TBCDField
      FieldName = 'Trays'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiTonnage: TBCDField
      FieldName = 'Tonnage'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiAVGPercentWeight: TBCDField
      FieldName = 'AVGPercentWeight'
      Precision = 32
      Size = 16
    end
    object spStatisticHodkiAVGPercentKolPak: TBCDField
      FieldName = 'AVGPercentKolPak'
      Precision = 32
      Size = 16
    end
    object spStatisticHodkiAVGTray: TBCDField
      FieldName = 'AVGTray'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiHodkaFuel: TBCDField
      FieldName = 'HodkaFuel'
      Precision = 32
      Size = 6
    end
    object spStatisticHodkiOstatokFuel: TBCDField
      FieldName = 'OstatokFuel'
      Precision = 18
      Size = 3
    end
    object spStatisticHodkiCountPoint: TSmallintField
      FieldName = 'CountPoint'
    end
    object spStatisticHodkiPercentCost: TBCDField
      FieldName = 'PercentCost'
      Precision = 32
      Size = 15
    end
    object spStatisticHodkiUnProfitable: TBooleanField
      FieldName = 'UnProfitable'
    end
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDataset2'
    CloseDataSource = False
    FieldAliases.Strings = (
      'HodkaNo=HodkaNo'
      'KolPak=KolPak'
      'Weight=Weight'
      'Nom=Nom'
      'DateHodka=DateHodka'
      'Summa=Summa'
      'Spravka=Spravka'
      'DistanceKM=DistanceKM'
      'CostExpedition=CostExpedition'
      'WorkHours=WorkHours'
      'CostHodka=CostHodka'
      'SalaryDriver=SalaryDriver'
      'CarName=CarName'
      'DriverName=DriverName'
      'ExpeditorName=ExpeditorName'
      'DWeight=DWeight'
      'CountWeight=CountWeight'
      'AVGWeight=AVGWeight'
      'PercentWeight=PercentWeight'
      'PercentKolPak=PercentKolPak'
      'Trays=Trays'
      'Tonnage=Tonnage'
      'AVGPercentWeight=AVGPercentWeight'
      'AVGPercentKolPak=AVGPercentKolPak'
      'AVGTray=AVGTray'
      'HodkaFuel=HodkaFuel'
      'OstatokFuel=OstatokFuel'
      'CountPoint=CountPoint'
      'PercentCost=PercentCost'
      'UnProfitable=UnProfitable')
    DataSet = spStatisticHodki
    Left = 128
    Top = 144
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38741.608581805600000000
    ReportOptions.LastChange = 39024.467299074070000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 200
    Top = 144
    Datasets = <
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDataset2'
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
      HGuides.Strings = (
        '498,89796')
      VGuides.Strings = (
        '457,32313')
      object ReportTitle1: TfrxReportTitle
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 15.118120000000000000
          Width = 699.213050000000000000
          Height = 41.574830000000000000
          StretchMode = smActualHeight
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 15.118120000000000000
        Top = 434.645950000000000000
        Width = 718.110700000000000000
        object Memo54: TfrxMemoView
          Left = 3.779530000000000000
          Width = 272.126160000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115)
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostHodka">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostExpedition">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."KolPak">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."DistanceKM">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[PercentWeight]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[PercentTrays]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."HodkaFuel">,MasterData1)]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CountPoint">,MasterData1)]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 283.464750000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDataset2'
        RowCount = 0
        object Memo16: TfrxMemoView
          Left = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 15.118110236220500000
          DataField = 'DateHodka'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."DateHodka"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 60.472480000000000000
          Width = 18.897650000000000000
          Height = 15.118110236220500000
          DataField = 'Nom'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."Nom"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 79.370130000000000000
          Width = 102.047310000000000000
          Height = 15.118110240000000000
          DataField = 'ExpeditorName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."ExpeditorName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 181.417440000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataField = 'DriverName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."DriverName"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'Summa'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."Summa"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'CostHodka'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."CostHodka"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataField = 'CostExpedition'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."CostExpedition"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'Weight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."Weight"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataField = 'KolPak'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."KolPak"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataField = 'DistanceKM'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."DistanceKM"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'PercentWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."PercentWeight"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'PercentKolPak'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."PercentKolPak"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataField = 'HodkaFuel'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."HodkaFuel"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataField = 'CountPoint'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."CountPoint"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 238.110390000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset2."CarName"'
        KeepTogether = True
        OutlineText = 'frxDBDataset2."CarName"'
        Stretched = True
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DataField = 'CarName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset2."CarName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 52.913410240000000000
        Top = 321.260050000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Width = 272.126160000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1112#1056#176#1057#8364#1056#1105#1056#1029#1056#181)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostHodka">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostExpedition">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."KolPak">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."DistanceKM">,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 3.779530000000000000
          Top = 18.897650000000000000
          Width = 128.504020000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1057#8249#1056#8470' '#1056#1030#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 139.842610000000000000
          Top = 18.897650000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[MIN(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 3.779530000000000000
          Top = 34.015769999999970000
          Width = 128.504020000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#176#1056#1108#1057#1027#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1057#8249#1056#8470' '#1056#1030#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 139.842610000000000000
          Top = 34.015769999999970000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[MAX(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 343.937230000000000000
          Top = 18.897650000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataField = 'AVGWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."AVGWeight"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 245.669450000000000000
          Top = 18.897650000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#181#1056#1169#1056#1029#1056#1105#1056#8470' '#1056#1030#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 343.937230000000000000
          Top = 37.795300000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataField = 'DWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."DWeight"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 245.669450000000000000
          Top = 37.795300000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1027#1056#1111#1056#181#1057#1026#1057#1027#1056#1105#1057#1039)
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'AVGPercentWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."AVGPercentWeight"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'AVGPercentKolPak'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."AVGPercentKolPak"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 627.401980000000000000
          Top = 18.897650000000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'AVGTray'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset2."AVGTray"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 442.205010000000000000
          Top = 18.897650000000000000
          Width = 147.401670000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#181#1056#1169#1056#1029#1056#181#1056#181' '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1056#1109#1056#1169#1056#1169#1056#1109#1056#1029#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 627.401980000000000000
          Top = 37.795300000000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'Trays'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset2."Trays"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 442.205010000000000000
          Top = 37.795300000000000000
          Width = 181.417440000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#176#1056#1108#1057#1027#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056#181' '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1056#1109#1056#1169#1056#1169#1056#1109#1056#1029#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."HodkaFuel">,MasterData1)]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CountPoint">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 68.031540000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027', '
            #1056#1108#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105'-'
            #1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109
            #1057#1039#1057#8240#1056#1105#1056#1108#1056#1109#1056#1030)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 60.472480000000000000
          Width = 18.897650000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 79.370130000000000000
          Width = 102.047310000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 181.417440000000000000
          Width = 94.488250000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '
            #1056#1030#1057#8249'-'
            #1056#1030#1056#1109#1056#183#1056#176', '
            #1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105'-'
            #1056#1112#1056#1109#1057#1027#1057#8218#1057#1034
            #1057#8230#1056#1109#1056#1169#1056#1108#1056#1105', '
            #1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105'-'
            #1056#1112#1056#1109#1057#1027#1057#8218#1057#1034
            #1057#1036#1056#1108#1057#1027#1056#1111#1056#181'-'
            #1056#1169#1056#1105#1057#1026#1056#1109#1056#1030#1056#176'-'
            #1056#1029#1056#1105#1056#181', '#1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027'-'
            #1057#1027#1057#8218#1056#1109#1057#1039'-'
            #1056#1029#1056#1105#1056#181', '#1056#1108#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176'-'
            #1056#1110#1057#1026#1057#1107#1056#183'-'
            #1056#1108#1056#176' '#1056#1111#1056#1109' '
            #1056#1030#1056#181#1057#1027#1057#1107', %')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176'-'
            #1056#1110#1057#1026#1057#1107#1056#183'-'
            #1056#1108#1056#176' '#1056#1111#1056#1109' '
            #1057#1039#1057#8240'., %')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1111'-'
            #1056#187#1056#1105'-'
            #1056#1030#1056#1109', '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'
            #1056#1030#1056#1109' '
            #1057#8218#1056#1109'-'
            #1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSet = spAddressPostWeekDay
    Left = 152
    Top = 32
  end
  object spStatisticOurCars: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.StatisticOurCars'
    Left = 288
    Top = 24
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
        Value = '02.02.2006'
      end
      item
        DataType = ftDate
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '02.02.2006'
      end>
    object spStatisticOurCarsTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 10
    end
    object spStatisticOurCarsDistanceKM: TBCDField
      FieldName = 'DistanceKM'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsCostHodka: TBCDField
      FieldName = 'CostHodka'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsCostNotNullHodka: TBCDField
      FieldName = 'CostNotNullHodka'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object spStatisticOurCarsPercentHodka: TBCDField
      FieldName = 'PercentHodka'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsFuelHodka: TBCDField
      FieldName = 'FuelHodka'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsOstatokFuel: TBCDField
      FieldName = 'OstatokFuel'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsAddFuelHodka: TBCDField
      FieldName = 'AddFuelHodka'
      Precision = 18
      Size = 3
    end
    object spStatisticOurCarsBeginOstatokFuel: TBCDField
      FieldName = 'BeginOstatokFuel'
      Precision = 18
      Size = 3
    end
  end
  object frxDBDataset3: TfrxDBDataset
    UserName = 'frxDBDataset3'
    CloseDataSource = False
    FieldAliases.Strings = (
      'TipName=TipName'
      'DistanceKM=DistanceKM'
      'CostHodka=CostHodka'
      'CostNotNullHodka=CostNotNullHodka'
      'Summa=Summa'
      'CarName=CarName'
      'PercentHodka=PercentHodka'
      'FuelHodka=FuelHodka'
      'OstatokFuel=OstatokFuel'
      'AddFuelHodka=AddFuelHodka'
      'BeginOstatokFuel=BeginOstatokFuel')
    DataSet = spStatisticOurCars
    Left = 384
    Top = 32
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38741.608581805600000000
    ReportOptions.LastChange = 39010.464249305560000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 456
    Top = 32
    Datasets = <
      item
        DataSet = frxDBDataset3
        DataSetName = 'frxDBDataset3'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '502,67749'
        '672,75634'
        '430,86642'
        '748,34694'
        '608,50433'
        '555,59091')
      object ReportTitle1: TfrxReportTitle
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 15.118120000000000000
          Width = 1035.591220000000000000
          Height = 41.574830000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 336.378170000000000000
        Width = 1046.929810000000000000
        object Memo54: TfrxMemoView
          Left = 117.165430000000000000
          Width = 192.756030000000000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 309.921460000000000000
          Width = 75.590600000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."CostHodka">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 385.512060000000000000
          Width = 45.354360000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."DistanceKM">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 555.590910000000000000
          Width = 52.913420000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."FuelHodka">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 672.756340000000000000
          Width = 75.590600000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[Percent]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Width = 117.165430000000000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 748.346940000000000000
          Width = 298.582870000000000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 608.504330000000000000
          Width = 64.252010000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."OstatokFuel">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 502.677490000000000000
          Width = 52.913420000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."AddFuelHodka">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 430.866420000000000000
          Width = 71.811070000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."BeginOstatokFuel">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 17.007874020000000000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset3
        DataSetName = 'frxDBDataset3'
        RowCount = 0
        Stretched = True
        object Memo2: TfrxMemoView
          Left = 30.236240000000000000
          Width = 86.929190000000000000
          Height = 17.007874015748000000
          StretchMode = smMaxHeight
          DataField = 'TipName'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset3."TipName"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Width = 30.236240000000000000
          Height = 17.007874015748000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 117.165430000000000000
          Width = 192.756030000000000000
          Height = 17.007874015748000000
          StretchMode = smMaxHeight
          DataField = 'CarName'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset3."CarName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 309.921460000000000000
          Width = 75.590600000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataField = 'CostHodka'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."CostHodka"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 672.756340000000000000
          Width = 75.590600000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataField = 'PercentHodka'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."PercentHodka"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 748.346940000000000000
          Width = 177.637910000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 986.457330000000000000
          Width = 60.472480000000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 925.984850000000000000
          Width = 60.472480000000000000
          Height = 15.118110236220500000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 385.512060000000000000
          Width = 45.354360000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataField = 'DistanceKM'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."DistanceKM"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 555.590910000000000000
          Width = 52.913420000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataField = 'FuelHodka'
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."FuelHodka"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 608.504330000000000000
          Width = 64.252010000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."OstatokFuel"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 502.677490000000000000
          Width = 52.913420000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."AddFuelHodka"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 430.866420000000000000
          Width = 71.811070000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset3
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."BeginOstatokFuel"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 86.929190000000000000
        Top = 109.606370000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Left = 30.236240000000000000
          Top = 18.897650000000000000
          Width = 86.929190000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#1026#1056#1108#1056#176' '
            #1056#176#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          Top = 18.897650000000000000
          Width = 30.236240000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo2: TfrxSysMemoView
          Left = 986.457330000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[TIME]')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 888.189550000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[DATE]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 117.165430000000000000
          Top = 18.897650000000000000
          Width = 192.756030000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1056#176#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 309.921460000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105#1056#1112#1056#1109#1057#1027#1057#8218#1057#1034
            #1057#8230#1056#1109#1056#1169#1056#1109#1056#1108', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 385.512060000000000000
          Top = 18.897650000000000000
          Width = 45.354360000000000000
          Height = 68.031540000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1027'-'
            #1057#8218#1056#176#1056#1029'-'
            #1057#8224#1056#1105#1057#1039', '
            #1056#1108#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 430.866420000000000000
          Top = 18.897650000000000000
          Width = 241.889920000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1111#1056#187#1056#1105#1056#1030#1056#1109', '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 672.756340000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 68.031540000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1057#1027#1057#8218#1056#1109#1056#1105#1056#1112#1056#1109'-'
            #1057#1027#1057#8218#1056#1105' '#1057#8218#1057#1026#1056#176#1056#1029#1057#1027'-'
            #1056#1111#1056#1109#1057#1026#1057#8218#1056#1029#1056#1109#1056#8470
            #1056#187#1056#1109#1056#1110#1056#1105#1057#1027#1057#8218#1056#1105#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 748.346940000000000000
          Top = 18.897650000000000000
          Width = 177.637910000000000000
          Height = 68.031540000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#181#1056#1112#1056#1109#1056#1029#1057#8218' ('#1057#1027' '#1057#1107#1056#1108#1056#176#1056#183#1056#176#1056#1029#1056#1105#1056#181#1056#1112' '#1056#1111#1057#1026#1056#1105#1057#8225#1056#1105#1056#1029#1057#8249')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 986.457330000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1112#1056#181'-'
            #1057#8225#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 925.984850000000000000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#1109#1056#1108
            #1056#1109#1056#1108#1056#1109#1056#1029#1057#8225#1056#176'-'
            #1056#1029#1056#1105#1057#1039' '#1057#1026#1056#181'-'
            #1056#1112#1056#1109#1056#1029#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 555.590910000000000000
          Top = 52.913420000000000000
          Width = 52.913420000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 608.504330000000000000
          Top = 52.913420000000000000
          Width = 64.252010000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108
            #1056#1029#1056#176' '#1056#1108#1056#1109#1056#1029#1056#181#1057#8224)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 502.677490000000000000
          Top = 52.913420000000000000
          Width = 52.913420000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1111#1057#1026#1056#176'-'
            #1056#1030#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 430.866420000000000000
          Top = 52.913420000000000000
          Width = 71.811070000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108
            #1056#1029#1056#176' '#1056#1029#1056#176#1057#8225#1056#176#1056#187#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 377.953000000000000000
        Width = 1046.929810000000000000
        object SysMemo1: TfrxSysMemoView
          Left = 952.441560000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[PAGE#]')
        end
      end
    end
  end
  object DBSumList1: TDBSumList
    DataSet = spStatisticOurCars
    ExternalRecalc = False
    SumCollection = <
      item
        FieldName = 'Summa'
        GroupOperation = goSum
      end
      item
        FieldName = 'CostNotNullHodka'
        GroupOperation = goSum
      end>
    VirtualRecords = False
    Left = 472
    Top = 72
  end
  object spCostPerformanceCars: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CostPerformanceCars'
    Left = 320
    Top = 152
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
      end>
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38741.608581805600000000
    ReportOptions.LastChange = 38989.704129224520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport4GetValue
    Left = 392
    Top = 152
    Datasets = <
      item
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDataset2'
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
      HGuides.Strings = (
        '498,89796')
      VGuides.Strings = (
        '457,32313')
      object ReportTitle1: TfrxReportTitle
        Height = 68.031540000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 15.118120000000000000
          Width = 699.213050000000000000
          Height = 41.574830000000000000
          StretchMode = smActualHeight
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 15.118120000000000000
        Top = 449.764070000000000000
        Width = 718.110700000000000000
        object Memo54: TfrxMemoView
          Left = 3.779530000000000000
          Width = 272.126160000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115)
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostHodka">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostExpedition">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."KolPak">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 668.976810000000000000
          Width = 52.913420000000000000
          Height = 15.118110236220500000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."DistanceKM">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[PercentWeight]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[PercentTrays]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."HodkaFuel">,MasterData1)]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CountPoint">,MasterData1)]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 30.236240000000000000
        Top = 283.464750000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset2
        DataSetName = 'frxDBDataset2'
        RowCount = 0
        object Memo16: TfrxMemoView
          Left = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 15.118110236220500000
          DataField = 'DateHodka'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."DateHodka"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 60.472480000000000000
          Width = 18.897650000000000000
          Height = 15.118110236220500000
          DataField = 'Nom'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."Nom"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 79.370130000000000000
          Width = 102.047310000000000000
          Height = 15.118110240000000000
          DataField = 'ExpeditorName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."ExpeditorName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 181.417440000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataField = 'DriverName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."DriverName"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'Summa'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."Summa"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'CostHodka'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."CostHodka"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataField = 'CostExpedition'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."CostExpedition"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataField = 'Weight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."Weight"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 15.118110236220500000
          DataField = 'KolPak'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."KolPak"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataField = 'DistanceKM'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."DistanceKM"]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'PercentWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."PercentWeight"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'PercentKolPak'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."PercentKolPak"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataField = 'HodkaFuel'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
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
            '[frxDBDataset2."HodkaFuel"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataField = 'CountPoint'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."CountPoint"]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 3.779530000000000000
          Top = 15.118119999999980000
          Width = 718.110700000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset2."Spravka"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 238.110390000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDataset2."CarName"'
        KeepTogether = True
        OutlineText = 'frxDBDataset2."CarName"'
        Stretched = True
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          DataField = 'CarName'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset2."CarName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 52.913410240000000000
        Top = 336.378170000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Width = 272.126160000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1112#1056#176#1057#8364#1056#1105#1056#1029#1056#181)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Summa">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostHodka">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CostExpedition">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."KolPak">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."DistanceKM">,MasterData1)]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 3.779530000000000000
          Top = 18.897650000000000000
          Width = 128.504020000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1057#8249#1056#8470' '#1056#1030#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 139.842610000000000000
          Top = 18.897650000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[MIN(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 3.779530000000000000
          Top = 34.015769999999970000
          Width = 128.504020000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#176#1056#1108#1057#1027#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1057#8249#1056#8470' '#1056#1030#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 139.842610000000000000
          Top = 34.015769999999970000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[MAX(<frxDBDataset2."Weight">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 343.937230000000000000
          Top = 18.897650000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataField = 'AVGWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."AVGWeight"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 245.669450000000000000
          Top = 18.897650000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#181#1056#1169#1056#1029#1056#1105#1056#8470' '#1056#1030#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 343.937230000000000000
          Top = 37.795300000000000000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          DataField = 'DWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."DWeight"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 245.669450000000000000
          Top = 37.795300000000000000
          Width = 90.708720000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1027#1056#1111#1056#181#1057#1026#1057#1027#1056#1105#1057#1039)
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'AVGPercentWeight'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."AVGPercentWeight"]')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 15.118110240000000000
          DataField = 'AVGPercentKolPak'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset2."AVGPercentKolPak"]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 627.401980000000000000
          Top = 18.897650000000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'AVGTray'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset2."AVGTray"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 442.205010000000000000
          Top = 18.897650000000000000
          Width = 147.401670000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1038#1057#1026#1056#181#1056#1169#1056#1029#1056#181#1056#181' '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1056#1109#1056#1169#1056#1169#1056#1109#1056#1029#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 627.401980000000000000
          Top = 37.795300000000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          DataField = 'Trays'
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBDataset2."Trays"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 442.205010000000000000
          Top = 37.795300000000000000
          Width = 181.417440000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1114#1056#176#1056#1108#1057#1027#1056#1105#1056#1112#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056#181' '#1056#1108#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#1111#1056#1109#1056#1169#1056#1169#1056#1109#1056#1029#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."HodkaFuel">,MasterData1)]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 15.118110240000000000
          DataSet = frxDBDataset2
          DataSetName = 'frxDBDataset2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBDataset2."CountPoint">,MasterData1)]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 68.031540000000000000
        Top = 109.606370000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 56.692950000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 491.338900000000000000
          Width = 45.354360000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027', '
            #1056#1108#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 578.268090000000000000
          Width = 49.133890000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105'-'
            #1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109
            #1057#1039#1057#8240#1056#1105#1056#1108#1056#1109#1056#1030)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 60.472480000000000000
          Width = 18.897650000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 79.370130000000000000
          Width = 102.047310000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 181.417440000000000000
          Width = 94.488250000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 275.905690000000000000
          Width = 45.354360000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '
            #1056#1030#1057#8249'-'
            #1056#1030#1056#1109#1056#183#1056#176', '
            #1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 321.260050000000000000
          Width = 45.354360000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105'-'
            #1056#1112#1056#1109#1057#1027#1057#8218#1057#1034
            #1057#8230#1056#1109#1056#1169#1056#1108#1056#1105', '
            #1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 366.614410000000000000
          Width = 52.913420000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#8218#1056#1109#1056#1105'-'
            #1056#1112#1056#1109#1057#1027#1057#8218#1057#1034
            #1057#1036#1056#1108#1057#1027#1056#1111#1056#181'-'
            #1056#1169#1056#1105#1057#1026#1056#1109#1056#1030#1056#176'-'
            #1056#1029#1056#1105#1056#181', '#1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 668.976810000000000000
          Width = 49.133890000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027'-'
            #1057#1027#1057#8218#1056#1109#1057#1039'-'
            #1056#1029#1056#1105#1056#181', '#1056#1108#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 536.693260000000000000
          Width = 41.574830000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176'-'
            #1056#1110#1057#1026#1057#1107#1056#183'-'
            #1056#1108#1056#176' '#1056#1111#1056#1109' '
            #1056#1030#1056#181#1057#1027#1057#1107', %')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 627.401980000000000000
          Width = 41.574830000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176'-'
            #1056#1110#1057#1026#1057#1107#1056#183'-'
            #1056#1108#1056#176' '#1056#1111#1056#1109' '
            #1057#1039#1057#8240'., %')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 457.323130000000000000
          Width = 34.015770000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1111'-'
            #1056#187#1056#1105'-'
            #1056#1030#1056#1109', '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          Left = 419.527830000000000000
          Width = 37.795300000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'
            #1056#1030#1056#1109' '
            #1057#8218#1056#1109'-'
            #1057#8225#1056#181#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDataset4: TfrxDBDataset
    UserName = 'frxDBCostPerformanceCars'
    CloseDataSource = False
    FieldAliases.Strings = (
      'TipName=TipName'
      'Our=Our'
      'CarNo=CarNo'
      'CarName=CarName'
      'DistanceKM=DistanceKM'
      'CountHodka=CountHodka'
      'Summa=Summa'
      'SummaPercent=SummaPercent'
      'CostHodka=CostHodka'
      'SalaryDriver=SalaryDriver'
      'SalaryExpeditor=SalaryExpeditor'
      'FuelHodka=FuelHodka'
      'Expenseses=Expenseses'
      'ProfitPersent=ProfitPersent'
      'ProfitAgile=ProfitAgile'
      'FooterOur=FooterOur'
      'HeaderOur=HeaderOur')
    DataSet = spCostPerformanceCars
    Left = 456
    Top = 160
  end
  object spActForPeriod: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ActForPeriod'
    Left = 48
    Top = 272
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Order'
        ParamType = ptInput
      end>
    object spActForPeriodNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spActForPeriodPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spActForPeriodName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spActForPeriodNomNakl: TIntegerField
      FieldName = 'NomNakl'
    end
    object spActForPeriodAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spActForPeriodKolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 18
      Size = 3
    end
    object spActForPeriodWeight: TBCDField
      FieldName = 'Weight'
      Precision = 18
      Size = 3
    end
    object spActForPeriodRegionName: TStringField
      FieldName = 'RegionName'
      FixedChar = True
      Size = 10
    end
    object spActForPeriodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spActForPeriodHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
    object spActForPeriodSpravDostavka: TStringField
      FieldName = 'SpravDostavka'
      FixedChar = True
      Size = 50
    end
    object spActForPeriodSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spActForPeriodWorkTime: TStringField
      FieldName = 'WorkTime'
      FixedChar = True
      Size = 50
    end
    object spActForPeriodTipAct: TStringField
      FieldName = 'TipAct'
      FixedChar = True
      Size = 50
    end
    object spActForPeriodSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 200
    end
    object spActForPeriodCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object spActForPeriodExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object spActForPeriodDriverName: TStringField
      FieldName = 'DriverName'
      FixedChar = True
      Size = 50
    end
    object spActForPeriodNomHodka: TIntegerField
      FieldName = 'NomHodka'
    end
    object spActForPeriodDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object spActForPeriodSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38741.608581805600000000
    ReportOptions.LastChange = 39007.516848043980000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 200
    Top = 272
    Datasets = <
      item
        DataSet = frxDBDataset5
        DataSetName = 'frxDBdsActForPeriod'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '578,26809'
        '56,69295'
        '117,16543'
        '260,78757'
        '457,32313'
        '529,1342'
        '631,18151'
        '774,80365'
        '854,17378')
      object ReportTitle1: TfrxReportTitle
        Height = 68.031540000000010000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 15.118120000000000000
          Width = 1031.811690000000000000
          Height = 34.015770000000010000
          StretchMode = smActualHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 725.669760000000000000
          Top = 41.574830000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[DATE]')
        end
        object SysMemo2: TfrxSysMemoView
          Left = 827.717070000000000000
          Top = 41.574830000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[TIME]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 41.574830000000000000
        Top = 328.819110000000000000
        Width = 1046.929810000000000000
        object Memo33: TfrxMemoView
          Left = 5.807570490000000000
          Top = 8.388712929999997000
          Width = 270.098119510000000000
          Height = 27.655097560000000000
          Memo.UTF8 = (
            #1056#1115#1056#183#1056#1029#1056#176#1056#1108#1056#1109#1056#1112#1056#187#1056#181#1056#1029' _______________________')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118120000000000000
        Top = 253.228510000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset5
        DataSetName = 'frxDBdsActForPeriod'
        RowCount = 0
        Stretched = True
        object Memo16: TfrxMemoView
          Width = 56.692950000000010000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."NomNakl"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 56.692950000000010000
          Width = 60.472480000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."DateNakl"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 117.165430000000000000
          Width = 143.622140000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."Name"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 260.787570000000000000
          Width = 196.535560000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."Address"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 457.323130000000000000
          Width = 71.811070000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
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
            '[frxDBdsActForPeriod."Summa"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 529.134199999999900000
          Width = 49.133890000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."Weight"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 578.268090000000000000
          Width = 52.913420000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."KolPak"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 631.181510000000000000
          Width = 143.622140000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."SotrudName"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 774.803650000000000000
          Width = 79.370130000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."TipAct"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 854.173780000000000000
          Width = 192.756030000000000000
          Height = 15.118110240000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."Spravka"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 207.874150000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBdsActForPeriod."HodkaNo"'
        KeepTogether = True
        OutlineText = 'frxDBdsActForPeriod."HodkaNo"'
        Stretched = True
        object Memo2: TfrxMemoView
          Left = 192.756030000000000000
          Width = 238.110390000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'CarName'
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."CarName"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 64.252010000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."NomHodka"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1168#1056#1109#1056#1169#1056#1108#1056#176' '#1074#8222#8211)
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 117.165430000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."DateHodka"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 98.267780000000000000
          Width = 18.897650000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 506.457020000000000000
          Width = 260.787570000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."DriverName"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 434.645950000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 854.173780000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBdsActForPeriod."ExpeditorName"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 771.024120000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset5
          DataSetName = 'frxDBdsActForPeriod'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 109.606370000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Width = 117.165430000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#176#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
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
            #1056#8217#1056#181#1057#1027', '
            #1056#1108#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 578.268090000000000000
          Width = 52.913420000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109','
            ' '#1057#1039#1057#8240'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Top = 18.897650000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 117.165430000000000000
          Width = 143.622140000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 260.787570000000000000
          Width = 196.535560000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 457.323130000000000000
          Width = 71.811070000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '
            #1056#1110#1057#1026#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 631.181510000000000000
          Width = 143.622140000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1110#1056#181#1056#1029#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 56.692950000000010000
          Top = 18.897650000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 774.803650000000000000
          Width = 272.126160000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 774.803650000000000000
          Top = 18.897650000000000000
          Width = 79.370130000000000000
          Height = 18.897637795275590000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1105#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 854.173780000000000000
          Top = 18.897650000000000000
          Width = 192.756030000000000000
          Height = 18.897637800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1111#1057#1026#1056#176#1056#1030#1056#1108#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 393.071120000000000000
        Width = 1046.929810000000000000
        object SysMemo3: TfrxSysMemoView
          Left = 918.425790000000000000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[PAGE#] '#1056#1105#1056#183' [TOTALPAGES#]')
        end
      end
    end
  end
  object frxDBDataset5: TfrxDBDataset
    UserName = 'frxDBdsActForPeriod'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NaklNo=NaklNo'
      'PointNo=PointNo'
      'Name=Name'
      'NomNakl=NomNakl'
      'Address=Address'
      'KolPak=KolPak'
      'Weight=Weight'
      'RegionName=RegionName'
      'DateNakl=DateNakl'
      'HodkaNo=HodkaNo'
      'SpravDostavka=SpravDostavka'
      'SotrudName=SotrudName'
      'WorkTime=WorkTime'
      'TipAct=TipAct'
      'Spravka=Spravka'
      'CarName=CarName'
      'ExpeditorName=ExpeditorName'
      'DriverName=DriverName'
      'NomHodka=NomHodka'
      'DateHodka=DateHodka'
      'Summa=Summa')
    DataSet = spActForPeriod
    Left = 128
    Top = 272
  end
  object quSverka: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT HodkaM.DateHodka, Cars.CarName, Drivers.DriverName,'
      '       HodkaM.PlanDistanceKM, HodkaM.DistanceKM,'
      '       (HodkaM.PlanDistanceKM - HodkaM.DistanceKM) Raznica'
      'FROM   HodkaM, Cars, Drivers'
      'WHERE  HodkaM.CarNo    =  Cars.CarNo        AND'
      '       HodkaM.DriverNo =  Drivers.DriverNo  AND'
      '       Cars.Our        = 1                  AND'
      '       HodkaM.DateHodka >= :DateBegin       AND'
      '       HodkaM.DateHodka <= :DateEnd'
      'ORDER BY HodkaM.DateHodka, Cars.CarName, Drivers.DriverName'
      '')
    Left = 280
    Top = 280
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
      end>
    object quSverkaDateHodka: TDateTimeField
      FieldName = 'DateHodka'
      Origin = 'BASE.HodkaM.DateHodka'
    end
    object quSverkaCarName: TStringField
      FieldName = 'CarName'
      Origin = 'BASE.Cars.CarName'
      FixedChar = True
      Size = 50
    end
    object quSverkaDriverName: TStringField
      FieldName = 'DriverName'
      Origin = 'BASE.Drivers.DriverName'
      FixedChar = True
      Size = 50
    end
    object quSverkaPlanDistanceKM: TBCDField
      FieldName = 'PlanDistanceKM'
      Origin = 'BASE.HodkaM.PlanDistanceKM'
      Precision = 18
      Size = 3
    end
    object quSverkaDistanceKM: TBCDField
      FieldName = 'DistanceKM'
      Origin = 'BASE.HodkaM.DistanceKM'
      Precision = 18
      Size = 3
    end
    object quSverkaRaznica: TBCDField
      FieldName = 'Raznica'
      Origin = 'BASE.HodkaM.PlanDistanceKM'
      Precision = 19
      Size = 3
    end
  end
  object frxReport6: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38741.608581805600000000
    ReportOptions.LastChange = 39042.797501446760000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 344
    Top = 280
    Datasets = <
      item
        DataSet = frxDBDataset6
        DataSetName = 'frxDBDataset3'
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
        '219,21274'
        '464,88219'
        '83,14966'
        '748,34694'
        '404,40971'
        '343,93723'
        '529,1342')
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 22.677180000000000000
          Width = 706.772110000000000000
          Height = 30.236240000000000000
          StretchMode = smActualHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[RepTitle]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 83.149660000000000000
          Top = 68.031540000000000000
          Width = 136.063080000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#176#1057#1026#1056#1108#1056#176' '#1056#1105' '#1056#1029#1056#1109#1056#1112#1056#181#1057#1026
            #1056#176#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          Top = 68.031540000000000000
          Width = 83.149660000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176
            #1057#8230#1056#1109#1056#1169#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object SysMemo2: TfrxSysMemoView
          Left = 657.638220000000000000
          Top = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[TIME]')
          ParentFont = False
        end
        object SysMemo3: TfrxSysMemoView
          Left = 563.149970000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[DATE]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 219.212740000000000000
          Top = 68.031540000000000000
          Width = 124.724490000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164'.'#1056#152'.'#1056#1115'. '#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 343.937230000000000000
          Top = 68.031540000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#177#1056#181#1056#1110', '#1056#1108#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 529.134200000000000000
          Top = 68.031540000000000000
          Width = 188.976500000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8225#1056#1105#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 343.937230000000000000
          Top = 86.929190000000000000
          Width = 60.472480000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 404.409710000000000000
          Top = 86.929190000000000000
          Width = 60.472480000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 464.882190000000000000
          Top = 86.929190000000000000
          Width = 64.252010000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1056#1029#1056#1105#1057#8224#1056#176
            '(4)-(5)')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 321.260050000000000000
        Width = 718.110700000000000000
        object Memo54: TfrxMemoView
          Left = 117.165430000000000000
          Width = 226.771800000000000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."PlanDistanceKM">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Width = 117.165430000000000000
          Height = 18.897637800000000000
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 464.882190000000000000
          Width = 64.252010000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."Raznica">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 404.409710000000000000
          Width = 60.472480000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
            '[SUM(<frxDBDataset3."DistanceKM">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 529.134200000000000000
          Width = 188.976500000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 17.007874020000000000
        Top = 241.889920000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDataset6
        DataSetName = 'frxDBDataset3'
        RowCount = 0
        Stretched = True
        object Memo2: TfrxMemoView
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset3."DateHodka"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 83.149660000000000000
          Width = 136.063080000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset3."CarName"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 219.212740000000000000
          Width = 124.724490000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset3."DriverName"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."PlanDistanceKM"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 464.882190000000000000
          Width = 64.252010000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."Raznica"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 404.409710000000000000
          Width = 60.472480000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
            '[frxDBDataset3."DistanceKM"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 529.134200000000000000
          Width = 188.976500000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset6
          DataSetName = 'frxDBDataset3'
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
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Left = 83.149660000000000000
          Width = 136.063080000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '2')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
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
            '1')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 219.212740000000000000
          Width = 124.724490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '3')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 529.134200000000000000
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '7')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 343.937230000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '4')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 404.409710000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '5')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 464.882190000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '6')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 362.834880000000000000
        Width = 718.110700000000000000
        object SysMemo1: TfrxSysMemoView
          Left = 619.842920000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[PAGE#]')
        end
      end
    end
  end
  object frxDBDataset6: TfrxDBDataset
    UserName = 'frxDBDataset3'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DateHodka=DateHodka'
      'CarName=CarName'
      'DriverName=DriverName'
      'PlanDistanceKM=PlanDistanceKM'
      'DistanceKM=DistanceKM'
      'Raznica=Raznica')
    DataSet = quSverka
    Left = 416
    Top = 288
  end
  object spReportNaklRinHodka: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ReportNaklRinHodka'
    Left = 88
    Top = 416
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Mode'
        ParamType = ptInput
      end>
  end
  object spReportHodkaM: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ReportHodkaM'
    Left = 272
    Top = 416
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@Where'
        ParamType = ptInput
      end>
  end
  object spSalarySotrud: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SalarySotrud'
    Left = 448
    Top = 416
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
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
        DataType = ftInteger
        Name = '@Mode'
        ParamType = ptInput
      end>
  end
end
