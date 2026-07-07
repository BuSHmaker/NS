object fmPrintSaldoPostSaleTara: TfmPrintSaldoPostSaleTara
  Left = 515
  Top = 334
  Width = 357
  Height = 299
  Caption = 'fmPrintSaldoPostSaleTara'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quSaldoPostSaleTara: TRxQuery
    OnCalcFields = quSaldoPostSaleTaraCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT  AddressPost.Address, Tara.NameTara,'
      
        '        Sum(KolP) KolP,  Sum(SumP) SumP, Sum(KolR) KolR,  Sum(Su' +
        'mR) SumR'
      
        'FROM AddressPost, Tara, (SELECT NaklP.AddressNo, PrihodTara.Tara' +
        'No,'
      
        '                                Sum(PrihodTara.Kol) KolP,  Sum(P' +
        'rihodTara.Kol* PrihodTara.Price) SumP,'
      
        '                                convert(numeric(18,3),0) KolR,  ' +
        'convert(numeric(18,6),0) SumR'
      '                         FROM PrihodTara, NaklP'
      
        '                         WHERE PrihodTara.NaklNo = NaklP.NaklNo ' +
        'AND'
      '                               NaklP.DateNakl >= :DateBegin AND'
      '                               NaklP.DateNakl <= :DateEnd   AND'
      '                               NaklP.PostNo    = :PostNo    AND'
      '                               NaklP.TipTara   = 3          AND'
      '                               NaklP.Buh IN %Buhs'
      
        '                         GROUP BY NaklP.AddressNo, PrihodTara.Ta' +
        'raNo'
      '                         UNION ALL'
      
        '                         SELECT NaklR.AddressNo, RashodTara.Tara' +
        'No,'
      
        '                                convert(numeric(18,3),0) KolP,  ' +
        'convert(numeric(18,6),0) SumP,'
      
        '                                Sum(RashodTara.Kol-ISNULL(Rashod' +
        'Tara.KolBreak,0)+ISNULL(RashodTara.KolAdd,0)'
      
        '                                -ISNULL(RashodTara.KolSub,0) ) K' +
        'olR,'
      
        '                                Sum((RashodTara.Kol-ISNULL(Rasho' +
        'dTara.KolBreak,0)+ISNULL(RashodTara.KolAdd,0)'
      
        '                                -ISNULL(RashodTara.KolSub,0)) * ' +
        'RashodTara.Price) SumR'
      '                         FROM RashodTara, NaklR'
      
        '                         WHERE RashodTara.NaklNo   = NaklR.NaklN' +
        'o AND'
      
        '                               NaklR.DateNakl     >= :DateBegin ' +
        '  AND'
      
        '                               NaklR.DateNakl     <= :DateEnd   ' +
        '  AND'
      
        '                               NaklR.PostNo        = :PostNo    ' +
        '  AND'
      
        '                               RashodTara.TipTara  = 3          ' +
        '  AND'
      '                               NaklR.Buh IN %Buhs'
      
        '                         GROUP BY NaklR.AddressNo, RashodTara.Ta' +
        'raNo ) UnionPR'
      'WHERE AddressPost.PostNo    = :PostNo           AND'
      '      AddressPost.AddressNo = UnionPR.AddressNo AND'
      '      Tara.TaraNo           = UnionPR.TaraNo'
      'GROUP BY AddressPost.Address, Tara.NameTara'
      'ORDER BY AddressPost.Address, Tara.NameTara')
    Macros = <
      item
        DataType = ftString
        Name = 'Buhs'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 64
    Top = 32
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
        Name = 'PostNo'
        ParamType = ptInput
      end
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
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSaldoPostSaleTaraAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quSaldoPostSaleTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quSaldoPostSaleTaraKolP: TBCDField
      FieldName = 'KolP'
      Precision = 32
      Size = 3
    end
    object quSaldoPostSaleTaraSumP: TBCDField
      FieldName = 'SumP'
      Precision = 32
      Size = 9
    end
    object quSaldoPostSaleTaraKolR: TBCDField
      FieldName = 'KolR'
      Precision = 32
      Size = 3
    end
    object quSaldoPostSaleTaraSumR: TBCDField
      FieldName = 'SumR'
      Precision = 32
      Size = 7
    end
    object quSaldoPostSaleTaraKolSaldo: TFloatField
      FieldKind = fkCalculated
      FieldName = 'KolSaldo'
      Calculated = True
    end
    object quSaldoPostSaleTaraSumSaldo: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SumSaldo'
      Calculated = True
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38808.560103182900000000
    ReportOptions.LastChange = 38883.495226168990000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 64
    Top = 160
    Datasets = <
      item
        DataSet = frxDBDSSaldoPostSaleAllTara
        DataSetName = 'frxDBDSSaldoPostSaleAllTara'
      end
      item
        DataSet = frxDBDSSaldoPostSaleTara
        DataSetName = 'frxDBDSSaldoPostSaleTara'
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
        '234,33086')
      object ReportTitle1: TfrxReportTitle
        Height = 120.944960000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 18.897650000000000000
          Width = 702.992580000000000000
          Height = 49.133890000000000000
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
        object Memo2: TfrxMemoView
          Top = 83.149660000000000000
          Width = 151.181200000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 340.157700000000000000
          Top = 83.149660000000000000
          Width = 188.976377950000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 151.181200000000000000
          Top = 102.047310000000000000
          Width = 83.149598980000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 234.330860000000000000
          Top = 102.047310000000000000
          Width = 105.826778980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 151.181200000000000000
          Top = 83.149660000000000000
          Width = 188.976377950000000000
          Height = 18.897650000000000000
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
        object Memo7: TfrxMemoView
          Left = 340.157700000000000000
          Top = 102.047310000000000000
          Width = 83.149598980000000000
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
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 423.307360000000000000
          Top = 102.047310000000000000
          Width = 105.826778980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 529.134200000000000000
          Top = 83.149660000000000000
          Width = 188.976377950000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 529.134200000000000000
          Top = 102.047310000000000000
          Width = 83.149598980000000000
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
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 612.283860000000000000
          Top = 102.047310000000000000
          Width = 105.826778980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 17.007874020000000000
        Top = 464.882190000000000000
        Width = 718.110700000000000000
        object Memo27: TfrxMemoView
          Left = 340.157700000000000000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleAllTara."KolP">,MasterData2)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 423.307360000000000000
          Width = 105.826840000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleAllTara."SumP">,MasterData2)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 151.181200000000000000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleAllTara."KolR">,MasterData2)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 234.330860000000000000
          Width = 105.826840000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleAllTara."SumR">,MasterData2)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 529.134200000000000000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleAllTara."KolSaldo">,MasterData2)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 612.283860000000000000
          Width = 105.826840000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleAllTara."SumSaldo">,MasterData2)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Width = 151.181200000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1056#1038#1056#8226#1056#8220#1056#1115)
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 15.118110240000000000
        Top = 241.889920000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDSSaldoPostSaleTara
        DataSetName = 'frxDBDSSaldoPostSaleTara'
        RowCount = 0
        Stretched = True
        object Memo13: TfrxMemoView
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'NameTara'
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."NameTara"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 340.157700000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'KolP'
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."KolP"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 423.307360000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'SumP'
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."SumP"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 151.181200000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'KolR'
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."KolR"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 234.330860000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'SumR'
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."SumR"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 529.134200000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'KolSaldo'
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."KolSaldo"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 612.283860000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'SumSaldo'
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."SumSaldo"]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 200.315090000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBDSSaldoPostSaleTara."Address"'
        KeepChild = True
        object Memo12: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold, fsItalic]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleTara."Address"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 17.007874015748000000
        Top = 279.685220000000000000
        Width = 718.110700000000000000
        object Memo20: TfrxMemoView
          Left = 340.157700000000000000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleTara."KolP">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 423.307360000000000000
          Width = 105.826840000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleTara."SumP">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 151.181200000000000000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleTara."KolR">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 234.330860000000000000
          Width = 105.826840000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleTara."SumR">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 529.134200000000000000
          Width = 83.149660000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleTara."KolSaldo">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 612.283860000000000000
          Width = 105.826840000000000000
          Height = 17.007874020000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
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
            '[SUM(<frxDBDSSaldoPostSaleTara."SumSaldo">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Width = 151.181200000000000000
          Height = 17.007874015748000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1056#1118#1056#1115#1056#8220#1056#1115)
          ParentFont = False
        end
      end
      object MasterData2: TfrxMasterData
        Height = 15.118120000000000000
        Top = 389.291590000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDSSaldoPostSaleAllTara
        DataSetName = 'frxDBDSSaldoPostSaleAllTara'
        RowCount = 0
        Stretched = True
        object Memo34: TfrxMemoView
          Width = 151.181200000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleAllTara."NameTara"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 340.157700000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleAllTara."KolP"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 423.307360000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleAllTara."SumP"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 151.181200000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleAllTara."KolR"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 234.330860000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleAllTara."SumR"]')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 529.134200000000000000
          Width = 83.149660000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleAllTara."KolSaldo"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 612.283860000000000000
          Width = 105.826840000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSSaldoPostSaleTara
          DataSetName = 'frxDBDSSaldoPostSaleTara'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDSSaldoPostSaleAllTara."SumSaldo"]')
          ParentFont = False
        end
      end
      object Header1: TfrxHeader
        Height = 45.354360000000000000
        Top = 321.260050000000000000
        Width = 718.110700000000000000
        object Memo41: TfrxMemoView
          Top = 7.559059999999990000
          Width = 151.181200000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#176#1057#1026#1056#176)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 340.157700000000000000
          Top = 7.559059999999990000
          Width = 188.976377950000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo43: TfrxMemoView
          Left = 151.181200000000000000
          Top = 26.456710000000000000
          Width = 83.149598980000000000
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
          VAlign = vaCenter
        end
        object Memo44: TfrxMemoView
          Left = 234.330860000000000000
          Top = 26.456710000000000000
          Width = 105.826778980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Left = 151.181200000000000000
          Top = 7.559059999999990000
          Width = 188.976377950000000000
          Height = 18.897650000000000000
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
        object Memo46: TfrxMemoView
          Left = 340.157700000000000000
          Top = 26.456710000000000000
          Width = 83.149598980000000000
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
          VAlign = vaCenter
        end
        object Memo47: TfrxMemoView
          Left = 423.307360000000000000
          Top = 26.456710000000000000
          Width = 105.826778980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 529.134200000000000000
          Top = 7.559059999999990000
          Width = 188.976377950000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#176#1056#187#1057#1034#1056#1169#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 529.134200000000000000
          Top = 26.456710000000000000
          Width = 83.149598980000000000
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
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 612.283860000000000000
          Top = 26.456710000000000000
          Width = 105.826778980000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176', '#1056#1110#1057#1026#1056#1029'.')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object frxDBDSSaldoPostSaleTara: TfrxDBDataset
    UserName = 'frxDBDSSaldoPostSaleTara'
    CloseDataSource = False
    DataSet = quSaldoPostSaleTara
    Left = 64
    Top = 88
  end
  object quSaldoPostSaleAllTara: TRxQuery
    OnCalcFields = quSaldoPostSaleAllTaraCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT  Tara.NameTara,'
      
        '        Sum(KolP) KolP,  Sum(SumP) SumP, Sum(KolR) KolR,  Sum(Su' +
        'mR) SumR'
      'FROM Tara, (SELECT PrihodTara.TaraNo,'
      
        '                                Sum(PrihodTara.Kol) KolP,  Sum(P' +
        'rihodTara.Kol* PrihodTara.Price) SumP,'
      
        '                                convert(numeric(18,3),0) KolR,  ' +
        'convert(numeric(18,6),0) SumR'
      '                         FROM PrihodTara, NaklP'
      
        '                         WHERE PrihodTara.NaklNo = NaklP.NaklNo ' +
        'AND'
      '                               NaklP.DateNakl >= :DateBegin AND'
      '                               NaklP.DateNakl <= :DateEnd   AND'
      '                               %PostsP    AND'
      '                               NaklP.TipTara   = 3          AND'
      '                               NaklP.Buh IN %Buhs'
      '                         GROUP BY PrihodTara.TaraNo'
      '                         UNION ALL'
      '                         SELECT RashodTara.TaraNo,'
      
        '                                convert(numeric(18,3),0) KolP,  ' +
        'convert(numeric(18,6),0) SumP,'
      
        '                                Sum(RashodTara.Kol-ISNULL(Rashod' +
        'Tara.KolBreak,0)+ISNULL(RashodTara.KolAdd,0)'
      
        '                                -ISNULL(RashodTara.KolSub,0) ) K' +
        'olR,'
      
        '                                Sum((RashodTara.Kol-ISNULL(Rasho' +
        'dTara.KolBreak,0)+ISNULL(RashodTara.KolAdd,0)'
      
        '                                -ISNULL(RashodTara.KolSub,0)) * ' +
        'RashodTara.Price) SumR'
      '                         FROM RashodTara, NaklR'
      
        '                         WHERE RashodTara.NaklNo   = NaklR.NaklN' +
        'o AND'
      
        '                               NaklR.DateNakl     >= :DateBegin ' +
        '  AND'
      
        '                               NaklR.DateNakl     <= :DateEnd   ' +
        '  AND'
      '                               %PostsR      AND'
      
        '                               RashodTara.TipTara  = 3          ' +
        '  AND'
      '                               NaklR.Buh IN %Buhs'
      '                         GROUP BY RashodTara.TaraNo ) UnionPR'
      'WHERE'
      '      Tara.TaraNo           = UnionPR.TaraNo'
      'GROUP BY Tara.NameTara'
      'ORDER BY Tara.NameTara')
    Macros = <
      item
        DataType = ftString
        Name = 'PostsP'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = 'Buhs'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = 'PostsR'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 192
    Top = 40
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
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quSaldoPostSaleAllTaraKolSaldo: TFloatField
      FieldKind = fkCalculated
      FieldName = 'KolSaldo'
      Calculated = True
    end
    object quSaldoPostSaleAllTaraSumSaldo: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SumSaldo'
      Calculated = True
    end
    object quSaldoPostSaleAllTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quSaldoPostSaleAllTaraKolP: TBCDField
      FieldName = 'KolP'
      Precision = 32
      Size = 3
    end
    object quSaldoPostSaleAllTaraSumP: TBCDField
      FieldName = 'SumP'
      Precision = 32
      Size = 9
    end
    object quSaldoPostSaleAllTaraKolR: TBCDField
      FieldName = 'KolR'
      Precision = 32
      Size = 3
    end
    object quSaldoPostSaleAllTaraSumR: TBCDField
      FieldName = 'SumR'
      Precision = 32
      Size = 7
    end
  end
  object frxDBDSSaldoPostSaleAllTara: TfrxDBDataset
    UserName = 'frxDBDSSaldoPostSaleAllTara'
    CloseDataSource = False
    DataSet = quSaldoPostSaleAllTara
    Left = 216
    Top = 96
  end
end
