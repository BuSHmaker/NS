object fmOtchets: TfmOtchets
  Left = 7
  Top = 6
  Width = 784
  Height = 559
  Caption = 'fmOtchets'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object dsAsk: TDataSource
    DataSet = quAsk
    Left = 32
    Top = 72
  end
  object frxDBAsk: TfrxDBDataset
    UserName = 'frxDBAsk'
    CloseDataSource = False
    DataSource = dsAsk
    Left = 32
    Top = 128
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.522084687500000000
    ReportOptions.LastChange = 38847.739023703710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 32
    Top = 184
    Datasets = <
      item
        DataSet = fmPrintAct.frxDBActTovarD
        DataSetName = 'frxDBActTovarD'
      end
      item
        DataSet = fmPrintAct.frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end
      item
        DataSet = fmPrintAct.frxDBActTovarM
        DataSetName = 'frxDBActTovarM'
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
        Height = 124.724490000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Top = 3.779530000000001000
          Width = 366.614410000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBSelfPost."NameLong"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 529.134200000000000000
          Top = 3.779530000000001000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1032#1056#1118#1056#8217#1056#8226#1056#160#1056#8211#1056#8221#1056#1106#1056#174)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 468.661720000000000000
          Top = 26.456710000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1026#1056#181#1056#1108#1057#8218#1056#1109#1057#1026' [frxDBSelfPost."NameLong"]')
        end
        object Memo4: TfrxMemoView
          Left = 472.441250000000000000
          Top = 68.031540000000010000
          Width = 241.889920000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBSelfPost."Director"]')
        end
        object Memo5: TfrxMemoView
          Left = 3.779530000000000000
          Top = 49.133890000000010000
          Width = 453.543600000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              '[frxDBActTovarM."Tip"] '#1074#8222#8211' [frxDBActTovarM."Nom"] '#1056#1109#1057#8218' [frxDBAct' +
              'TovarM."DateAct"]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 3.779530000000000000
          Top = 98.267780000000000000
          Width = 710.551640000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1115#1057#1027#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181':  [frxDBActTovarM."Spravka"]')
        end
        object Memo35: TfrxMemoView
          Left = 15.118120000000000000
          Top = 26.456710000000000000
          Width = 366.614410000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBSelfPost."OKPO"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 41.574830000000000000
        Top = 166.299320000000000000
        Width = 718.110700000000000000
        object Memo7: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779529999999994000
          Width = 30.236240000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 34.015770000000000000
          Top = 3.779529999999994000
          Width = 302.362400000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 336.378170000000000000
          Top = 3.779529999999994000
          Width = 64.252010000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169'. '#1056#152#1056#183#1056#1112'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 400.630180000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 476.220780000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 551.811380000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176' '#1057#1027' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 627.401980000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 268.346630000000000000
        Width = 718.110700000000000000
        DataSetName = 'frxDBActTovarD'
        RowCount = 0
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Width = 30.236240000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 105.826840000000000000
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBActTovarD."NameTovar"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 336.378170000000000000
          Width = 64.252010000000000000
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
            '[frxDBActTovarD."EdIzm"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 400.630180000000000000
          Width = 75.590600000000000000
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
            '[frxDBActTovarD."Kol"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 476.220780000000000000
          Width = 75.590600000000000000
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
            '[frxDBActTovarD."PriceInWithoutNDS"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 551.811380000000000000
          Width = 75.590600000000000000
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
            '[frxDBActTovarD."PriceIn"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 627.401980000000000000
          Width = 75.590600000000000000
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
            '[<frxDBActTovarD."PriceInWithoutNDS">*<frxDBActTovarD."Kol">]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 34.015770000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBActTovarD."VidName"]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 230.551330000000000000
        Top = 347.716760000000000000
        Width = 718.110700000000000000
        object Memo22: TfrxMemoView
          Left = 449.764070000000000000
          Top = 7.559059999999988000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#177#1056#181#1056#183' '#1056#1116#1056#8221#1056#1038':')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 449.764070000000000000
          Top = 30.236240000000010000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1116#1056#8221#1056#1038':')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 449.764070000000000000
          Top = 52.913419999999970000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1057#1027' '#1056#1116#1056#8221#1056#1038':')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 582.047620000000000000
          Top = 7.559059999999988000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBActTovarD."Kol">*<frxDBActTovarD."PriceInWithoutNDS">' +
              ',MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 582.047620000000000000
          Top = 30.236240000000010000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[<SUM(<frxDBActTovarD."Kol">*<frxDBActTovarD."PriceIn">,MasterDa' +
              'ta1)> - <SUM(<frxDBActTovarD."Kol">*<frxDBActTovarD."PriceInWith' +
              'outNDS">,MasterData1)>]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 582.047620000000000000
          Top = 52.913419999999970000
          Width = 120.944960000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBActTovarD."Kol">*<frxDBActTovarD."PriceIn">,MasterDat' +
              'a1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 11.338590000000000000
          Top = 56.692950000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#181#1056#1169#1056#181#1056#1029#1056#1105#1057#8224':')
        end
        object Memo29: TfrxMemoView
          Left = 11.338590000000000000
          Top = 83.149659999999970000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107': ')
        end
        object Memo30: TfrxMemoView
          Left = 124.724490000000000000
          Top = 56.692950000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[KolString]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 124.724490000000000000
          Top = 83.149659999999970000
          Width = 502.677490000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8 = (
            '[SummaString]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 15.118120000000000000
          Top = 132.283550000000000000
          Width = 298.582870000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#181#1056#1169#1057#1027#1056#181#1056#1169#1056#176#1057#8218#1056#181#1056#187#1057#1034' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105':__________________')
        end
        object Memo33: TfrxMemoView
          Left = 449.764070000000000000
          Top = 132.283550000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#167#1056#187#1056#181#1056#1029#1057#8249' '#1056#1108#1056#1109#1056#1112#1056#1105#1057#1027#1057#1027#1056#1105#1056#1105':__________________')
        end
        object Memo34: TfrxMemoView
          Left = 563.149970000000000000
          Top = 173.858380000000000000
          Width = 124.724490000000000000
          Height = 26.456710000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
      end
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
    ReportOptions.CreateDate = 38729.418039826400000000
    ReportOptions.LastChange = 38729.469775034690000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 120
    Top = 176
    Datasets = <
      item
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
      end
      item
        DataSet = fmEditDolgTara.frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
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
        '22,67718')
      object ReportTitle1: TfrxReportTitle
        Height = 230.551330000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 264.567100000000000000
          Top = -0.000000000000001273
          Width = 238.110390000000000000
          Height = 52.913420000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1108#1057#8218
            #1057#1027#1056#1030#1056#181#1057#1026#1056#1108#1056#1105' '#1056#1030#1056#183#1056#176#1056#1105#1056#1112#1056#1029#1057#8249#1057#8230' '#1057#1026#1056#176#1057#1027#1057#8225#1056#181#1057#8218#1056#1109#1056#1030
            #1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 578.268090000000000000
          Top = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[CurDate] '#1056#1110'.')
        end
        object Memo3: TfrxMemoView
          Left = 22.677180000000000000
          Top = 75.590600000000000000
          Width = 680.315400000000000000
          Height = 64.252010000000000000
          Memo.UTF8 = (
            
              '         '#1056#1114#1057#8249' '#1056#1029#1056#1105#1056#182#1056#181' '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1056#176#1056#1030#1057#8364#1056#1105#1056#181#1057#1027#1057#1039' '#1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218 +
              #1056#181#1057#1026' [FirmName], '#1057#1027' '#1056#1109#1056#1169#1056#1029#1056#1109#1056#8470' '#1057#1027#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1057#8249
            #1056#177#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026' [PostName] '#1057#1027' '#1056#1169#1057#1026#1057#1107#1056#1110#1056#1109#1056#8470' '#1057#1027#1057#8218#1056#1109#1057#1026#1056#1109#1056#1029#1057#8249', '
            
              #1057#1027#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1105#1056#187#1056#1105' '#1056#1029#1056#176#1057#1027#1057#8218#1056#1109#1057#1039#1057#8240#1056#1105#1056#8470' '#1056#176#1056#1108#1057#8218' '#1056#1030' '#1057#8218#1056#1109#1056#1112', '#1057#8225#1057#8218#1056#1109' '#1057 +
              #1027#1056#1030#1056#181#1057#1026#1056#1108#1056#1109#1056#8470' '#1056#1030#1056#183#1056#176#1056#1105#1056#1112#1056#1029#1057#8249#1057#8230' '#1057#1026#1056#176#1057#1027#1057#8225#1056#181#1057#8218#1056#1109#1056#1030' '#1056#1111#1056#1109' '#1057#1027#1056#1109#1057#1027#1057#8218#1056#1109#1057 +
              #1039#1056#1029#1056#1105#1057#1035' '
            #1056#1029#1056#176' [DateRes] '#1056#1110'., '#1057#1107#1057#1027#1057#8218#1056#176#1056#1029#1056#1109#1056#1030#1056#187#1056#181#1056#1029#1056#1109' '#1057#1027#1056#187#1056#181#1056#1169#1057#1107#1057#1035#1057#8240#1056#181#1056#181':')
        end
        object Memo4: TfrxMemoView
          Left = 22.677180000000000000
          Top = 139.842610000000000000
          Width = 317.480520000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1056#1169#1056#181#1057#1026#1056#182#1056#176#1056#1029#1056#1105#1056#181' '#1056#183#1056#176#1056#1111#1056#1105#1057#1027#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 521.575140000000000000
          Top = 139.842610000000000000
          Width = 181.417440000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[PostName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 340.157700000000000000
          Top = 139.842610000000000000
          Width = 181.417440000000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 22.677180000000000000
          Top = 173.858380000000000000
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
            #1074#8222#8211' '#1056#1169#1056#1109#1056#1108'-'#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 86.929190000000000000
          Top = 173.858380000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 151.181200000000000000
          Top = 173.858380000000000000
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
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 340.157700000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 430.866420000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 521.575140000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#181#1056#177#1056#181#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 612.283860000000000000
          Top = 173.858380000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1057#1026#1056#181#1056#1169#1056#1105#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 22.677180000000000000
          Top = 192.756030000000000000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 170.078850000000000000
          Top = 192.756030000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DatePrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 340.157700000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DebetPrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 430.866420000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[KreditPrev]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 521.575140000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 612.283860000000000000
          Top = 192.756030000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 22.677180000000000000
          Top = 211.653680000000000000
          Width = 192.756030000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1116#1056#176#1057#8225#1056#176#1056#187#1057#1034#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181':')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 14.897650000000000000
        Top = 309.921460000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
        RowCount = 0
        object Memo21: TfrxMemoView
          Left = 22.677180000000000000
          Top = 0.000000000000024591
          Width = 317.480520000000000000
          Height = 14.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 340.157700000000000000
          Top = 0.000000000000024591
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
            '[frxDBDolgTaraPost."KolInSaldo"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 430.866420000000000000
          Top = 0.000000000000024591
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
            
              '[IIF(<frxDBDolgTaraPost."KolInSaldo">>0,0,0-<frxDBDolgTaraPost."' +
              'KolInSaldo">)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 521.575140000000000000
          Top = 0.000000000000024591
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 612.283860000000000000
          Top = 0.000000000000024591
          Width = 90.708720000000000000
          Height = 14.897650000000000000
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
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 347.716760000000000000
        Width = 718.110700000000000000
        Condition = 
          '100000*<frDBDolgTaraPostForAct."TipDoc">+<frDBDolgTaraPostForAct' +
          '."Num">'
        object Memo26: TfrxMemoView
          Left = 22.677180000000000000
          Top = 0.000000000000022038
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Num"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 86.929190000000000000
          Top = 0.000000000000022038
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."DateNakl"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 151.181200000000000000
          Top = 0.000000000000022038
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."Address"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 340.157700000000000000
          Top = 0.000000000000022038
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumDebet"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 430.866420000000000000
          Top = 0.000000000000022038
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."SumKredit"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 521.575140000000000000
          Top = 0.000000000000022038
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 612.283860000000000000
          Top = 0.000000000000022038
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 12.897650000000000000
        Top = 389.291590000000000000
        Width = 718.110700000000000000
        DataSet = fmEditDolgTara.frDBDolgTaraPostForAct
        DataSetName = 'frDBDolgTaraPostForAct'
        RowCount = 0
        object Memo33: TfrxMemoView
          Left = 22.677180000000000000
          Top = -0.000000000000014849
          Width = 317.480520000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 340.157700000000000000
          Top = -0.000000000000014849
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolDebet"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 430.866420000000000000
          Top = -0.000000000000014849
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBDolgTaraPostForAct."KolKredit"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 521.575140000000000000
          Top = -0.000000000000014849
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo37: TfrxMemoView
          Left = 612.283860000000000000
          Top = -0.000000000000014849
          Width = 90.708720000000000000
          Height = 12.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 423.307360000000000000
        Width = 718.110700000000000000
      end
      object Footer1: TfrxFooter
        Height = 18.897650000000000000
        Top = 445.984540000000000000
        Width = 718.110700000000000000
        object Memo38: TfrxMemoView
          Left = 22.677180000000000000
          Top = -0.000000000000018680
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1056#181#1057#8225#1056#1029#1056#1109#1056#181' '#1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181':')
          ParentFont = False
        end
      end
      object MasterData3: TfrxMasterData
        Height = 18.897650000000000000
        Top = 487.559370000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
        RowCount = 0
        object Memo39: TfrxMemoView
          Left = 22.677180000000000000
          Top = 0.000000000000001249
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."NameTara"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo40: TfrxMemoView
          Left = 340.157700000000000000
          Top = 0.000000000000001249
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolDolg"> > 0,<frxDBDolgTaraPost."KolDo' +
              'lg">,0)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 430.866420000000000000
          Top = 0.000000000000001249
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[IIF(<frxDBDolgTaraPost."KolDolg"> >0,0,0-<frxDBDolgTaraPost."Ko' +
              'lDolg">)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 521.575140000000000000
          Top = 0.000000000000001249
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
        object Memo43: TfrxMemoView
          Left = 612.283860000000000000
          Top = 0.000000000000001249
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
      object ReportSummary1: TfrxReportSummary
        Height = 381.732530000000000000
        Top = 566.929500000000000000
        Width = 718.110700000000000000
        object Memo44: TfrxMemoView
          Left = 22.677180000000000000
          Top = -0.000000000000038192
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1109#1056#177#1056#1109#1057#1026#1056#1109#1057#8218#1057#8249':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 340.157700000000000000
          Top = -0.000000000000038192
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumRas]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 430.866420000000000000
          Top = -0.000000000000038192
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumPrih]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 521.575140000000000000
          Top = -0.000000000000038192
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
        object Memo48: TfrxMemoView
          Left = 612.283860000000000000
          Top = -0.000000000000038192
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
        object Memo49: TfrxMemoView
          Left = 22.677180000000000000
          Top = 18.897649999999960000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1056#1029#1056#176' ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 340.157700000000000000
          Top = 18.897649999999960000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[DebetRes]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 430.866420000000000000
          Top = 18.897649999999960000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KreditRes]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 521.575140000000000000
          Top = 18.897649999999960000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
        object Memo53: TfrxMemoView
          Left = 612.283860000000000000
          Top = 18.897649999999960000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
        object Memo54: TfrxMemoView
          Left = 181.417440000000000000
          Top = 18.897649999999960000
          Width = 158.740260000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[DateRes]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 22.677180000000000000
          Top = 37.795299999999960000
          Width = 680.315400000000000000
          Height = 34.015770000000000000
          Memo.UTF8 = (
            
              '        '#1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' [FirmName] '#1056#1111#1056#1109' '#1057#1027#1056#1109'c'#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1057#1035' '#1056#1029#1056#176 +
              '  [DateRes] '#1056#1110'.'
            #1056#1169#1056#1109#1056#187#1056#1110' [FirmName1] '#1056#1111#1056#181#1057#1026#1056#181#1056#1169' [FirmName2] '#1057#1027#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#187#1057#1039#1056#181#1057#8218)
        end
        object Memo56: TfrxMemoView
          Left = 22.677180000000000000
          Top = 71.811069999999940000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            '[StringSumma]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 22.677180000000000000
          Top = 94.488249999999950000
          Width = 680.315400000000000000
          Height = 86.929190000000000000
          Frame.Typ = [ftBottom]
          Memo.UTF8 = (
            
              '        '#1056#1119#1056#1109' '#1056#1169#1056#176#1056#1029#1056#1029#1057#8249#1056#1112' [PostName] '#1056#1111#1056#1109' '#1057#1027#1056#1109'c'#1057#8218#1056#1109#1057#1039#1056#1029#1056#1105#1057#1035' '#1056#1029#1056#176 +
              '  [DateRes] '#1056#1110'.'
            ' '
            
              '________________________________________________________________' +
              '___________________________'
            '  '
            
              '________________________________________________________________' +
              '___________________________')
        end
        object Memo58: TfrxMemoView
          Left = 22.677180000000000000
          Top = 181.417440000000000000
          Width = 680.315400000000000000
          Height = 52.913420000000000000
          Memo.UTF8 = (
            
              '        '#1056#8217#1057#8218#1056#1109#1057#1026#1056#1109#1056#8470' '#1057#1036#1056#1108#1056#183#1056#181#1056#1112#1056#1111#1056#187#1057#1039#1057#1026' '#1056#176#1056#1108#1057#8218#1056#176', '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1056#176 +
              #1056#1029#1056#1029#1057#8249#1056#8470' '#1056#1105' '#1057#1027#1056#1108#1057#1026#1056#181#1056#1111#1056#187#1056#181#1056#1029#1056#1029#1057#8249#1056#8470' '#1056#8217#1056#176#1057#8364#1056#181#1056#8470' '#1056#1111#1056#181#1057#8225#1056#176#1057#8218#1057#1034#1057#1035', '#1056#1111 +
              #1057#1026#1056#1109#1057#1027#1056#1105#1056#1112' '#1056#1030' [Srok]-'#1056#1169#1056#1029#1056#181#1056#1030#1056#1029#1057#8249#1056#8470' '#1057#1027#1057#1026#1056#1109#1056#1108' '
            
              #1056#1030#1056#181#1057#1026#1056#1029#1057#1107#1057#8218#1057#1034' '#1056#1030' '#1056#1029#1056#176#1057#8364' '#1056#176#1056#1169#1057#1026#1056#181#1057#1027'. '#1056#1119#1056#1109' '#1056#1105#1057#1027#1057#8218#1056#181#1057#8225#1056#181#1056#1029#1056#1105#1056#1105' [La' +
              'stSrok] '#1056#1169#1056#1029#1056#181#1056#8470' '#1057#1027#1056#1109' '#1056#1169#1056#1029#1057#1039' '#1056#1111#1056#1109#1056#187#1057#1107#1057#8225#1056#181#1056#1029#1056#1105#1057#1039' '#1056#176#1056#1108#1057#8218#1056#176' '#1056#1111#1057#1026#1056#181#1057 +
              #8218#1056#181#1056#1029#1056#183#1056#1105#1056#1105' '#1056#1029#1056#181' '#1056#1111#1057#1026#1056#1105#1056#1029#1056#1105#1056#1112#1056#176#1057#1035#1057#8218#1057#1027#1057#1039' '#1056#1105
            #1057#1027#1056#176#1056#187#1057#1034#1056#1169#1056#1109' '#1057#1027#1057#8225#1056#1105#1057#8218#1056#176#1056#181#1057#8218#1057#1027#1057#1039' '#1056#1111#1056#1109#1056#1169#1057#8218#1056#1030#1056#181#1057#1026#1056#182#1056#1169#1056#181#1056#1029#1056#1029#1057#8249#1056#1112'.')
        end
        object Memo59: TfrxMemoView
          Left = 22.677180000000000000
          Top = 238.110390000000000000
          Width = 325.039580000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[FirmName]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 393.071120000000000000
          Top = 238.110390000000000000
          Width = 313.700990000000000000
          Height = 60.472480000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[PostName]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 11.338590000000000000
          Top = 302.362399999999900000
          Width = 347.716760000000000000
          Height = 79.370130000000000000
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1026#1056#181#1056#1108#1057#8218#1056#1109#1057#1026' _______________/[DirFirmName]/'
            ' '
            #1056#8216#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026'_______________/[BuhFirmName]/'
            ' '
            '                                     '#1056#1114#1056#1119)
        end
        object Memo62: TfrxMemoView
          Left = 362.834880000000000000
          Top = 302.362399999999900000
          Width = 347.716760000000000000
          Height = 79.370130000000000000
          Memo.UTF8 = (
            #1056#8221#1056#1105#1057#1026#1056#181#1056#1108#1057#8218#1056#1109#1057#1026' ____________________/_________________/'
            ' '
            #1056#8216#1057#1107#1057#8230#1056#1110#1056#176#1056#187#1057#8218#1056#181#1057#1026'____________________/_________________/'
            ' '
            '                                     '#1056#1114#1056#1119)
        end
      end
    end
  end
  object spSaleCompanyTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SaleCompanyTovar'
    Left = 208
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Companyes'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.2004'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.2004'
      end
      item
        DataType = ftString
        Name = '@Vidnakl'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftMemo
        Name = '@Sotruds'
        ParamType = ptInput
      end>
    object spSaleCompanyTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object spSaleCompanyTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 2
    end
    object spSaleCompanyTovarSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object spSaleCompanyTovarLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
    object spSaleCompanyTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spSaleCompanyTovarKolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 32
      Size = 14
    end
    object spSaleCompanyTovarSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 32
      Size = 7
    end
    object spSaleCompanyTovarWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 14
    end
  end
  object dsSaleCompanyTovar: TDataSource
    DataSet = spSaleCompanyTovar
    Left = 208
    Top = 64
  end
  object frxDBSaleCompanyTovar: TfrxDBDataset
    UserName = 'frxDBSaleCompanyTovar'
    CloseDataSource = False
    DataSource = dsSaleCompanyTovar
    Left = 208
    Top = 112
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.498155289400000000
    ReportOptions.LastChange = 42922.675098206020000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport4GetValue
    Left = 208
    Top = 160
    Datasets = <
      item
        DataSet = frxDBSaleCompanyTovar
        DataSetName = 'frxDBSaleCompanyTovar'
      end
      item
        DataSet = frxDBCompany
        DataSetName = 'frxDBCompany'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 22.677180000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 22.677180000000000000
          Width = 411.968770000000000000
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
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 102.047310000000000000
        Width = 755.906000000000000000
        DataSet = fmOtchets2.frxDBCompany
        DataSetName = 'frxDBCompany'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 11.338590000000000000
          Width = 351.496290000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBCompany."CompanyName"]')
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object ReportTitle2: TfrxReportTitle
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Width = 332.598640000000000000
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
          Left = 340.157700000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 415.748300000000000000
          Width = 86.929190000000000000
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
        object Memo7: TfrxMemoView
          Left = 502.677490000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1031#1057#8240#1056#1105#1056#1108#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 578.268090000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 653.858690000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027', '#1056#1108#1056#1110)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 98.267780000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBSaleCompanyTovar."CompanyName"'
        object Memo9: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779529999999994000
          Width = 733.228820000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBSaleCompanyTovar."CompanyName"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 755.906000000000000000
        DataSet = frxDBSaleCompanyTovar
        DataSetName = 'frxDBSaleCompanyTovar'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 7.559060000000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSaleCompanyTovar."NameTovar"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 340.157700000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCompanyTovar."Kol"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 415.748300000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCompanyTovar."Summa"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 502.677490000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCompanyTovar."KolPak"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 578.268090000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCompanyTovar."Liters"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 653.858690000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DataField = 'Weight'
          DataSet = frxDBSaleCompanyTovar
          DataSetName = 'frxDBSaleCompanyTovar'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSaleCompanyTovar."Weight"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 755.906000000000000000
        object Memo16: TfrxMemoView
          Left = 7.559060000000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 340.157700000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Kol">,MasterData2)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 415.748300000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Summa">,MasterData2)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 502.677490000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."KolPak">,MasterData2)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 578.268090000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Liters">,MasterData2)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 653.858690000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Weight">,MasterData2)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 264.567100000000000000
        Width = 755.906000000000000000
        object Memo22: TfrxMemoView
          Left = 7.559060000000000000
          Width = 332.598640000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 340.157700000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Kol">,MasterData2)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 415.748300000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Summa">,MasterData2)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 502.677490000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."KolPak">,MasterData2)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 578.268090000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Liters">,MasterData2)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 653.858690000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSaleCompanyTovar."Weight">,MasterData2)]')
          ParentFont = False
        end
      end
    end
  end
  object dsSaleCompany10: TDataSource
    DataSet = spSaleCompany10
    Left = 328
    Top = 72
  end
  object frxDBSaleCompany10: TfrxDBDataset
    UserName = 'frxDBSaleCompany10'
    CloseDataSource = False
    DataSource = dsSaleCompany10
    Left = 328
    Top = 128
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.498155289400000000
    ReportOptions.LastChange = 42922.417980914360000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport5GetValue
    Left = 328
    Top = 184
    Datasets = <
      item
        DataSet = frxDBSaleCompany10
        DataSetName = 'frxDBSaleCompany10'
      end
      item
        DataSet = frxUDSSaleComp1
        DataSetName = 'frxUDSSaleComp1'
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
        '476,22078')
      object Header1: TfrxHeader
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 20.118120000000000000
          Width = 201.874150000000000000
          Height = 52.913420000000000000
          Memo.UTF8 = (
            '[RepTitle]')
        end
        object Memo2: TfrxMemoView
          Left = 18.897650000000000000
          Top = 52.913420000000000000
          Width = 204.094620000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 313.700990000000000000
          Top = 52.913420000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[CompanyName]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 313.700990000000000000
          Top = 71.811070000000000000
          Width = 80.180029285714410000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 393.881019290000000000
          Top = 71.811070000000000000
          Width = 82.339760710000000000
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
        object Memo7: TfrxMemoView
          Left = 525.354670000000000000
          Top = 52.913420000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 525.354670000000000000
          Top = 71.811070000000000000
          Width = 82.339760720000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 607.694430714286000000
          Top = 71.811070000000000000
          Width = 80.180029285714410000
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
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 132.283550000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBSaleCompany10
        DataSetName = 'frxDBSaleCompany10'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 18.897650000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSaleCompany10."SotrudName"]')
        end
        object Memo10: TfrxMemoView
          Left = 313.700990000000000000
          Width = 80.180029289999990000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellKol]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 393.881019290000000000
          Width = 82.339760709999990000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellSumma]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 525.354670000000100000
          Width = 82.339760720000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[RowKol]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 607.694430710000000000
          Width = 80.180029289999990000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[RowSumma]')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 18.897650000000000000
        Vertical = True
        Width = 204.094620000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 313.700990000000000000
        Vertical = True
        Width = 162.519790000000000000
        DataSet = frxUDSSaleComp1
        DataSetName = 'frxUDSSaleComp1'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 525.354670000000000000
        Vertical = True
        Width = 162.519790000000000000
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 211.653680000000000000
        Width = 1046.929810000000000000
        object Memo14: TfrxMemoView
          Left = 18.897650000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 313.700990000000000000
          Width = 80.180029289999990000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumKol]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 393.881019290000000000
          Width = 82.339760709999990000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumSumma]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 525.354670000000100000
          Width = 82.339760720000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSummaKol]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 607.694430710000000000
          Width = 80.180029289999990000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllSummaSumma]')
          ParentFont = False
        end
      end
    end
  end
  object spSaleCompany10: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SaleCompany10'
    Left = 328
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftMemo
        Name = '@Companyes'
        ParamType = ptInput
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
        Name = '@GroupSotruds'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
      end>
  end
  object frxUDSSaleComp1: TfrxUserDataSet
    UserName = 'frxUDSSaleComp1'
    OnCheckEOF = frxUDSSaleComp1CheckEOF
    OnFirst = frxUDSSaleComp1First
    OnNext = frxUDSSaleComp1Next
    Left = 328
    Top = 248
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 32
    Top = 288
  end
  object quMoves: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Moves.MoveNo,Moves.Kol,Moves.PriceOut,Tovar.NameTovar'
      'from Moves,Tovar'
      'where (Moves.NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Moves.TovarNo)'
      'order by Moves.MoveNo')
    Left = 416
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quMovesMoveNo: TSmallintField
      FieldName = 'MoveNo'
      Origin = 'BASE.Moves.MoveNo'
    end
    object quMovesKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Moves.Kol'
      Precision = 18
      Size = 3
    end
    object quMovesPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Moves.PriceOut'
      Precision = 18
      Size = 6
    end
    object quMovesNameTovar: TStringField
      FieldName = 'NameTovar'
      Origin = 'BASE.Tovar.NameTovar'
      FixedChar = True
      Size = 30
    end
  end
  object quNaklM: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Nom,SummaOut,DateNakl,s1.SkladName NameReceiver,s2.SkladN' +
        'ame NameSender,'
      '       NaklM.Spravka'
      'from NaklM,Sklads s1,Sklads s2'
      'where (NaklM.SkladNoReceiver=s1.SkladNo)  and'
      '      (NaklM.SkladNoSender=s2.SkladNo)    and'
      '      (NaklM.NaklNo=:NaklNo)'
      ' ')
    Left = 416
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklMNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklM.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklMSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'BASE.NaklM.SummaOut'
      Precision = 18
      Size = 2
    end
    object quNaklMDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklM.DateNakl'
    end
    object quNaklMNameReceiver: TStringField
      FieldName = 'NameReceiver'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quNaklMNameSender: TStringField
      FieldName = 'NameSender'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quNaklMSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.NaklM.Spravka'
      FixedChar = True
      Size = 100
    end
  end
  object dsMoves: TDataSource
    DataSet = quMoves
    Left = 416
    Top = 136
  end
  object frxReport6: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.497476215300000000
    ReportOptions.LastChange = 38749.631416215280000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 416
    Top = 248
    Datasets = <
      item
        DataSet = fmOtchets2.frxDBOtchetObolonNew
        DataSetName = 'frxDBOtchetObolonNew'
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
      object PageHeader1: TfrxPageHeader
        Height = 71.811070000000000000
        Top = 79.370130000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Top = 3.779529999999994000
          Width = 37.795300000000000000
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
        object Memo2: TfrxMemoView
          Left = 37.795300000000000000
          Top = 3.779529999999994000
          Width = 181.417440000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176' '#1056#1109#1057#1026#1056#1110#1056#176#1056#1029#1057#8211#1056#183#1056#176#1057#8224#1057#8211#1057#8212)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 219.212740000000000000
          Top = 3.779529999999994000
          Width = 226.771800000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027#1056#176'  '#1057#8222#1056#176#1056#1108#1057#8218#1056#1105#1057#8225#1056#1029#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 445.984540000000000000
          Top = 3.779529999999994000
          Width = 249.448980000000000000
          Height = 68.031540000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1056#8224#1056#8216' '#1056#1108#1056#181#1057#1026#1057#8211#1056#1030#1056#1029#1056#1105#1056#1108#1056#176', '#1056#1112#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026#1056#176', '#1056#1108#1056#1109#1056#1029#1057#8218#1056#176#1056#1108#1057#8218#1056#1029#1056 +
              #1105#1056#8470' '#1057#8218#1056#181#1056#187#1056#181#1057#8222#1056#1109#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 695.433520000000000000
          Top = 3.779529999999994000
          Width = 340.157700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#182' ('#1056#1169#1056#176#1056#187')')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 695.433520000000000000
          Top = 22.677180000000010000
          Width = 340.157700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NamePeriodCurr]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 695.433520000000000000
          Top = 41.574830000000010000
          Width = 79.370130000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#181#1056#1110' '#1056#1038#1056#1030#1057#8211#1057#8218#1056#187#1056#181' '
            '50 '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 774.803650000000000000
          Top = 41.574830000000010000
          Width = 90.708720000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#181#1056#1110' '#1056#1115#1056#1108#1057#1027#1056#176#1056#1112#1056#1105#1057#8218
            '30 '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 865.512370000000000000
          Top = 41.574830000000010000
          Width = 86.929190000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#181#1056#1110' '#1056#1119#1057#1026#1056#181#1056#1112#1057#8211#1057#1107#1056#1112
            ' 30 '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 952.441560000000000000
          Top = 41.574830000000010000
          Width = 83.149660000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#181#1056#1110' '#1056#177#1056#181#1056#187#1056#1109#1056#181' 30 '#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportTitle1: TfrxReportTitle
        Height = 37.795300000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 302.362400000000000000
        Width = 1046.929810000000000000
        DataSet = fmOtchets2.frxDBOtchetObolonNew
        DataSetName = 'frxDBOtchetObolonNew'
        RowCount = 0
        Stretched = True
        object Memo16: TfrxMemoView
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 37.795300000000000000
          Width = 181.417440000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."NameLong"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 219.212740000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."Address"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 445.984540000000000000
          Width = 249.448980000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."SotrudName"]'
            '[frxDBOtchetObolonNew."Phone"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 695.433520000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."KEG1"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 774.803650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."KEG2"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 865.512370000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."KEG3"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 952.441560000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."KEG4"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 472.441250000000000000
        Width = 1046.929810000000000000
        object Memo28: TfrxMemoView
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115':')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 695.433520000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG1">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 774.803650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG2">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 865.512370000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG3">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 952.441560000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG4">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 211.653680000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBOtchetObolonNew."GroupSotrudName"'
        object Memo7: TfrxMemoView
          Top = 3.779529999999994000
          Width = 1035.591220000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."GroupSotrudName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 257.008040000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBOtchetObolonNew."SotrudName"'
        object Memo12: TfrxMemoView
          Top = 3.779530000000022000
          Width = 1035.591220000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOtchetObolonNew."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 343.937230000000000000
        Width = 1046.929810000000000000
        object Memo13: TfrxMemoView
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#176#1056#1110#1056#181#1056#1029#1057#8218#1057#1107':')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 695.433520000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG1">,MasterData1)]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 774.803650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG2">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 865.512370000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG3">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 952.441560000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG4">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 389.291590000000000000
        Width = 1046.929810000000000000
        object Memo22: TfrxMemoView
          Width = 695.433520000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1110#1057#1026#1057#1107#1056#1111#1056#1111#1056#181':')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 695.433520000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG1">,MasterData1)]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 774.803650000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG2">,MasterData1)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 865.512370000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG3">,MasterData1)]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 952.441560000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBOtchetObolonNew."KEG4">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBMoves: TfrxDBDataset
    UserName = 'frxDBMoves'
    CloseDataSource = False
    DataSource = dsMoves
    Left = 416
    Top = 192
  end
  object spNotInVitrina: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.NotInVitrina'
    Left = 496
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end>
    object spNotInVitrinaNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object spNotInVitrinaKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object spNotInVitrinaMulyazh: TBooleanField
      FieldName = 'Mulyazh'
    end
  end
  object dsNotInVitrina: TDataSource
    DataSet = spNotInVitrina
    Left = 496
    Top = 88
  end
  object frxReport7: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.498155462960000000
    ReportOptions.LastChange = 38727.498155462960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 496
    Top = 200
    Datasets = <>
    Variables = <>
    Style = <>
  end
  object frxDBNotInVitrina: TfrxDBDataset
    UserName = 'frxDBNotInVitrina'
    CloseDataSource = False
    DataSource = dsNotInVitrina
    Left = 496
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
    ReportOptions.CreateDate = 38727.498155462960000000
    ReportOptions.LastChange = 38730.636696006940000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 624
    Top = 200
    Datasets = <
      item
        DataSet = frxDBSotrudKolPost
        DataSetName = 'frxDBSotrudKolPost'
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
          Left = 11.338590000000000000
          Width = 695.433520000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 34.015770000000010000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 313.700990000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 317.480520000000000000
          Width = 113.385900000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1057#8218#1056#1109#1057#1026#1056#1110#1056#1109#1056#1030#1057#8249#1057#8230' '#1057#8218#1056#1109#1057#8225#1056#181#1056#1108)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 200.315090000000000000
        Width = 718.110700000000000000
        DataSet = frxDBSotrudKolPost
        DataSetName = 'frxDBSotrudKolPost'
        RowCount = 0
        object Memo5: TfrxMemoView
          Left = 3.779530000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSotrudKolPost."SotrudName"]')
        end
        object Memo6: TfrxMemoView
          Left = 317.480520000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBSotrudKolPost."KolPoint"]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 158.740260000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBSotrudKolPost."GroupSotrudName"'
        object Memo4: TfrxMemoView
          Left = 3.779530000000000000
          Width = 427.086890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBSotrudKolPost."GroupSotrudName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 241.889920000000000000
        Width = 718.110700000000000000
        object Memo7: TfrxMemoView
          Left = 3.779530000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 317.480520000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSotrudKolPost."KolPoint">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 321.260050000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Width = 313.700990000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 317.480520000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBSotrudKolPost."KolPoint">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object spSotrudKolPost: TStoredProc
    DatabaseName = 'Base'
    Filtered = True
    OnFilterRecord = spSotrudKolPostFilterRecord
    StoredProcName = 'dbo.SotrudKolPost'
    Left = 616
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@Companyes'
        ParamType = ptInput
        Value = '(1,2)'
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
        Value = '01.01.01'
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
        Value = '01.01.01'
      end>
    object spSotrudKolPostSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object spSotrudKolPostSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spSotrudKolPostKolPoint: TIntegerField
      FieldName = 'KolPoint'
    end
    object spSotrudKolPostGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object spSotrudKolPostGroupNo: TSmallintField
      FieldName = 'GroupNo'
    end
  end
  object dsSotrudKolPost: TDataSource
    DataSet = spSotrudKolPost
    Left = 616
    Top = 88
  end
  object frxDBSotrudKolPost: TfrxDBDataset
    UserName = 'frxDBSotrudKolPost'
    CloseDataSource = False
    DataSource = dsSotrudKolPost
    Left = 616
    Top = 144
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CompanyName'
      'from Company'
      'where CompanyNo in %Companyes'
      'order by CompanyName'
      ' ')
    Macros = <
      item
        DataType = ftMemo
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 208
    Top = 216
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
  end
  object dsCompany: TDataSource
    DataSet = quCompany
    Left = 208
    Top = 272
  end
  object frxDBCompany: TfrxDBDataset
    UserName = 'frxDBCompany'
    CloseDataSource = False
    DataSource = dsCompany
    Left = 208
    Top = 328
  end
  object spSaleCompany20: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SaleCompany20'
    Left = 712
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@Companyes'
        ParamType = ptInput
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
        DataType = ftSmallint
        Name = '@KolDay'
        ParamType = ptInput
      end
      item
        DataType = ftMemo
        Name = '@GroupSotruds'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
      end>
  end
  object dsSaleCompany20: TDataSource
    DataSet = spSaleCompany20
    Left = 712
    Top = 88
  end
  object frxDBSaleCompany20: TfrxDBDataset
    UserName = 'frxDBSaleCompany20'
    CloseDataSource = False
    DataSource = dsSaleCompany20
    Left = 712
    Top = 144
  end
  object frxReport8: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.498155463000000000
    ReportOptions.LastChange = 42922.439442893520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport8GetValue
    Left = 712
    Top = 200
    Datasets = <
      item
        DataSet = frxDBCompany
        DataSetName = 'frxDBCompany'
      end
      item
        DataSet = frxDBSaleCompany20
        DataSetName = 'frxDBSaleCompany20'
      end
      item
        DataSet = frxUserDataset2
        DataSetName = 'frxUserDataset2'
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
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBCompany
        DataSetName = 'frxDBCompany'
        RowCount = 0
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBCompany."CompanyName"]')
        end
      end
    end
    object Page2: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object Header1: TfrxHeader
        Height = 64.252010000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo2: TfrxMemoView
          Left = 22.677180000000000000
          Top = 26.456710000000000000
          Width = 173.858380000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 222.992270000000000000
          Top = 26.456710000000000000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[HeadCell]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 222.992270000000000000
          Top = 45.354360000000000000
          Width = 73.700835000000100000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 296.693105000000000000
          Top = 45.354360000000000000
          Width = 88.818955000000000000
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
        object Memo6: TfrxMemoView
          Left = 415.748300000000000000
          Top = 26.456710000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 415.748300000000000000
          Top = 45.354360000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 491.338900000000000000
          Top = 45.354360000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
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
      object Header2: TfrxHeader
        Height = 718.110700000000000000
        Left = 22.677180000000000000
        Vertical = True
        Width = 173.858380000000000000
      end
      object MasterData2: TfrxMasterData
        Height = 718.110700000000000000
        Left = 222.992270000000000000
        Vertical = True
        Width = 162.519790000000000000
        DataSet = frxUserDataset2
        DataSetName = 'frxUserDataset2'
        RowCount = 0
      end
      object Footer1: TfrxFooter
        Height = 718.110700000000000000
        Left = 415.748300000000000000
        Vertical = True
        Width = 173.858380000000000000
      end
      object MasterData3: TfrxMasterData
        Height = 18.897650000000000000
        Top = 105.826840000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBSaleCompany20
        DataSetName = 'frxDBSaleCompany20'
        RowCount = 0
        Stretched = True
        object Memo9: TfrxMemoView
          Left = 22.677180000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBSaleCompany20."SotrudName"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 222.992270000000000000
          Width = 73.700835000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellKol]')
          ParentFont = False
          WordWrap = False
        end
        object Memo11: TfrxMemoView
          Left = 296.693105000000000000
          Width = 88.818955000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[CellSumma]')
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          Left = 415.748300000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumRowKol]')
          ParentFont = False
          WordWrap = False
        end
        object Memo13: TfrxMemoView
          Left = 491.338900000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumRowSumma]')
          ParentFont = False
          WordWrap = False
        end
      end
      object Footer2: TfrxFooter
        Height = 22.677180000000000000
        Top = 147.401670000000000000
        Width = 1046.929810000000000000
        object Memo14: TfrxMemoView
          Left = 22.677180000000000000
          Top = 3.779529999999994000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 222.992270000000000000
          Top = 3.779529999999994000
          Width = 73.700835000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumKol]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 296.693105000000000000
          Top = 3.779529999999994000
          Width = 88.818955000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumSumma]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 415.748300000000000000
          Top = 3.779529999999994000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumAllKol]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 491.338900000000000000
          Top = 3.779529999999994000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SumAllSumma]')
          ParentFont = False
        end
      end
    end
  end
  object frxUserDataset2: TfrxUserDataSet
    UserName = 'frxUserDataset2'
    OnCheckEOF = frxUserDataset2CheckEOF
    OnFirst = frxUserDataset2First
    OnNext = frxUserDataset2Next
    Left = 712
    Top = 256
  end
  object frxReport9: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.498191817100000000
    ReportOptions.LastChange = 38755.580863078710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport9GetValue
    Left = 376
    Top = 472
    Datasets = <
      item
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
      end
      item
        DataSet = frxDBPostSotrud
        DataSetName = 'frxDBPostSotrud'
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
          Left = 15.118120000000000000
          Width = 551.811380000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#8221#1056#1109#1056#187#1056#1110#1056#1105' '#1056#1111#1056#1109' '#1057#8218#1056#176#1057#1026#1056#181' [RepTitle]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPostSotrud
        DataSetName = 'frxDBPostSotrud'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 15.118120000000000000
          Width = 423.307360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPostSotrud."Name"]')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDolgTaraPost
        DataSetName = 'frxDBDolgTaraPost'
        RowCount = 0
        object Memo3: TfrxMemoView
          Left = 15.118120000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."NameTara"]')
        end
        object Memo4: TfrxMemoView
          Left = 279.685220000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."KolDolg"]')
        end
        object Memo5: TfrxMemoView
          Left = 359.055350000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDolgTaraPost."Price"]')
        end
        object Memo9: TfrxMemoView
          Left = 438.425480000000000000
          Width = 11.338590000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[mmm]')
        end
      end
      object Footer1: TfrxFooter
        Height = 18.897650000000000000
        Top = 185.196970000000000000
        Width = 718.110700000000000000
        object Memo6: TfrxMemoView
          Left = 15.118120000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object SysMemo1: TfrxSysMemoView
          Left = 279.685220000000000000
          Width = 158.740260000000000000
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
            
              '[SUM(<frxDBDolgTaraPost."KolDolg">*<frxDBDolgTaraPost."Price">,D' +
              'etailData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 264.567100000000000000
        Width = 718.110700000000000000
        object Memo7: TfrxMemoView
          Left = 15.118120000000000000
          Width = 264.567100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 279.685220000000000000
          Width = 158.740260000000000000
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
            '[SummaAll]')
          ParentFont = False
        end
      end
    end
  end
  object quNaklRNotBlock: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.Nom,NaklR.DateNakl,NaklR.Summa,Post.Name,HodkaM.Dat' +
        'eBegin,Cars.CarName'
      
        'from Post,NaklR left outer join HodkaD on HodkaD.NaklNo=NaklR.Na' +
        'klNo'
      
        '                       left outer join HodkaM on HodkaM.HodkaNo=' +
        'HodkaD.HodkaNo'
      
        '                     left outer join Cars on HodkaM.CarNo=Cars.C' +
        'arNo'
      'where NaklR.Locked=0 and'
      '      NaklR.PostNo=Post.PostNo'
      'order by DateNakl,Post.Name,Cars.CarName')
    Left = 608
    Top = 368
    object quNaklRNotBlockNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRNotBlockDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRNotBlockSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRNotBlockName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRNotBlockDateBegin: TDateTimeField
      FieldName = 'DateBegin'
    end
    object quNaklRNotBlockCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
  end
  object dsNaklRNotBlock: TDataSource
    DataSet = quNaklRNotBlock
    Left = 608
    Top = 424
  end
  object frDBNaklRNotBlock: TfrxDBDataset
    UserName = 'frDBNaklRNotBlock'
    CloseDataSource = False
    DataSource = dsNaklRNotBlock
    Left = 608
    Top = 472
  end
  object frxReport10: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.498256736110000000
    ReportOptions.LastChange = 38730.659067303240000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 680
    Top = 472
    Datasets = <
      item
        DataSet = frDBNaklRNotBlock
        DataSetName = 'frDBNaklRNotBlock'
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
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 117.165430000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1116#1056#181#1056#183#1056#176#1056#177#1056#187#1056#1109#1056#1108#1056#1105#1057#1026#1056#1109#1056#1030#1056#176#1056#1029#1056#1029#1057#8249#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181)
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 438.425480000000000000
          Width = 196.535560000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[DATE]  [TIME]')
          ParentFont = False
        end
      end
      object Memo1: TfrxMemoView
        Left = -377.953000000000000000
        Top = -192.756030000000000000
        Width = 287.244280000000000000
        Height = 18.897650000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Memo.UTF8 = (
          #1056#1116#1056#181#1056#183#1056#176#1056#177#1056#187#1056#1109#1056#1108#1056#1105#1057#1026#1056#1109#1056#1030#1056#176#1056#1029#1056#1029#1057#8249#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181)
        ParentFont = False
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 60.472480000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Left = 7.559060000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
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
        end
        object Memo5: TfrxMemoView
          Left = 64.252010000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 158.740260000000000000
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 389.291590000000000000
          Width = 94.488250000000000000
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
        object Memo8: TfrxMemoView
          Left = 483.779840000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 139.842610000000000000
        Width = 718.110700000000000000
        DataSet = frDBNaklRNotBlock
        DataSetName = 'frDBNaklRNotBlock'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 7.559060000000000000
          Width = 56.692950000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBNaklRNotBlock."Nom"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 64.252010000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBNaklRNotBlock."DateNakl"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 158.740260000000000000
          Width = 230.551330000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBNaklRNotBlock."Name"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 389.291590000000000000
          Width = 94.488250000000000000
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
            '[frDBNaklRNotBlock."Summa"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 483.779840000000000000
          Width = 173.858380000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBNaklRNotBlock."CarName"]')
          ParentFont = False
        end
      end
    end
  end
  object spDolgTaraPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgTaraPost'
    Left = 448
    Top = 360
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
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
      end>
    object spDolgTaraPostKolDolg: TBCDField
      FieldName = 'KolDolg'
      Precision = 32
      Size = 3
    end
    object spDolgTaraPostPrice: TBCDField
      FieldName = 'Price'
      Precision = 10
      Size = 3
    end
    object spDolgTaraPostNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object dsDolgTaraPost: TDataSource
    DataSet = spDolgTaraPost
    Left = 448
    Top = 416
  end
  object frxDBDolgTaraPost: TfrxDBDataset
    UserName = 'frxDBDolgTaraPost'
    CloseDataSource = False
    DataSource = dsDolgTaraPost
    Left = 448
    Top = 472
  end
  object quPrihodCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Company.CompanyName,Tovar.NameTovar,SUM(Prihod.Kol) Kol,'
      
        '       SUM(Prihod.Kol*Prihod.Price) Summa,SUM(Prihod.Kol)/Tovar.' +
        'KolPerPak KolPak,'
      '       SUM(Prihod.Kol)*Tovar.Liters Liters'
      
        'from Prihod,NaklP,Tovar left outer join Company on Tovar.Company' +
        'No=Company.CompanyNo'
      'where NaklP.DateNakl>=:DateBegin and'
      '      NaklP.DateNakl<=:DateEnd   and'
      '      NaklP.NaklNo=Prihod.NaklNo and'
      '      Prihod.TovarNo=Tovar.TovarNo and'
      '      Tovar.CompanyNo in %Companyes  and'
      '      NaklP.Buh in %Tip '
      
        'group by Company.CompanyName,Tovar.NameTovar,Tovar.KolPerPak,Tov' +
        'ar.Liters'
      'order by Company.CompanyName,Tovar.NameTovar'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Companyes'
        ParamType = ptInput
        Value = '(1,2,3)'
      end
      item
        DataType = ftString
        Name = 'Tip'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 48
    Top = 384
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = 37622d
      end>
    object quPrihodCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quPrihodCompanyNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrihodCompanyKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quPrihodCompanySumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 9
    end
    object quPrihodCompanyKolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 32
      Size = 6
    end
    object quPrihodCompanyLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
  end
  object dsPrihodCompany: TDataSource
    DataSet = quPrihodCompany
    Left = 48
    Top = 432
  end
  object frxDBPrihodCompany: TfrxDBDataset
    UserName = 'frxDBPrihodCompany'
    CloseDataSource = False
    DataSource = dsPrihodCompany
    Left = 104
    Top = 432
  end
  object frxReport11: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.498256736100000000
    ReportOptions.LastChange = 38754.723978587960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 112
    Top = 384
    Datasets = <
      item
        DataSet = frxDBCompany
        DataSetName = 'frxDBCompany'
      end
      item
        DataSet = frxDBPrihodCompany
        DataSetName = 'frxDBPrihodCompany'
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
          Left = 7.559060000000000000
          Width = 585.827150000000000000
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
      end
      object MasterData1: TfrxMasterData
        Height = 22.677180000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
        DataSet = frxDBCompany
        DataSetName = 'frxDBCompany'
        RowCount = 0
        object Memo2: TfrxMemoView
          Left = 7.559060000000000000
          Width = 427.086890000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            '[frxDBCompany."CompanyName"]')
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object ReportTitle2: TfrxReportTitle
        Height = 18.897650000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Width = 215.433210000000000000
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
          Left = 222.992270000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 298.582870000000000000
          Width = 75.590600000000000000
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
        object Memo7: TfrxMemoView
          Left = 374.173470000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1031#1057#8240#1056#1105#1056#1108#1056#1109#1056#1030)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 449.764070000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8250#1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 98.267780000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBPrihodCompany."CompanyName"'
        object Memo9: TfrxMemoView
          Left = 7.559060000000000000
          Width = 517.795610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBPrihodCompany."CompanyName"]')
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 139.842610000000000000
        Width = 718.110700000000000000
        DataSet = frxDBPrihodCompany
        DataSetName = 'frxDBPrihodCompany'
        RowCount = 0
        object Memo10: TfrxMemoView
          Left = 7.559060000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBPrihodCompany."NameTovar"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 222.992270000000000000
          Width = 75.590600000000000000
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
            '[frxDBPrihodCompany."Kol"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 298.582870000000000000
          Width = 75.590600000000000000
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
            '[frxDBPrihodCompany."Summa"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 374.173470000000000000
          Width = 75.590600000000000000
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
            '[frxDBPrihodCompany."KolPak"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 449.764070000000000000
          Width = 75.590600000000000000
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
            '[frxDBPrihodCompany."Liters"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 181.417440000000000000
        Width = 718.110700000000000000
        object Memo16: TfrxMemoView
          Left = 7.559060000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 222.992270000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodCompany."Kol">,MasterData2)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 298.582870000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodCompany."Summa">,MasterData2)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 374.173470000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodCompany."KolPak">,MasterData2)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 449.764070000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBPrihodCompany."Liters">,MasterData2)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 260.787570000000000000
        Width = 718.110700000000000000
        object Memo22: TfrxMemoView
          Left = 7.559060000000000000
          Width = 215.433210000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 222.992270000000000000
          Width = 75.590600000000000000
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
            '[SUM(<frxDBPrihodCompany."Kol">,MasterData2)]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 298.582870000000000000
          Width = 75.590600000000000000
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
            '[SUM(<frxDBPrihodCompany."Summa">,MasterData2)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 374.173470000000000000
          Width = 75.590600000000000000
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
            '[SUM(<frxDBPrihodCompany."KolPak">,MasterData2)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 449.764070000000000000
          Width = 75.590600000000000000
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
            '[SUM(<frxDBPrihodCompany."Liters">,MasterData2)]')
          ParentFont = False
        end
      end
    end
  end
  object quPostSotrud: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.PostNo,Post.Name'
      'from Post,AddressPostToSotrud'
      'where AddressPostToSotrud.SotrudNo=:SotrudNo and'
      '      AddressPostToSotrud.PostNo=Post.PostNo'
      'group by Post.PostNo,Post.Name'
      'order by Name'
      ' ')
    Left = 544
    Top = 320
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'SotrudNo'
        ParamType = ptInput
      end>
    object quPostSotrudPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object quPostSotrudName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object dsPostSotrud: TDataSource
    DataSet = quPostSotrud
    OnDataChange = dsPostSotrudDataChange
    Left = 512
    Top = 416
  end
  object frxDBPostSotrud: TfrxDBDataset
    UserName = 'frxDBPostSotrud'
    CloseDataSource = False
    DataSource = dsPostSotrud
    Left = 512
    Top = 472
  end
  object quAsk: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sotrud.SotrudName,NaklR.DateNakl,NaklR.Nom,Post.Name,'
      '       NaklR.AskSpravka Spravka, TipNakl.TipName'
      
        'from NaklR left outer join Sotrud on (Sotrud.SotrudNo=NaklR.Sotr' +
        'udNo),'
      '     Post,TipNakl'
      'where (NaklR.Ask=1) and'
      '      (TipNakl.TipNo = NaklR.Buh) and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (NaklR.Buh in %Buh) and'
      '      (NaklR.DateNakl >= :BeginDate) and'
      '      (NaklR.DateNakl <= :EndDate) and'
      '      (NaklR.SotrudNo in %Sotruds)'
      'order by SotrudName,DateNakl,Post.Name'
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'Buh'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = 'Sotruds'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 32
    Top = 16
    ParamData = <
      item
        DataType = ftDate
        Name = 'BeginDate'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'EndDate'
        ParamType = ptInput
      end>
    object quAskSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quAskDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quAskNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quAskName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quAskSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.NaklR.AskSpravka'
      FixedChar = True
      Size = 50
    end
    object quAskTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
  end
  object frxDBNaklM: TfrxDBDataset
    UserName = 'frxDBNaklM'
    CloseDataSource = False
    DataSet = quNaklM
    Left = 416
    Top = 296
  end
end
