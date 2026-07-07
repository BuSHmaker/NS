object fmOtchetTara: TfmOtchetTara
  Left = 526
  Top = 313
  Width = 436
  Height = 260
  Caption = 'fmOtchetTara'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklP.Nom,NaklP.DateNakl,NaklP.SummaTara,Post.Name,NaklP.' +
        'OtdelNoTara'
      'from NaklP,Post'
      'where NaklP.DateNakl>=:DateBegin and'
      '      NaklP.DateNakl<=:DateEnd   and'
      '      NaklP.PostNo=Post.PostNo   and'
      '      NaklP.OtdelNoTara=:OtdelNo and'
      
        '      exists(select * from PrihodTara where NaklP.NaklNo=PrihodT' +
        'ara.NaklNo)'
      'order by DateNakl,Nom'
      ' ')
    Left = 16
    Top = 8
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
        Value = '01.01.2003'
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end>
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklPSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklPName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklPOtdelNoTara: TSmallintField
      FieldName = 'OtdelNoTara'
    end
  end
  object dsNaklP: TDataSource
    DataSet = quNaklP
    Left = 16
    Top = 64
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517804085700000000
    ReportOptions.LastChange = 38738.542935462960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 136
    Top = 184
    Datasets = <
      item
        DataSet = frxDBNaklP
        DataSetName = 'frxDBNaklP'
      end
      item
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
      end
      item
        DataSet = frxDBNaklRasTara
        DataSetName = 'frxDBNaklRasTara'
      end
      item
        DataSet = frxDBNaklMTara
        DataSetName = 'frxDBNaklMTara'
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
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 45.354360000000000000
          Top = 3.779530000000001000
          Width = 377.953000000000000000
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
        object Memo2: TfrxMemoView
          Left = 41.574830000000000000
          Top = 26.456710000000000000
          Width = 381.732530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1056#1029#1057#8249#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181)
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 90.708720000000000000
        Width = 718.110700000000000000
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000000000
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
        object Memo4: TfrxMemoView
          Left = 75.590600000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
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
        object Memo6: TfrxMemoView
          Left = 366.614410000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 170.078850000000000000
        Width = 718.110700000000000000
        DataSet = frxDBNaklP
        DataSetName = 'frxDBNaklP'
        RowCount = 0
        object Memo7: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklP."Nom"]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 75.590600000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklP."DateNakl"]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklP."Name"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 366.614410000000000000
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
            '[frxDBNaklP."SummaTara"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 249.448980000000000000
        Width = 718.110700000000000000
        object Memo11: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779529999999994000
          Width = 359.055350000000000000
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
        object Memo12: TfrxMemoView
          Left = 366.614410000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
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
            '[SUM(<frxDBNaklP."SummaTara">,MasterData1)]')
          ParentFont = False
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
      object ReportTitle2: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo14: TfrxMemoView
          Left = 37.795300000000000000
          Top = 3.779530000000001000
          Width = 381.732530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169#1056#1029#1057#8249#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181)
          ParentFont = False
        end
      end
      object PageHeader2: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 68.031540000000010000
        Width = 718.009912533333500000
        object Memo15: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000000000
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
        object Memo16: TfrxMemoView
          Left = 75.590600000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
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
        object Memo18: TfrxMemoView
          Left = 366.614410000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.009912533333500000
        DataSet = frxDBNaklR
        DataSetName = 'frxDBNaklR'
        RowCount = 0
        object Memo19: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklR."Nom"]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 75.590600000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklR."DateNakl"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklR."Name"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 366.614410000000000000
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
            '[frxDBNaklR."SummaTara"]')
          ParentFont = False
        end
      end
      object ReportSummary2: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 718.009912533333500000
        object Memo23: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779529999999994000
          Width = 359.055350000000000000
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
        object Memo24: TfrxMemoView
          Left = 366.614410000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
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
            '[SUM(<frxDBNaklR."SummaTara">,MasterData2)]')
          ParentFont = False
        end
      end
    end
    object Page3: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle3: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo13: TfrxMemoView
          Left = 37.795300000000000000
          Top = 3.779530000000001000
          Width = 381.732530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#160#1056#176#1057#1027#1057#8230#1056#1109#1056#1169#1056#1029#1057#8249#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181' 2')
          ParentFont = False
        end
      end
      object PageHeader3: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 68.031540000000010000
        Width = 718.009912533333500000
        object Memo25: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000000000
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
        object Memo26: TfrxMemoView
          Left = 75.590600000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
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
        object Memo28: TfrxMemoView
          Left = 366.614410000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
      end
      object MasterData3: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.009912533333500000
        DataSet = frxDBNaklRasTara
        DataSetName = 'frxDBNaklRasTara'
        RowCount = 0
        object Memo29: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklRasTara."Nom"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 75.590600000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklRasTara."DateNakl"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklRasTara."Name"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 366.614410000000000000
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
            '[frxDBNaklRasTara."Summa"]')
          ParentFont = False
        end
      end
      object ReportSummary3: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 718.009912533333500000
        object Memo33: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779529999999994000
          Width = 359.055350000000000000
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
        object Memo34: TfrxMemoView
          Left = 366.614410000000000000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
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
            '[SUM(<frxDBNaklRasTara."Summa">,MasterData3)]')
          ParentFont = False
        end
      end
    end
    object Page4: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle4: TfrxReportTitle
        Height = 26.456710000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo35: TfrxMemoView
          Left = 37.795300000000000000
          Top = 3.779530000000001000
          Width = 381.732530000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1056#182#1057#1027#1056#1108#1056#187#1056#176#1056#1169#1057#1027#1056#1108#1056#1105#1056#181' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1056#181' ')
          ParentFont = False
        end
      end
      object PageHeader4: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 68.031540000000010000
        Width = 718.009912533333500000
        object Memo36: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000000000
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
        object Memo37: TfrxMemoView
          Left = 75.590600000000000000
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
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1115#1057#8218#1056#1111#1057#1026#1056#176#1056#1030#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 566.929499999999900000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 366.614410000000000000
          Width = 200.315090000000000000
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
      end
      object MasterData4: TfrxMasterData
        Height = 18.897650000000000000
        Top = 147.401670000000000000
        Width = 718.009912533333500000
        DataSet = frxDBNaklMTara
        DataSetName = 'frxDBNaklMTara'
        RowCount = 0
        object Memo40: TfrxMemoView
          Left = 7.559060000000000000
          Width = 68.031540000000010000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."Nom"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 75.590600000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."DateNakl"]')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          Left = 166.299320000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."NameOtdelOut"]')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          Left = 566.929499999999900000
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
            '[frxDBNaklMTara."Summa"]')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          Left = 366.614410000000000000
          Width = 200.315090000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBNaklMTara."NameOtdelIn"]')
          ParentFont = False
        end
      end
      object ReportSummary4: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 226.771800000000000000
        Width = 718.009912533333500000
        object Memo44: TfrxMemoView
          Left = 7.559060000000000000
          Top = 3.779529999999994000
          Width = 559.370440000000000000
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
        object Memo45: TfrxMemoView
          Left = 566.929499999999900000
          Top = 3.779529999999994000
          Width = 83.149660000000000000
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
            '[SUM(<frxDBNaklMTara."Summa">,MasterData4)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBNaklP: TfrxDBDataset
    UserName = 'frxDBNaklP'
    CloseDataSource = False
    DataSource = dsNaklP
    Left = 16
    Top = 120
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.DateNakl,NaklR.SummaTara,Post.Name'
      'from NaklR,Post'
      'where NaklR.DateNakl>=:DateBegin and'
      '      NaklR.DateNakl<=:DateEnd   and'
      '      NaklR.PostNo=Post.PostNo   and'
      '      NaklR.TaraOtdelNo=:OtdelNo and'
      
        '      exists(select * from RashodTara where NaklR.NaklNo=RashodT' +
        'ara.NaklNo)'
      'order by DateNakl,Nom       '
      ' '
      ' ')
    Left = 96
    Top = 8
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
        Value = '01.01.2003'
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end>
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
  end
  object dsNaklR: TDataSource
    DataSet = quNaklR
    Left = 96
    Top = 64
  end
  object frxDBNaklR: TfrxDBDataset
    UserName = 'frxDBNaklR'
    CloseDataSource = False
    DataSource = dsNaklR
    Left = 96
    Top = 120
  end
  object quNaklRasTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklRasTara.Nom,NaklRasTara.DateNakl,NaklRasTara.Summa,Po' +
        'st.Name'
      'from NaklRasTara,Post'
      'where NaklRasTara.DateNakl>=:DateBegin and'
      '      NaklRasTara.DateNakl<=:DateEnd   and'
      '      NaklRasTara.PostNo=Post.PostNo   and'
      '      NaklRasTara.OtdelNo=:OtdelNo'
      'order by DateNakl,Nom       '
      ' '
      ' ')
    Left = 184
    Top = 8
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
        Value = '01.01.2003'
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end>
    object quNaklRasTaraNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklRasTara.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklRasTaraDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklRasTara.DateNakl'
    end
    object quNaklRasTaraSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklRasTara.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRasTaraName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object dsNaklRasTara: TDataSource
    DataSet = quNaklRasTara
    Left = 184
    Top = 64
  end
  object frxDBNaklRasTara: TfrxDBDataset
    UserName = 'frxDBNaklRasTara'
    CloseDataSource = False
    DataSource = dsNaklRasTara
    Left = 184
    Top = 120
  end
  object quNaklMTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Nom,Summa,DateNakl,OtdelNoIn,OtdelNoOut,'
      '       NameOtdelIn=case OtdelNoIn'
      '                    when 1 then cast('#39#1057#1082#1083#1072#1076' '#8470'1'#39' as VarChar(30))'
      '                    when 2 then cast('#39#1057#1082#1083#1072#1076' '#8470'2'#39' as VarChar(30))'
      '                   end,'
      '       NameOtdelOut=case OtdelNoOut'
      '                    when 1 then cast('#39#1057#1082#1083#1072#1076' '#8470'1'#39' as VarChar(30))'
      '                    when 2 then cast('#39#1057#1082#1083#1072#1076' '#8470'2'#39' as VarChar(30))'
      '                   end'
      'from NaklMTara'
      'where (DateNakl>=:DateBegin) and'
      '      (DateNakl<=:DateEnd)   and'
      '      ((OtdelNoIn=:OtdelNo) or (OtdelNoOut=:OtdelNo))'
      'order by DateNakl,Nom'
      ''
      ''
      ' ')
    Left = 272
    Top = 8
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
        Value = '01.01.2003'
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OtdelNo'
        ParamType = ptUnknown
      end>
    object quNaklMTaraNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklMTaraSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklMTaraDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklMTaraOtdelNoIn: TSmallintField
      FieldName = 'OtdelNoIn'
    end
    object quNaklMTaraOtdelNoOut: TSmallintField
      FieldName = 'OtdelNoOut'
    end
    object quNaklMTaraNameOtdelIn: TStringField
      FieldName = 'NameOtdelIn'
      FixedChar = True
      Size = 30
    end
    object quNaklMTaraNameOtdelOut: TStringField
      FieldName = 'NameOtdelOut'
      FixedChar = True
      Size = 30
    end
  end
  object dsNaklMTara: TDataSource
    DataSet = quNaklMTara
    Left = 272
    Top = 64
  end
  object frxDBNaklMTara: TfrxDBDataset
    UserName = 'frxDBNaklMTara'
    CloseDataSource = False
    DataSource = dsNaklMTara
    Left = 272
    Top = 120
  end
  object quAddTaraAuto: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,NaklR.DateNakl,NaklR.Nom,Post.Name,'
      '       SUM(Rashod.Kol-ISNULL(KolSub,0)+ISNULL(KolAdd,0)) Kol,'
      '       TaraToTovar.Price,Tara.NameTara'
      'from NaklR,Rashod,Post,TaraToTovar,Tara'
      'where NaklR.DateNakl>=:DateBegin and'
      '      NaklR.DateNakl<=:DateEnd   and'
      '      NaklR.DefaultTipTara=5            and'
      '      NaklR.NaklNo=Rashod.NakLNo and'
      '      Rashod.TovarNo=TaraToTovar.TovarNo and'
      '      TaraToTovar.TaraNo=Tara.TaraNo and'
      '      NaklR.PostNo=Post.PostNo'
      
        'group by NaklR.NaklNo,NaklR.DateNakl,NaklR.Nom,Post.Name,TaraToT' +
        'ovar.Price,Tara.NameTara'
      'order by NaklR.DateNakl,NaklR.Nom,NaklR.NaklNo,Tara.NameTara'
      ' '
      ' ')
    Left = 368
    Top = 8
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DateBegin'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quAddTaraAutoNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quAddTaraAutoDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quAddTaraAutoNom: TIntegerField
      FieldName = 'Nom'
    end
    object quAddTaraAutoName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quAddTaraAutoKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quAddTaraAutoPrice: TBCDField
      FieldName = 'Price'
      Precision = 10
      Size = 2
    end
    object quAddTaraAutoNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object dsAddTaraAuto: TDataSource
    DataSet = quAddTaraAuto
    Left = 368
    Top = 64
  end
  object frxDBAddTaraAuto: TfrxDBDataset
    UserName = 'frxDBAddTaraAuto'
    CloseDataSource = False
    DataSource = dsAddTaraAuto
    Left = 368
    Top = 120
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.517804270840000000
    ReportOptions.LastChange = 38727.517804270840000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 368
    Top = 176
    Datasets = <>
    Variables = <>
    Style = <>
  end
end
