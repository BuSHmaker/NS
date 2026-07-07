object fmZajavaNaPerevezennja: TfmZajavaNaPerevezennja
  Left = 203
  Top = 110
  Width = 696
  Height = 480
  Caption = 'fmZajavaNaPerevezennja'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object spPrintRequest: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.PrintRequest'
    Left = 168
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@HodkaS'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spPrintRequestPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spPrintRequestPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spPrintRequestAddressOut: TStringField
      FieldName = 'AddressOut'
      FixedChar = True
      Size = 50
    end
    object spPrintRequestNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 100
    end
    object spPrintRequestAddressPost: TStringField
      FieldName = 'AddressPost'
      FixedChar = True
      Size = 100
    end
    object spPrintRequestNomNakl: TStringField
      FieldName = 'NomNakl'
      FixedChar = True
      Size = 100
    end
    object spPrintRequestWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object spPrintRequestSummaOut: TBCDField
      FieldName = 'SummaOut'
      Precision = 18
      Size = 2
    end
    object spPrintRequestDistance: TBCDField
      FieldName = 'Distance'
      Precision = 18
      Size = 3
    end
    object spPrintRequestExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object spPrintRequestNameVidTovar: TStringField
      FieldName = 'NameVidTovar'
      FixedChar = True
      Size = 100
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39187.990874016200000000
    ReportOptions.LastChange = 39188.021310219900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 168
    Top = 184
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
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
      object ReportTitle1: TfrxReportTitle
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 11.338590000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 230.551330000000000000
        Top = 128.504020000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBDataset1."PointNo"'
        object Memo2: TfrxMemoView
          Left = 234.330860000000000000
          Top = 3.779529999999994000
          Width = 536.693260000000000000
          Height = 49.133890000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1115#1056#8217' '#1042#171#1056#1113#1056#1115#1056#1114#1056#1119#1056#1106#1056#1116#1056#8224#1056#1031' '#1056#1116#1056#1038' '#1056#8250#1056#1115#1056#8220#1056#8224#1056#1038#1056#1118#1056#8224#1056#1113#1056#1106#1042#187
            #1056#8212#1056#1106#1056#1031#1056#8217#1056#1113#1056#1106
            
              #1056#1116#1056#176' '#1056#1111#1056#181#1057#1026#1056#181#1056#1030#1056#181#1056#183#1056#181#1056#1029#1056#1029#1057#1039' '#1056#1030#1056#176#1056#1029#1057#8218#1056#176#1056#182#1057#8211#1056#1030' '#1056#176#1056#1030#1057#8218#1056#1109#1057#8218#1057#1026#1056#176#1056#1029#1057#1027#1056 +
              #1111#1056#1109#1057#1026#1057#8218#1056#1109#1056#1112
            '')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Top = 83.149660000000010000
          Width = 306.141930000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '('#1056#8221#1056#1109#1056#1110#1056#1109#1056#1030#1057#8211#1057#1026' '#1074#8222#8211' '#1056#1030#1057#8211#1056#1169' '#1042#171'____'#1042#187' ________200___'#1056#1110'.)')
        end
        object Memo4: TfrxMemoView
          Top = 105.826840000000000000
          Width = 555.590910000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1029#1056#176' '#1056#1111#1056#181#1057#1026#1057#8211#1056#1109#1056#1169' ________________')
        end
        object Memo5: TfrxMemoView
          Top = 128.504020000000000000
          Width = 771.024120000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1111#1057#1026#1056#1105#1056#181#1056#1112' '#1056#1110#1057#1026#1057#1107#1056#183#1056#176' '#1056#1111#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1057#1027#1057#1039' '#1056#1030' '#1056#1111#1057#1107#1056#1029#1056#1108#1057#8218#1056#176#1057#8230 +
              ' '#1057#1026#1056#176#1056#183#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#1105' '#1057#1027' 7.00 '#1057#8225'. '#1056#1169#1056#1109' 18.00 '#1057#8225'.')
        end
        object Memo6: TfrxMemoView
          Top = 151.181200000000000000
          Width = 551.811380000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1115#1057#8218#1056#1030#1056#181#1057#8218#1057#1027#1057#8218#1056#1030#1056#181#1056#1029#1056#1029#1057#8249#1056#8470' '#1056#183#1056#176' '#1056#1110#1057#1026#1056#176#1057#8222#1056#1105#1056#1108' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8225#1056#1105' '#1056#176#1056#1030#1057#8218 +
              #1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1056#181#1056#8470'  _____________('#1056#187#1056#1109#1056#1110#1056#1105#1057#1027#1057#8218')')
        end
        object Memo7: TfrxMemoView
          Top = 60.472479999999990000
          Width = 737.008350000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8221#1056#187#1057#1039' [frxDBDataset1."PointName"]')
        end
        object Memo19: TfrxMemoView
          Top = 173.858380000000000000
          Width = 34.015770000000010000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'\'#1056#1111)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 34.015770000000010000
          Top = 173.858380000000000000
          Width = 170.078850000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1056#176#1056#1169#1057#1026#1056#181#1057#1027#1056#176#1057#8218#1056#176'-'#1056#1111#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1039)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 204.094620000000000000
          Top = 173.858380000000000000
          Width = 154.960730000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1056#1110#1057#1026#1057#1107#1056#183#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 359.055350000000000000
          Top = 173.858380000000000000
          Width = 143.622140000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027' '#1056#1111#1056#1109#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 502.677490000000000000
          Top = 173.858380000000000000
          Width = 143.622140000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027' '#1057#1026#1056#176#1056#183#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 646.299630000000000000
          Top = 173.858380000000000000
          Width = 60.472480000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 706.772110000000000000
          Top = 173.858380000000000000
          Width = 45.354360000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027','#1056#1108#1056#1110)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 752.126470000000000000
          Top = 173.858380000000000000
          Width = 64.252010000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176' '#1056#1111#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1056#8470','#1056#1110#1057#1026#1056#1029' ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Left = 816.378480000000000000
          Top = 173.858380000000000000
          Width = 56.692950000000010000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#1027#1057#8218#1056#1109#1057#1039'- '#1056#1029#1056#1105#1056#181', '#1056#1108#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 873.071430000000000000
          Top = 173.858380000000000000
          Width = 105.826840000000000000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 978.898270000000000000
          Top = 173.858380000000000000
          Width = 68.031540000000010000
          Height = 56.692950000000010000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1111#1056#1109#1057#1027#1056#1109#1056#177'  '#1056#1111#1056#1109#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#1105' '#1056#1105' '#1057#1026#1056#176#1056#183#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 389.291590000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBDataset1'
        RowCount = 0
        Stretched = True
        object Memo8: TfrxMemoView
          Width = 34.015770000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 34.015770000000010000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'NamePost'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."NamePost"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 204.094620000000000000
          Width = 154.960730000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'NameVidTovar'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."NameVidTovar"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 359.055350000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'AddressOut'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."AddressOut"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 502.677490000000000000
          Width = 143.622140000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'AddressPost'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."AddressPost"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 646.299630000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'NomNakl'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBDataset1."NomNakl"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 706.772110000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Weight'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."Weight"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 752.126470000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'SummaOut'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1."SummaOut"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 816.378480000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Distance'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."Distance"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 873.071430000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'ExpeditorName'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBDataset1'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1."ExpeditorName"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 978.898270000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#176#1056#1030#1057#8218#1056#1109#1056#1111#1056#1109#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1056#176)
          ParentFont = False
        end
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = True
    DataSet = spPrintRequest
    Left = 168
    Top = 120
  end
end
