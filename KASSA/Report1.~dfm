object fmReport1: TfmReport1
  Left = 462
  Top = 264
  Width = 338
  Height = 306
  Caption = 'Report1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object spKoreshokReport: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.KoreshokReport'
    Left = 88
    Top = 24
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
        Name = '@TipReport'
        ParamType = ptInput
        Value = '1'
      end>
    object spKoreshokReportSotrNo: TSmallintField
      FieldName = 'SotrNo'
    end
    object spKoreshokReportTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object spKoreshokReportBeforeOpenCount: TIntegerField
      FieldName = 'BeforeOpenCount'
    end
    object spKoreshokReportOpenCount: TIntegerField
      FieldName = 'OpenCount'
    end
    object spKoreshokReportCloseCount: TIntegerField
      FieldName = 'CloseCount'
    end
    object spKoreshokReportLostCount: TIntegerField
      FieldName = 'LostCount'
    end
    object spKoreshokReportBlankCount: TIntegerField
      FieldName = 'BlankCount'
    end
    object spKoreshokReportNotKoreshokCount: TIntegerField
      FieldName = 'NotKoreshokCount'
    end
    object spKoreshokReportBeforeOpenSum: TBCDField
      FieldName = 'BeforeOpenSum'
      Precision = 32
      Size = 3
    end
    object spKoreshokReportOpenSum: TBCDField
      FieldName = 'OpenSum'
      Precision = 32
      Size = 3
    end
    object spKoreshokReportCloseSum: TBCDField
      FieldName = 'CloseSum'
      Precision = 32
      Size = 3
    end
    object spKoreshokReportLostSum: TBCDField
      FieldName = 'LostSum'
      Precision = 32
      Size = 3
    end
    object spKoreshokReportNotKoreshokSum: TBCDField
      FieldName = 'NotKoreshokSum'
      Precision = 32
      Size = 3
    end
    object spKoreshokReportGroupNo: TSmallintField
      FieldName = 'GroupNo'
    end
    object spKoreshokReportSotrName: TStringField
      FieldName = 'SotrName'
      FixedChar = True
      Size = 50
    end
    object spKoreshokReportTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 15
    end
    object spKoreshokReportGroupName: TStringField
      FieldName = 'GroupName'
      FixedChar = True
      Size = 50
    end
  end
  object dsKoreshokReport: TDataSource
    DataSet = spKoreshokReport
    Left = 96
    Top = 96
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.503656932900000000
    ReportOptions.LastChange = 38831.553762592600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 96
    Top = 224
    Datasets = <
      item
        DataSet = frxDBKoreshokReport
        DataSetName = 'frxDBKoreshokReport'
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
        Height = 60.472480000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 90.708720000000000000
          Top = 7.559059999999999000
          Width = 532.913730000000000000
          Height = 45.354360000000000000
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
      object PageHeader1: TfrxPageHeader
        Height = 45.354360000000000000
        Top = 102.047310000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Top = 0.000000000000014211
          Width = 185.196970000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 188.976500000000000000
          Top = 0.000000000000014211
          Width = 120.944960000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1105' '#1056#1029#1056#181' '#1056#1109#1056#1111#1056#187#1056#176#1057#8225#1056#181#1056#1029#1056#1029#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 188.976500000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
        object Memo6: TfrxMemoView
          Left = 249.448980000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
        object Memo7: TfrxMemoView
          Left = 309.921460000000000000
          Top = 0.000000000000014211
          Width = 41.574830000000000000
          Height = 45.354360000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1030' '#1057#8218'.'#1057#8225'. '#1056#177#1056#187#1056#176#1056#1029#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 351.496290000000000000
          Top = 0.000000000000014211
          Width = 120.944960000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1105' '#1056#1109#1056#1111#1056#187#1056#176#1057#8225#1056#181#1056#1029#1056#1029#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 351.496290000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
        object Memo10: TfrxMemoView
          Left = 411.968770000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
        object Memo11: TfrxMemoView
          Left = 472.441250000000000000
          Top = 0.000000000000014211
          Width = 120.944960000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1105' '#1057#1107#1056#1169#1056#176#1056#187#1057#8216#1056#1029#1056#1029#1057#8249#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 472.441250000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
        object Memo13: TfrxMemoView
          Left = 532.913730000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
        object Memo14: TfrxMemoView
          Left = 593.386210000000000000
          Top = 0.000000000000014211
          Width = 120.944960000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1108#1056#187'. '#1056#1109#1056#1111#1056#187#1056#176#1057#8225#1056#181#1056#1029#1056#1029#1057#8249#1056#181' '
            #1056#177#1056#181#1056#183' '#1056#1108#1056#1109#1057#1026#1056#181#1057#8364#1056#1108#1056#1109#1056#1030)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 593.386210000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
          Left = 653.858690000000000000
          Top = 30.236239999999990000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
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
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 253.228510000000000000
        Width = 718.110700000000000000
        DataSet = frxDBKoreshokReport
        DataSetName = 'frxDBKoreshokReport'
        RowCount = 0
        object Memo17: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
          DataField = 'GroupName'
          DataSet = frxDBKoreshokReport
          DataSetName = 'frxDBKoreshokReport'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokReport."GroupName"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."OpenCount"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."OpenSum"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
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
            '[frxDBKoreshokReport."BlankCount"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."CloseCount"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."CloseSum"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."LostCount"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."LostSum"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."NotKoreshokCount"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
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
            '[frxDBKoreshokReport."NotKoreshokSum"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 374.173470000000000000
        Width = 718.110700000000000000
        object Memo37: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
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
        object Memo38: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."OpenCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."OpenSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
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
            '[SUM(<frxDBKoreshokReport."BlankCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."CloseCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."CloseSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."LostCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."LostSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."NotKoreshokCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."NotKoreshokSum">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 207.874150000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBKoreshokReport."TipName"'
        object Memo47: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779529999999994000
          Width = 710.551640000000000000
          Height = 18.897650000000000000
          DataSet = frxDBKoreshokReport
          DataSetName = 'frxDBKoreshokReport'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBKoreshokReport."TipName"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 294.803340000000000000
        Width = 718.110700000000000000
        object Memo48: TfrxMemoView
          Left = 3.779530000000000000
          Width = 185.196970000000000000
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
        object Memo49: TfrxMemoView
          Left = 188.976500000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."OpenCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 249.448980000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."OpenSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 309.921460000000000000
          Width = 41.574830000000000000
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
            '[SUM(<frxDBKoreshokReport."BlankCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 351.496290000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."CloseCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 411.968770000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."CloseSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 472.441250000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."LostCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 532.913730000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."LostSum">,MasterData1)]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 593.386210000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."NotKoreshokCount">,MasterData1)]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 653.858690000000000000
          Width = 60.472480000000000000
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
            '[SUM(<frxDBKoreshokReport."NotKoreshokSum">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBKoreshokReport: TfrxDBDataset
    UserName = 'frxDBKoreshokReport'
    CloseDataSource = False
    DataSource = dsKoreshokReport
    Left = 96
    Top = 168
  end
  object spWeekPlanOplat: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.WeekPlanOplat'
    Left = 216
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateNow'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Groups'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spWeekPlanOplatSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object spWeekPlanOplatGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object spWeekPlanOplatSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object spWeekPlanOplatPlanD1: TBCDField
      FieldName = 'PlanD1'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactD1: TBCDField
      FieldName = 'FactD1'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffD1: TBCDField
      FieldName = 'DiffD1'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatPlanD2: TBCDField
      FieldName = 'PlanD2'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactD2: TBCDField
      FieldName = 'FactD2'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffD2: TBCDField
      FieldName = 'DiffD2'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatPlanD3: TBCDField
      FieldName = 'PlanD3'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactD3: TBCDField
      FieldName = 'FactD3'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffD3: TBCDField
      FieldName = 'DiffD3'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatPlanD4: TBCDField
      FieldName = 'PlanD4'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactD4: TBCDField
      FieldName = 'FactD4'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffD4: TBCDField
      FieldName = 'DiffD4'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatPlanD5: TBCDField
      FieldName = 'PlanD5'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactD5: TBCDField
      FieldName = 'FactD5'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffD5: TBCDField
      FieldName = 'DiffD5'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatPlanD6: TBCDField
      FieldName = 'PlanD6'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactD6: TBCDField
      FieldName = 'FactD6'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffD6: TBCDField
      FieldName = 'DiffD6'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatPlanD7: TBCDField
      FieldName = 'PlanD7'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactD7: TBCDField
      FieldName = 'FactD7'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffD7: TBCDField
      FieldName = 'DiffD7'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatPlanAll: TBCDField
      FieldName = 'PlanAll'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatFactAll: TBCDField
      FieldName = 'FactAll'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatDiffAll: TBCDField
      FieldName = 'DiffAll'
      Precision = 32
      Size = 3
    end
    object spWeekPlanOplatGroupNo: TSmallintField
      FieldName = 'GroupNo'
    end
  end
  object dsWeekPlanOplat: TDataSource
    DataSet = spWeekPlanOplat
    Left = 232
    Top = 88
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38740.503656932900000000
    ReportOptions.LastChange = 38817.757621527780000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 232
    Top = 224
    Datasets = <
      item
        DataSet = frxDBdsWeekPlanOplat
        DataSetName = 'frxDBdsWeekPlanOplat'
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
        '147,40167')
      object ReportTitle1: TfrxReportTitle
        Height = 60.472480000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 7.559059999999999000
          Width = 1031.811690000000000000
          Height = 45.354360000000000000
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
      object PageHeader1: TfrxPageHeader
        Height = 30.236240000000000000
        Top = 102.047310000000000000
        Width = 1046.929810000000000000
        object Memo3: TfrxMemoView
          Left = 3.779530000000000000
          Width = 143.622140000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1109#1057#8218#1057#1026#1057#1107#1056#1169#1056#1029#1056#1105#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 147.401670000000000000
          Width = 109.606299210000000000
          Height = 15.118120000000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 147.401670000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 914.646260000000000000
          Width = 132.283550000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 185.196970000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 222.992270000000000000
          Top = 15.118120000000010000
          Width = 34.015745590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 257.008040000000000000
          Width = 109.606299210000000000
          Height = 15.118120000000000000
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
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 257.008040000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 294.803340000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 332.598640000000000000
          Top = 15.118120000000010000
          Width = 34.015745590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 366.614410000000000000
          Width = 109.606299210000000000
          Height = 15.118120000000000000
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
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 366.614410000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 404.409710000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 442.205010000000000000
          Top = 15.118120000000010000
          Width = 34.015745590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 476.220780000000000000
          Width = 109.606299210000000000
          Height = 15.118120000000000000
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
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 476.220780000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 514.016080000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 551.811380000000000000
          Top = 15.118120000000010000
          Width = 34.015745590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 585.827150000000000000
          Width = 109.606299210000000000
          Height = 15.118120000000000000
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
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 585.827150000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 623.622450000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 661.417750000000000000
          Top = 15.118120000000010000
          Width = 34.015745590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 695.433520000000000000
          Width = 109.606299210000000000
          Height = 15.118120000000000000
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
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 695.433520000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 733.228820000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 771.024120000000000000
          Top = 15.118120000000010000
          Width = 34.015745590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 805.039890000000000000
          Width = 109.606299210000000000
          Height = 15.118120000000000000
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
          VAlign = vaCenter
        end
        object Memo34: TfrxMemoView
          Left = 805.039890000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 842.835190000000000000
          Top = 15.118120000000010000
          Width = 37.795275590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo36: TfrxMemoView
          Left = 880.630490000000000000
          Top = 15.118120000000010000
          Width = 34.015745590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 914.646260000000000000
          Top = 15.118120000000010000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#187#1056#176#1056#1029)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 960.000620000000000000
          Top = 15.118120000000010000
          Width = 45.354330710000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#164#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 1005.354980000000000000
          Top = 15.118120000000010000
          Width = 41.574805590000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1108#1056#187)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 15.118120000000000000
        Top = 192.756030000000000000
        Width = 1046.929810000000000000
        Condition = 'frxDBdsWeekPlanOplat."GroupNo"'
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Width = 1043.150280000000000000
          Height = 15.118120000000000000
          DataField = 'GroupSotrudName'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."GroupSotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 13.228346460000000000
        Top = 230.551330000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBdsWeekPlanOplat
        DataSetName = 'frxDBdsWeekPlanOplat'
        RowCount = 0
        object Memo17: TfrxMemoView
          Left = 3.779530000000000000
          Width = 143.622140000000000000
          Height = 13.228346460000000000
          DataField = 'SotrudName'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."SotrudName"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 147.401670000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD1'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD1"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 185.196970000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'FactD1'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."FactD1"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 222.992270000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'DiffD1'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffD1"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 257.008040000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD2'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD2"]')
          ParentFont = False
        end
        object Memo52: TfrxMemoView
          Left = 294.803340000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD2'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD2"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 332.598640000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'DiffD2'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffD2"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 366.614410000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD3'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD3"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 404.409710000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'FactD3'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."FactD3"]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 442.205010000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'DiffD3'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffD3"]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 476.220780000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD4'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD4"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 514.016080000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'FactD4'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."FactD4"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 551.811380000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'DiffD4'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffD4"]')
          ParentFont = False
        end
        object Memo60: TfrxMemoView
          Left = 585.827150000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD5'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD5"]')
          ParentFont = False
        end
        object Memo61: TfrxMemoView
          Left = 623.622450000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'FactD5'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."FactD5"]')
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 661.417750000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'DiffD5'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffD5"]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 695.433520000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD6'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD6"]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 733.228820000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'FactD6'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."FactD6"]')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 771.024120000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'DiffD6'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffD6"]')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 805.039890000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'PlanD7'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanD7"]')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 842.835190000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataField = 'FactD7'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."FactD7"]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 880.630490000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataField = 'DiffD7'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffD7"]')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 914.646260000000000000
          Width = 45.354330710000000000
          Height = 13.228346460000000000
          DataField = 'PlanAll'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."PlanAll"]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 960.000620000000000000
          Width = 45.354330710000000000
          Height = 13.228346460000000000
          DataField = 'FactAll'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."FactAll"]')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          Left = 1005.354980000000000000
          Width = 41.574830000000000000
          Height = 13.228346460000000000
          DataField = 'DiffAll'
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBdsWeekPlanOplat."DiffAll"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 13.228346460000000000
        Top = 268.346630000000000000
        Width = 1046.929810000000000000
        object Memo27: TfrxMemoView
          Left = 3.779530000000000000
          Width = 143.622140000000000000
          Height = 13.228346460000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1110#1057#1026#1057#1107#1056#1111#1056#1111#1056#181':')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 147.401670000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Left = 185.196970000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 222.992270000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Left = 257.008040000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Left = 294.803340000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo77: TfrxMemoView
          Left = 332.598640000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Left = 366.614410000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo79: TfrxMemoView
          Left = 404.409710000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Left = 442.205010000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo81: TfrxMemoView
          Left = 476.220780000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 514.016080000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo83: TfrxMemoView
          Left = 551.811380000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo84: TfrxMemoView
          Left = 585.827150000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo85: TfrxMemoView
          Left = 623.622450000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo86: TfrxMemoView
          Left = 661.417750000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo87: TfrxMemoView
          Left = 695.433520000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo88: TfrxMemoView
          Left = 733.228820000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo89: TfrxMemoView
          Left = 771.024120000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo90: TfrxMemoView
          Left = 805.039890000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD7">,MasterData1)]')
          ParentFont = False
        end
        object Memo91: TfrxMemoView
          Left = 842.835190000000000000
          Width = 37.795300000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD7">,MasterData1)]')
          ParentFont = False
        end
        object Memo92: TfrxMemoView
          Left = 880.630490000000000000
          Width = 34.015770000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD7">,MasterData1)]')
          ParentFont = False
        end
        object Memo93: TfrxMemoView
          Left = 914.646260000000000000
          Width = 45.354330710000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanAll">,MasterData1)]')
          ParentFont = False
        end
        object Memo94: TfrxMemoView
          Left = 960.000620000000000000
          Width = 45.354330710000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactAll">,MasterData1)]')
          ParentFont = False
        end
        object Memo95: TfrxMemoView
          Left = 1005.354980000000000000
          Width = 41.574830000000000000
          Height = 13.228346460000000000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffAll">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 15.118120000000000000
        Top = 343.937230000000000000
        Width = 1046.929810000000000000
        object Memo37: TfrxMemoView
          Left = 3.779530000000000000
          Width = 143.622140000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 147.401670000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 185.196970000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 222.992270000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD1">,MasterData1)]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 257.008040000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 294.803340000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 332.598640000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD2">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 366.614410000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          Left = 404.409710000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 442.205010000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD3">,MasterData1)]')
          ParentFont = False
        end
        object Memo96: TfrxMemoView
          Left = 476.220780000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo97: TfrxMemoView
          Left = 514.016080000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo98: TfrxMemoView
          Left = 551.811380000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD4">,MasterData1)]')
          ParentFont = False
        end
        object Memo99: TfrxMemoView
          Left = 585.827150000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo100: TfrxMemoView
          Left = 623.622450000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo101: TfrxMemoView
          Left = 661.417750000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD5">,MasterData1)]')
          ParentFont = False
        end
        object Memo102: TfrxMemoView
          Left = 695.433520000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo103: TfrxMemoView
          Left = 733.228820000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo104: TfrxMemoView
          Left = 771.024120000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD6">,MasterData1)]')
          ParentFont = False
        end
        object Memo105: TfrxMemoView
          Left = 805.039890000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanD7">,MasterData1)]')
          ParentFont = False
        end
        object Memo106: TfrxMemoView
          Left = 842.835190000000000000
          Width = 37.795300000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactD7">,MasterData1)]')
          ParentFont = False
        end
        object Memo107: TfrxMemoView
          Left = 880.630490000000000000
          Width = 34.015770000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffD7">,MasterData1)]')
          ParentFont = False
        end
        object Memo108: TfrxMemoView
          Left = 914.646260000000000000
          Width = 45.354330710000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."PlanAll">,MasterData1)]')
          ParentFont = False
        end
        object Memo109: TfrxMemoView
          Left = 960.000620000000000000
          Width = 45.354330710000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."FactAll">,MasterData1)]')
          ParentFont = False
        end
        object Memo110: TfrxMemoView
          Left = 1005.354980000000000000
          Width = 41.574830000000000000
          Height = 15.118110236220500000
          DataSet = frxDBdsWeekPlanOplat
          DataSetName = 'frxDBdsWeekPlanOplat'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBdsWeekPlanOplat."DiffAll">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBdsWeekPlanOplat: TfrxDBDataset
    UserName = 'frxDBdsWeekPlanOplat'
    CloseDataSource = False
    DataSource = dsWeekPlanOplat
    Left = 232
    Top = 168
  end
end
