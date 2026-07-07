object fmOtchets5: TfmOtchets5
  Left = 102
  Top = 254
  Width = 872
  Height = 363
  Caption = 'fmOtchets5'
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
    Left = 288
    Top = 8
    Width = 273
    Height = 129
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1080#1073#1099#1083#1080' '#1087#1086' '#1094#1077#1085#1072#1084' '#1080' '#1085#1072#1082#1083#1072#1076#1085#1099#1084
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 292
    Top = 152
    Width = 273
    Height = 129
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1080#1073#1099#1083#1080' '#1087#1086' '#1094#1077#1085#1072#1084' '#1080' '#1087#1072#1088#1090#1085#1077#1088#1072#1084
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 3
    Top = 8
    Width = 273
    Height = 129
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1080#1073#1099#1083#1080' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084' '#1084#1077#1085#1077#1076#1078#1077#1088#1086#1074
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 3
    Top = 152
    Width = 273
    Height = 129
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1080#1073#1099#1083#1080' '#1087#1086' '#1084#1077#1085#1077#1076#1078#1077#1088#1091'  '#1080' '#1082#1086#1083#1086#1085#1082#1077' '#1094#1077#1085
    TabOrder = 3
  end
  object GroupBox5: TGroupBox
    Left = 572
    Top = 16
    Width = 273
    Height = 129
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1080#1073#1099#1083#1080' '#1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1072#1084
    TabOrder = 4
  end
  object GroupBox6: TGroupBox
    Left = 576
    Top = 152
    Width = 265
    Height = 129
    Caption = #1056#1072#1089#1095#1077#1090' '#1087#1088#1080#1073#1099#1083#1080' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084' '#1087#1072#1088#1090#1085#1077#1088#1086#1074
    TabOrder = 5
  end
  object quProfitOnColnPrice: TRxQuery
    OnCalcFields = quProfitOnColnPriceCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT NaklR.NaklNo, Post.Name,'
      '              NaklR.DateNakl,NaklR.Nom,NaklR.Summa,'
      '              ColnPrice.ColnPriceName,'
      
        '              CONVERT(Decimal(18,2),SUM((Rashod.Kol-ISNULL(KolSu' +
        'b,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '               case Rashod.TovarTip'
      '                when 1 then Rashod.PriceOut'
      '                when 2 then Rashod.SurPrice'
      '                when 3 then Rashod.PriceOutFirst'
      '               end)) SumOut,'
      '              CONVERT(Decimal(18,2),'
      
        '              SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0' +
        ')+ISNULL(KolAdd,0))*CASE'
      
        '                       WHEN ISNULL(InfoParty.SurPriceIn,0)<>0 TH' +
        'EN InfoParty.SurPriceIn'
      '                       ELSE InfoParty.PriceIn'
      '                      END)) SumIn'
      'FROM NaklR,Rashod, Post, ColnPrice, InfoParty'
      'WHERE NaklR.DateNakl>=:DateBegin  and'
      '               NaklR.DateNakl<=:DateEnd    and'
      '               NaklR.PostNo=Post.PostNo and'
      '               NaklR.NaklNo=Rashod.NaklNo  and'
      '               NaklR.VidNaklNo in (1,4,5,6) and'
      '               NaklR.Buh<> 4 and'
      '               ColnPrice.ColnPriceNo=Rashod.ColnPrice  and'
      '               Rashod.TovarNo=InfoParty.TovarNo and'
      '               Rashod.PartyNo=InfoParty.PartyNo and'
      '               %_where'
      
        'GROUP BY ColnPrice.ColnPriceNo, NaklR.DateNakl,NaklR.Nom, NaklR.' +
        'NaklNo, Post.Name,NaklR.Summa,'
      '         Rashod.ColnPrice, ColnPrice.ColnPriceName'
      'ORDER BY ColnPriceName, DateNakl, Name'
      ''
      ''
      ''
      ''
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 336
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
      end>
    object quProfitOnColnPriceNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quProfitOnColnPriceName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quProfitOnColnPriceDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quProfitOnColnPriceNom: TIntegerField
      FieldName = 'Nom'
    end
    object quProfitOnColnPriceSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quProfitOnColnPriceColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      FixedChar = True
    end
    object quProfitOnColnPriceNacenka: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka'
      Size = 2
      Calculated = True
    end
    object quProfitOnColnPriceSumProfit: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SumProfit'
      Size = 2
      Calculated = True
    end
    object quProfitOnColnPriceSumOut: TBCDField
      FieldName = 'SumOut'
      Precision = 18
      Size = 2
    end
    object quProfitOnColnPriceSumIn: TBCDField
      FieldName = 'SumIn'
      Precision = 18
      Size = 2
    end
  end
  object dsProfitOnColnPrice: TDataSource
    DataSet = quProfitOnColnPrice
    Left = 448
    Top = 32
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521452997700000000
    ReportOptions.LastChange = 38754.693139074070000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 336
    Top = 88
    Datasets = <
      item
        DataSet = frxDBProfitOnColnPrice
        DataSetName = 'frxDBProfitOnColnPrice'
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
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559059999999999000
          Width = 680.315400000000000000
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
          Top = 52.913420000000000000
          Width = 275.905690000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 317.480520000000000000
          Top = 52.913420000000000000
          Width = 192.756030000000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 317.480520000000000000
          Top = 71.811070000000000000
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
            #1056#1119#1056#1109' '#1056#1030#1057#8230'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 408.189240000000000000
          Top = 71.811070000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1057#1026#1056#1109#1056#183#1056#1029'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 510.236550000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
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
        object Memo8: TfrxMemoView
          Left = 585.827150000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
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
        object Memo18: TfrxMemoView
          Top = 52.913420000000000000
          Width = 41.574830000000000000
          Height = 37.795300000000000000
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
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 170.078850000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBProfitOnColnPrice."ColnPriceName"'
        object Memo9: TfrxMemoView
          Left = 113.385900000000000000
          Width = 548.031850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBProfitOnColnPrice."ColnPriceName"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#1029#1056#1109' '#1056#1111#1056#1109' '#1057#8224#1056#181#1056#1029#1056#181':')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 211.653680000000000000
        Width = 718.110700000000000000
        DataSet = frxDBProfitOnColnPrice
        DataSetName = 'frxDBProfitOnColnPrice'
        RowCount = 0
        object Memo11: TfrxMemoView
          Left = 41.574830000000000000
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnColnPrice."Name"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 317.480520000000000000
          Width = 90.708720000000000000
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
            '[frxDBProfitOnColnPrice."SumIn"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 408.189240000000000000
          Width = 102.047310000000000000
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
            '[frxDBProfitOnColnPrice."SumOut"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 510.236550000000000000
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
            '[frxDBProfitOnColnPrice."Nacenka"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 585.827150000000000000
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
            '[frxDBProfitOnColnPrice."SumProfit"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnColnPrice."Nom"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 253.228510000000000000
        Width = 718.110700000000000000
        object Memo23: TfrxMemoView
          Width = 317.480520000000000000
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
        object Memo25: TfrxMemoView
          Left = 317.480520000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBProfitOnColnPrice."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 408.189240000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnColnPrice."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 585.827150000000000000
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
            '[SUM(<frxDBProfitOnColnPrice."SumProfit">,MasterData1)]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 510.236550000000000000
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
            
              '[IIF(<frxDBProfitOnColnPrice."SumIn"> <> 0,((<SUM(<frxDBProfitOn' +
              'ColnPrice."SumOut">,MasterData1)>/<SUM(<frxDBProfitOnColnPrice."' +
              'SumIn">,MasterData1)>)-1)*100,0)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 332.598640000000000000
        Width = 718.110700000000000000
        object Memo29: TfrxMemoView
          Width = 317.480520000000000000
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
        object Memo3: TfrxMemoView
          Left = 317.480520000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBProfitOnColnPrice."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 408.189240000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnColnPrice."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 585.827150000000000000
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
            '[SUM(<frxDBProfitOnColnPrice."SumProfit">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 510.236550000000000000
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
            
              '[IIF(<frxDBProfitOnColnPrice."SumIn"> <> 0,((<SUM(<frxDBProfitOn' +
              'ColnPrice."SumOut">,MasterData1)>/<SUM(<frxDBProfitOnColnPrice."' +
              'SumIn">,MasterData1)>)-1)*100,0)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBProfitOnColnPrice: TfrxDBDataset
    UserName = 'frxDBProfitOnColnPrice'
    CloseDataSource = False
    DataSource = dsProfitOnColnPrice
    Left = 448
    Top = 88
  end
  object frxReport2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521452997700000000
    ReportOptions.LastChange = 42094.568038194440000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport2GetValue
    Left = 344
    Top = 226
    Datasets = <
      item
        DataSet = frxDBProfitOnColnPricePost
        DataSetName = 'frxDBProfitOnColnPricePost'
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
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559059999999999000
          Width = 680.315400000000000000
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
          Top = 52.913420000000000000
          Width = 275.905690000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#176#1057#1026#1057#8218#1056#1029#1057#8216#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 275.905690000000000000
          Top = 52.913420000000000000
          Width = 204.094620000000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 275.905690000000000000
          Top = 71.811070000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1030#1057#8230'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 377.953000000000000000
          Top = 71.811070000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1057#1026#1056#1109#1056#183#1056#1029'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 480.000310000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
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
        object Memo8: TfrxMemoView
          Left = 555.590910000000000000
          Top = 52.913420000000000000
          Width = 86.929190000000000000
          Height = 37.795300000000000000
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
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 170.078850000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBProfitOnColnPricePost."ColnPriceName"'
        object Memo9: TfrxMemoView
          Width = 642.520100000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBProfitOnColnPricePost."ColnPriceName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 211.653680000000000000
        Width = 718.110700000000000000
        DataSet = frxDBProfitOnColnPricePost
        DataSetName = 'frxDBProfitOnColnPricePost'
        RowCount = 0
        object Memo11: TfrxMemoView
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          DataField = 'Name'
          DataSet = frxDBProfitOnColnPricePost
          DataSetName = 'frxDBProfitOnColnPricePost'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnColnPricePost."Name"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 275.905690000000000000
          Width = 102.047310000000000000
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
            '[frxDBProfitOnColnPricePost."SumIn"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 377.953000000000000000
          Width = 102.047310000000000000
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
            '[frxDBProfitOnColnPricePost."SumOut"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 480.000310000000000000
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
            '[frxDBProfitOnColnPricePost."Nacenka"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 555.590910000000000000
          Width = 86.929190000000000000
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
            '[frxDBProfitOnColnPricePost."SumProfit"]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 253.228510000000000000
        Width = 718.110700000000000000
        object Memo23: TfrxMemoView
          Width = 275.905690000000000000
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
        object Memo25: TfrxMemoView
          Left = 275.905690000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnColnPricePost."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 377.953000000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnColnPricePost."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 555.590910000000000000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBProfitOnColnPricePost."SumProfit">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 480.000310000000000000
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
            
              '[IIF(<SUM(<frxDBProfitOnColnPricePost."SumIn">,MasterData1)> <> ' +
              '0,((<SUM(<frxDBProfitOnColnPricePost."SumOut">,MasterData1)>/<SU' +
              'M(<frxDBProfitOnColnPricePost."SumIn">,MasterData1)>)-1)*100,0)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 332.598640000000000000
        Width = 718.110700000000000000
        object Memo29: TfrxMemoView
          Top = 3.779530000000022000
          Width = 275.905690000000000000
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
        object Memo3: TfrxMemoView
          Left = 275.905690000000000000
          Top = 3.779530000000022000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnColnPricePost."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 377.953000000000000000
          Top = 3.779530000000022000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnColnPricePost."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 480.000310000000000000
          Top = 3.779530000000022000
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
            
              '[IIF(<SUM(<frxDBProfitOnColnPricePost."SumIn">,MasterData1)> <> ' +
              '0,((<SUM(<frxDBProfitOnColnPricePost."SumOut">,MasterData1)>/<SU' +
              'M(<frxDBProfitOnColnPricePost."SumIn">,MasterData1)>)-1)*100,0)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 555.590910000000000000
          Top = 3.779530000000022000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBProfitOnColnPricePost."SumProfit">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBProfitOnColnPricePost: TfrxDBDataset
    UserName = 'frxDBProfitOnColnPricePost'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Name=Name'
      'ColnPriceName=ColnPriceName'
      'SumProfit=SumProfit'
      'Nacenka=Nacenka'
      'SumOut=SumOut'
      'SumIn=SumIn')
    DataSource = dsProfitOnColnPricePost
    Left = 464
    Top = 224
  end
  object dsProfitOnColnPricePost: TDataSource
    DataSet = quProfitOnColnPricePost
    Left = 464
    Top = 176
  end
  object quProfitOnColnPricePost: TRxQuery
    OnCalcFields = quProfitOnColnPricePostCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Name, ColnPriceName, CONVERT(Decimal(18,2),SUM(SumOut)) S' +
        'umOut,'
      '        CONVERT(Decimal(18,2), SUM(SumIn)) SumIn'
      'FROM'
      '('
      'SELECT Post.Name, ColnPrice.ColnPriceName,'
      
        '        CONVERT(Decimal(18,2),SUM((Rashod.Kol-ISNULL(KolSub,0)-I' +
        'SNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '         case Rashod.TovarTip'
      '          when 1 then Rashod.PriceOut'
      '          when 2 then Rashod.SurPrice'
      '          when 3 then Rashod.PriceOutFirst'
      '         end)) SumOut,'
      
        '        CONVERT(Decimal(18,2), SUM((Rashod.Kol-ISNULL(KolSub,0)-' +
        'ISNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '         CASE'
      
        '           WHEN ISNULL(InfoParty.SurPriceIn,0)<>0 THEN InfoParty' +
        '.SurPriceIn'
      '           ELSE  InfoParty.PriceIn'
      '          END)) SumIn'
      'FROM NaklR,Rashod, Post, ColnPrice, InfoParty'
      'WHERE NaklR.DateNakl>=:DateBegin  and'
      '      NaklR.DateNakl<=:DateEnd    and'
      '      NaklR.PostNo=Post.PostNo and'
      '      NaklR.NaklNo=Rashod.NaklNo  and'
      '      NaklR.VidNaklNo in (1,4,5,6) and'
      '      NaklR.Buh<> 4 and'
      '      ColnPrice.ColnPriceNo=Rashod.ColnPrice  and'
      '      Rashod.TovarNo=InfoParty.TovarNo and'
      '      Rashod.PartyNo=InfoParty.PartyNo and'
      '      %_where'
      
        'GROUP BY ColnPrice.ColnPriceNo, Post.Name, ColnPrice.ColnPriceNa' +
        'me'
      ') AS TTTT'
      'GROUP BY  ColnPriceName, Name'
      'ORDER BY  ColnPriceName ,Name'
      ''
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 344
    Top = 176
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
    object quProfitOnColnPricePostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quProfitOnColnPricePostColnPriceName: TStringField
      FieldName = 'ColnPriceName'
      FixedChar = True
    end
    object quProfitOnColnPricePostSumProfit: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SumProfit'
      Size = 2
      Calculated = True
    end
    object quProfitOnColnPricePostNacenka: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka'
      Size = 2
      Calculated = True
    end
    object quProfitOnColnPricePostSumOut: TBCDField
      FieldName = 'SumOut'
      Precision = 18
      Size = 2
    end
    object quProfitOnColnPricePostSumIn: TBCDField
      FieldName = 'SumIn'
      Precision = 18
      Size = 2
    end
  end
  object quProfitOnGroupSotruds: TRxQuery
    OnCalcFields = quProfitOnGroupSotrudsCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT GroupSotrudNo,SotrudName,GroupSotrudName,'
      '              SUM(SumKol) SumKol,'
      '              CONVERT(Decimal(18,2),SUM(SumOut)) SumOut,'
      '              CONVERT(Decimal(18,2),SUM(SumIn)) SumIn,'
      '              CONVERT(Decimal(18,2),SUM(SumInPr)) SumInPr'
      'FROM'
      
        '(SELECT GroupSotrud.GroupSotrudNo,Sotrud.SotrudName,GroupSotrud.' +
        'GroupSotrudName,'
      
        '              CASE WHEN NaklR.VidnaklNo in (1,4,6) THEN SUM(Kol-' +
        'ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)) ELSE 0 END' +
        ' SumKol,'
      
        '              CONVERT(Decimal(18,2),SUM((CASE WHEN NaklR.Vidnakl' +
        'No in (1,4,6) THEN Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0) ELSE 0 END)*'
      '               case Rashod.TovarTip'
      '                when 1 then Rashod.PriceOut'
      '                when 2 then Rashod.SurPrice'
      '                when 3 then Rashod.PriceOutFirst'
      '               end)) SumOut,'
      '              CONVERT(Decimal(18,2),'
      
        '              SUM((CASE WHEN NaklR.VidnaklNo in (1,4,6) THEN Kol' +
        '-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0) ELSE 0 END' +
        ')*CASE'
      
        '                       WHEN ISNULL(InfoParty.SurPriceIn,0)<>0 TH' +
        'EN InfoParty.SurPriceIn'
      '                       ELSE  InfoParty.PriceIn'
      '                      END)) SumIn,'
      '              CONVERT(Decimal(18,2),'
      
        '              SUM((CASE WHEN NaklR.VidnaklNo =5 THEN Kol-ISNULL(' +
        'KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0) ELSE 0 END)*CASE'
      
        '                       WHEN ISNULL(InfoParty.SurPriceIn,0)<>0 TH' +
        'EN InfoParty.SurPriceIn'
      '                       ELSE  InfoParty.PriceIn'
      '                      END)) SumInPr'
      'FROM NaklR,Rashod, Sotrud, GroupSotrud, InfoParty'
      'WHERE NaklR.DateNakl>=:DateBegin  and'
      '      NaklR.DateNakl<=:DateEnd    and'
      '      NaklR.NaklNo=Rashod.NaklNo  and'
      '      NaklR.Buh<> 4 and'
      '      NaklR.SotrudNo=Sotrud.SotrudNo and'
      '      Sotrud.GroupNo = GroupSotrud.GroupSotrudNo and'
      '      Rashod.TovarNo=InfoParty.TovarNo and'
      '      Rashod.PartyNo=InfoParty.PartyNo and'
      '      %_where'
      
        'GROUP BY GroupSotrud.GroupSotrudNo,Sotrud.SotrudName,GroupSotrud' +
        '.GroupSotrudName,NaklR.VidNaklno'
      'UNION ALL'
      
        'SELECT GroupSotrud.GroupSotrudNo,Sotrud.SotrudName,GroupSotrud.G' +
        'roupSotrudName,'
      
        '              (CASE WHEN NaklR.VidnaklNo in (1,4,6) THEN SUM(Kol' +
        '-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0)) ELSE 0 EN' +
        'D) SumKol,'
      
        '              CONVERT(Decimal(18,2),SUM((CASE WHEN NaklR.Vidnakl' +
        'No in (1,4,6) THEN (Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNU' +
        'LL(KolAdd,0)) ELSE 0 END) * RashodTara.Price)) SumOut,'
      
        '              CONVERT(Decimal(18,2),SUM((CASE WHEN NaklR.Vidnakl' +
        'No in (1,4,6) THEN (Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNU' +
        'LL(KolAdd,0)) ELSE 0 END) * RashodTara.Price)) SumIn,'
      
        '              CONVERT(Decimal(18,2),SUM((CASE WHEN NaklR.Vidnakl' +
        'No in (5)     THEN (Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNU' +
        'LL(KolAdd,0)) ELSE 0 END) * RashodTara.Price)) SumInPr'
      'FROM NaklR,RashodTara, Sotrud, GroupSotrud, Tara'
      'WHERE NaklR.DateNakl>=:DateBegin  and'
      '      NaklR.DateNakl<=:DateEnd    and'
      '      NaklR.Buh<> 4 and'
      '      NaklR.NaklNo=RashodTara.NaklNo  and'
      '      NaklR.SotrudNo=Sotrud.SotrudNo and'
      '      Sotrud.GroupNo = GroupSotrud.GroupSotrudNo and'
      '     (RashodTara.TipTara=3)  and'
      '     RashodTara.TaraNo = Tara.TaraNo and'
      '     Tara.TipTaraNo = 1 and'
      '      %_where'
      
        'GROUP BY GroupSotrud.GroupSotrudNo,Sotrud.SotrudName,GroupSotrud' +
        '.GroupSotrudName,NaklR.VidNaklNo) AS TTTT'
      'GROUP BY GroupSotrudNo,SotrudName,GroupSotrudName'
      'ORDER BY GroupSotrudNo,SotrudName')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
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
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quProfitOnGroupSotrudsSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quProfitOnGroupSotrudsGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      FixedChar = True
      Size = 50
    end
    object quProfitOnGroupSotrudsNacenka: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka'
      Size = 2
      Calculated = True
    end
    object quProfitOnGroupSotrudsSumProfit: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SumProfit'
      Size = 2
      Calculated = True
    end
    object quProfitOnGroupSotrudsSumKol: TBCDField
      FieldName = 'SumKol'
      Precision = 32
      Size = 3
    end
    object quProfitOnGroupSotrudsSumOut: TBCDField
      FieldName = 'SumOut'
      Precision = 18
      Size = 2
    end
    object quProfitOnGroupSotrudsSumIn: TBCDField
      FieldName = 'SumIn'
      Precision = 18
      Size = 2
    end
    object quProfitOnGroupSotrudsGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
    end
    object quProfitOnGroupSotrudsSumInPr: TBCDField
      FieldName = 'SumInPr'
      Precision = 18
      Size = 2
    end
  end
  object dsquProfitOnGroupSotruds: TDataSource
    DataSet = quProfitOnGroupSotruds
    Left = 192
    Top = 32
  end
  object frxDBProfitOnGroupSotruds: TfrxDBDataset
    UserName = 'frxDBProfitOnGroupSotruds'
    CloseDataSource = False
    DataSource = dsquProfitOnGroupSotruds
    Left = 192
    Top = 88
  end
  object frxReport3: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521452997700000000
    ReportOptions.LastChange = 42831.385994618050000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport3GetValue
    Left = 64
    Top = 88
    Datasets = <
      item
        DataSet = frxDBProfitOnGroupSotruds
        DataSetName = 'frxDBProfitOnGroupSotruds'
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
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559059999999999000
          Width = 737.008350000000000000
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
          Top = 52.913420000000000000
          Width = 188.976500000000000000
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
        object Memo3: TfrxMemoView
          Left = 188.976500000000000000
          Top = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 283.464750000000000000
          Top = 52.913420000000000000
          Width = 185.196970000000000000
          Height = 18.897650000000000000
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
        object Memo5: TfrxMemoView
          Left = 283.464750000000000000
          Top = 71.811070000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1030#1057#8230'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 374.173470000000000000
          Top = 71.811070000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1169' '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 468.661720000000000000
          Top = 52.913420000000000000
          Width = 60.472480000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '% '#1056#1029#1056#176#1057#8224#1056#181#1056#1029#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo8: TfrxMemoView
          Left = 529.134200000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#177#1057#8249#1056#187#1057#1034)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 604.724800000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#176#1057#1026#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 680.315400000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#177#1057#8249#1056#187#1057#1034' -'
            ' '#1056#1111#1056#1109#1056#1169#1056#176#1057#1026#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 170.078850000000000000
        Width = 755.906000000000000000
        Condition = 'frxDBProfitOnGroupSotruds."GroupSotrudName"'
        object Memo9: TfrxMemoView
          Top = 3.779529999999994000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnGroupSotruds."GroupSotrudName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 215.433210000000000000
        Width = 755.906000000000000000
        DataSet = frxDBProfitOnGroupSotruds
        DataSetName = 'frxDBProfitOnGroupSotruds'
        RowCount = 0
        object Memo11: TfrxMemoView
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnGroupSotruds."SotrudName"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 188.976500000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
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
            '[frxDBProfitOnGroupSotruds."SumKol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 283.464750000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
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
            '[frxDBProfitOnGroupSotruds."SumIn"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 374.173470000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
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
            '[frxDBProfitOnGroupSotruds."SumOut"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 468.661720000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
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
            '[frxDBProfitOnGroupSotruds."Nacenka"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 529.134200000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            '[frxDBProfitOnGroupSotruds."SumProfit"]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataField = 'SumInPr'
          DataSet = frxDBProfitOnGroupSotruds
          DataSetName = 'frxDBProfitOnGroupSotruds'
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
            '[frxDBProfitOnGroupSotruds."SumInPr"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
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
            
              '[<frxDBProfitOnGroupSotruds."SumProfit">-<frxDBProfitOnGroupSotr' +
              'uds."SumInPr">]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 257.008040000000000000
        Width = 755.906000000000000000
        object Memo23: TfrxMemoView
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 188.976500000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 283.464750000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 374.173470000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 468.661720000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."Nacenka">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 529.134200000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumProfit">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumInPr">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBProfitOnGroupSotruds."SumProfit">-<frxDBProfitOnGroup' +
              'Sotruds."SumInPr">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 336.378170000000000000
        Width = 755.906000000000000000
        object Memo29: TfrxMemoView
          Width = 188.976500000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109':')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 188.976500000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 283.464750000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 374.173470000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 468.661720000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."Nacenka">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 529.134199999999900000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumProfit">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 604.724800000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUM(<frxDBProfitOnGroupSotruds."SumInPr">,MasterData1)]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 680.315400000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            
              '[SUM(<frxDBProfitOnGroupSotruds."SumProfit">-<frxDBProfitOnGroup' +
              'Sotruds."SumInPr">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object quProfitOnTovarAndSotruds: TRxQuery
    OnCalcFields = quProfitOnTovarAndSotrudsCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Sotrud.SotrudName,Company.CompanyName,Tovar.NameTovar,'
      
        '              SUM(Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)' +
        '+ISNULL(KolAdd,0)) SumKol,'
      
        '              CONVERT(Decimal(18,2),SUM((Rashod.Kol-ISNULL(KolSu' +
        'b,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '               case Rashod.TovarTip'
      '                when 1 then Rashod.PriceOut'
      '                when 2 then Rashod.SurPrice'
      '                when 3 then Rashod.PriceOutFirst'
      '               end)) SumOut,'
      '              CONVERT(Decimal(18,2),'
      
        '              SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0' +
        ')+ISNULL(KolAdd,0))*CASE'
      
        '                       WHEN ISNULL(InfoParty.SurPriceIn,0)<>0 TH' +
        'EN InfoParty.SurPriceIn'
      '                       ELSE  InfoParty.PriceIn'
      '                      END)) SumIn'
      'FROM NaklR,Rashod,  Sotrud, Tovar, Company,InfoParty'
      'WHERE NaklR.DateNakl>=:DateBegin  and'
      '      NaklR.DateNakl<=:DateEnd    and'
      '      NaklR.NaklNo=Rashod.NaklNo  and'
      '      NaklR.SotrudNo=Sotrud.SotrudNo and'
      '      Rashod.TovarNo = Tovar.TovarNo and'
      '      NaklR.VidNaklNo in (1,4,6) and'
      '      NaklR.Buh<> 4 and'
      '      Company.CompanyNo = Tovar.CompanyNo and'
      '      Rashod.TovarNo=InfoParty.TovarNo and'
      '      Rashod.PartyNo=InfoParty.PartyNo and'
      '      %_where'
      'GROUP BY Sotrud.SotrudName,Company.CompanyName,Tovar.NameTovar'
      'ORDER BY SotrudName,CompanyName,NameTovar'
      ''
      ''
      ''
      ''
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 64
    Top = 168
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
    object quProfitOnTovarAndSotrudsSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quProfitOnTovarAndSotrudsCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quProfitOnTovarAndSotrudsNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quProfitOnTovarAndSotrudsSumKol: TBCDField
      FieldName = 'SumKol'
      Precision = 32
      Size = 3
    end
    object quProfitOnTovarAndSotrudsSumProfit: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SumProfit'
      Size = 2
      Calculated = True
    end
    object quProfitOnTovarAndSotrudsSumIn: TBCDField
      FieldName = 'SumIn'
      Precision = 18
      Size = 2
    end
    object quProfitOnTovarAndSotrudsNacenka: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Nacenka'
      Size = 2
      Calculated = True
    end
    object quProfitOnTovarAndSotrudsSumOut: TBCDField
      FieldName = 'SumOut'
      Precision = 18
      Size = 2
    end
  end
  object dsProfitOnTovarAndSotruds: TDataSource
    DataSet = quProfitOnTovarAndSotruds
    Left = 200
    Top = 168
  end
  object frxDBProfitOnTovarAndSotruds: TfrxDBDataset
    UserName = 'frxDBProfitOnTovarAndSotruds'
    CloseDataSource = False
    DataSource = dsProfitOnTovarAndSotruds
    Left = 200
    Top = 224
  end
  object frxReport4: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.521452997690000000
    ReportOptions.LastChange = 38735.601071898150000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport4GetValue
    Left = 64
    Top = 224
    Datasets = <
      item
        DataSet = frxDBProfitOnTovarAndSotruds
        DataSetName = 'frxDBProfitOnTovarAndSotruds'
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
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559059999999999000
          Width = 680.315400000000000000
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
          Top = 52.913420000000000000
          Width = 275.905690000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 275.905690000000000000
          Top = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 37.795300000000000000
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
        object Memo4: TfrxMemoView
          Left = 370.393940000000000000
          Top = 52.913420000000000000
          Width = 192.756030000000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 370.393940000000000000
          Top = 71.811070000000000000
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
            #1056#1119#1056#1109' '#1056#1030#1057#8230'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 461.102660000000000000
          Top = 71.811070000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1057#1026#1056#1109#1056#183#1056#1029'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 563.149970000000100000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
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
        object Memo8: TfrxMemoView
          Left = 638.740570000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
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
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 170.078850000000000000
        Width = 718.009912533333500000
        Condition = 'frxDBProfitOnTovarAndSotruds."SotrudName"'
        object Memo9: TfrxMemoView
          Top = 3.779529999999994000
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnTovarAndSotruds."SotrudName"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 215.433210000000000000
        Width = 718.009912533333500000
        Condition = 'frxDBProfitOnTovarAndSotruds."CompanyName"'
        object Memo10: TfrxMemoView
          Top = 3.779529999999994000
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnTovarAndSotruds."CompanyName"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 260.787570000000000000
        Width = 718.009912533333500000
        DataSet = frxDBProfitOnTovarAndSotruds
        DataSetName = 'frxDBProfitOnTovarAndSotruds'
        RowCount = 0
        object Memo11: TfrxMemoView
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnTovarAndSotruds."NameTovar"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 275.905690000000000000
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
            '[frxDBProfitOnTovarAndSotruds."SumKol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 370.393940000000000000
          Width = 90.708720000000000000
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
            '[frxDBProfitOnTovarAndSotruds."SumIn"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 461.102660000000000000
          Width = 102.047310000000000000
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
            '[frxDBProfitOnTovarAndSotruds."SumOut"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 563.149970000000100000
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
            '[frxDBProfitOnTovarAndSotruds."Nacenka"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 638.740570000000000000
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
            '[frxDBProfitOnTovarAndSotruds."SumProfit"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 302.362400000000000000
        Width = 718.009912533333500000
        object Memo17: TfrxMemoView
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1035':')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 275.905690000000000000
          Width = 94.488250000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 370.393940000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 461.102660000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 563.149970000000100000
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
            '[MIN(<frxDBProfitOnTovarAndSotruds."Nacenka">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 638.740570000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumProfit">,MasterData1)]')
          ParentFont = False
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 343.937230000000000000
        Width = 718.009912533333500000
        object Memo23: TfrxMemoView
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1112#1056#181#1056#1029#1056#181#1056#1169#1056#182#1056#181#1057#1026#1057#1107':')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 275.905690000000000000
          Width = 94.488250000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 370.393940000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 461.102660000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 563.149970000000100000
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
            '[MIN(<frxDBProfitOnTovarAndSotruds."Nacenka">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 638.740570000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumProfit">,MasterData1)]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 18.897650000000000000
        Top = 423.307360000000000000
        Width = 718.009912533333500000
        object Memo29: TfrxMemoView
          Width = 275.905690000000000000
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
        object Memo30: TfrxMemoView
          Left = 275.905690000000000000
          Width = 94.488250000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumKol">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 370.393940000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 461.102660000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 563.149970000000100000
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
            '[MIN(<frxDBProfitOnTovarAndSotruds."Nacenka">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 638.740570000000000000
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
            '[SUM(<frxDBProfitOnTovarAndSotruds."SumProfit">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object quProfitOnPost: TRxQuery
    OnCalcFields = quProfitOnPostCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Company.CompanyName, Tovar.NameTovar, SUM(Rashod.Kol-ISNU' +
        'LL(KolSub,0)-ISNULL(KolBreak,0)+ISNULL(KolAdd,0))  Kol,'
      
        '        CONVERT(Decimal(18,2),SUM((Rashod.Kol-ISNULL(KolSub,0)-I' +
        'SNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '         case Rashod.TovarTip'
      '          when 1 then Rashod.PriceOut'
      '          when 2 then Rashod.SurPrice'
      '          when 3 then Rashod.PriceOutFirst'
      '         end)) SumOut,'
      
        '        CONVERT(Decimal(18,2), SUM((Rashod.Kol-ISNULL(KolSub,0)-' +
        'ISNULL(KolBreak,0)+ISNULL(KolAdd,0))*'
      '         CASE'
      
        '           WHEN ISNULL(InfoParty.SurPriceIn,0)<>0 THEN InfoParty' +
        '.SurPriceIn'
      '           ELSE  InfoParty.PriceIn'
      '          END)) SumIn,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Liters) Liters,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))*Tovar.Weight) Weight,'
      
        '       SUM((Rashod.Kol-ISNULL(KolSub,0)-ISNULL(KolBreak,0)+ISNUL' +
        'L(KolAdd,0))/Tovar.KolPerPak) KolInPak'
      
        'FROM NaklR,Rashod, Tovar  left outer join Company on Tovar.Compa' +
        'nyNo=Company.CompanyNo, InfoParty'
      'WHERE NaklR.DateNakl>=:DateBegin  and'
      '      NaklR.DateNakl<=:DateEnd    and'
      '      NaklR.PostNo= :PostNo and'
      '      NaklR.NaklNo=Rashod.NaklNo  and'
      '      NaklR.VidNaklNo in (1,4,5,6) and'
      '      NaklR.Buh<> 4 and'
      '      Tovar.TovarNo=Rashod.TovarNo  and'
      '      Rashod.TovarNo=InfoParty.TovarNo and'
      '      Rashod.PartyNo=InfoParty.PartyNo and'
      '      %_where'
      'GROUP BY  Company.CompanyName, Tovar.NameTovar'
      'order by Company.CompanyName, Tovar.NameTovar'
      ''
      ''
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 624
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
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quProfitOnPostCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quProfitOnPostNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quProfitOnPostSumOut: TBCDField
      FieldName = 'SumOut'
      Precision = 18
      Size = 2
    end
    object quProfitOnPostSumIn: TBCDField
      FieldName = 'SumIn'
      Precision = 18
      Size = 2
    end
    object quProfitOnPostLiters: TBCDField
      FieldName = 'Liters'
      Precision = 32
      Size = 6
    end
    object quProfitOnPostWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quProfitOnPostKolInPak: TBCDField
      FieldName = 'KolInPak'
      Precision = 32
      Size = 14
    end
    object quProfitOnPostKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quProfitOnPostSumProfit: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SumProfit'
      Calculated = True
    end
    object quProfitOnPostNacenka: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Nacenka'
      Calculated = True
    end
  end
  object frxReport5: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
    ReportOptions.CreateDate = 38727.521452997700000000
    ReportOptions.LastChange = 38887.777220567130000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport5GetValue
    Left = 624
    Top = 90
    Datasets = <
      item
        DataSet = frxDBProfitOnPost
        DataSetName = 'frxDBProfitOnPost'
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
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 18.897650000000000000
          Top = 7.559060000000000000
          Width = 680.315400000000000000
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
          Top = 52.913420000000000000
          Width = 275.905690000000000000
          Height = 37.795300000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1056#1109#1056#1030#1056#176#1057#1026)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 275.905690000000000000
          Top = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 37.795300000000000000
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
        object Memo4: TfrxMemoView
          Left = 370.393940000000000000
          Top = 52.913420000000000000
          Width = 192.756030000000000000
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
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 370.393940000000000000
          Top = 71.811070000000000000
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
            #1056#1119#1056#1109' '#1056#1030#1057#8230'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 461.102660000000000000
          Top = 71.811070000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109' '#1056#1030#1057#8249#1057#8230'. '#1057#8224#1056#181#1056#1029#1056#176#1056#1112)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 563.149970000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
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
        object Memo8: TfrxMemoView
          Left = 638.740570000000000000
          Top = 52.913420000000000000
          Width = 75.590600000000000000
          Height = 37.795300000000000000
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
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 215.433210000000000000
        Width = 718.110700000000000000
        DataSet = frxDBProfitOnPost
        DataSetName = 'frxDBProfitOnPost'
        RowCount = 0
        object Memo11: TfrxMemoView
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          DataField = 'NameTovar'
          DataSet = frxDBProfitOnPost
          DataSetName = 'frxDBProfitOnPost'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnPost."NameTovar"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 275.905690000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = frxDBProfitOnPost
          DataSetName = 'frxDBProfitOnPost'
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
            '[frxDBProfitOnPost."Kol"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 370.393940000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DataSet = frxDBProfitOnPost
          DataSetName = 'frxDBProfitOnPost'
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
            '[frxDBProfitOnPost."SumIn"]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 461.102660000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DataSet = frxDBProfitOnPost
          DataSetName = 'frxDBProfitOnPost'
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
            '[frxDBProfitOnPost."SumOut"]')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 563.149970000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBProfitOnPost
          DataSetName = 'frxDBProfitOnPost'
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
            '[frxDBProfitOnPost."Nacenka"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 638.740570000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBProfitOnPost
          DataSetName = 'frxDBProfitOnPost'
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
            '[frxDBProfitOnPost."SumProfit"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 22.677180000000000000
        Top = 340.157700000000000000
        Width = 718.110700000000000000
        object Memo29: TfrxMemoView
          Top = 3.779530000000020000
          Width = 275.905690000000000000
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
        object Memo27: TfrxMemoView
          Left = 275.905690000000000000
          Top = 3.779530000000000000
          Width = 94.488250000000000000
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
            '[SUM(<frxDBProfitOnPost."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 370.393940000000000000
          Top = 3.779530000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBProfitOnPost."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 461.102660000000000000
          Top = 3.779530000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnPost."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 638.740570000000000000
          Top = 3.779530000000000000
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
            '[SUM(<frxDBProfitOnPost."SumProfit">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 563.149970000000000000
          Top = 3.779530000000000000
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
            
              '[IIF(<SUM(<frxDBProfitOnPost."SumIn">,MasterData1)> <> 0,((<SUM(' +
              '<frxDBProfitOnPost."SumOut">,MasterData1)>/<SUM(<frxDBProfitOnPo' +
              'st."SumIn">,MasterData1)>)-1)*100,0)]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 170.078850000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBProfitOnPost."CompanyName"'
        object Memo10: TfrxMemoView
          Top = 3.779530000000000000
          Width = 714.331170000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[frxDBProfitOnPost."CompanyName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 22.677180000000000000
        Top = 257.008040000000000000
        Width = 718.110700000000000000
        object Memo23: TfrxMemoView
          Width = 275.905690000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1111#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1035':')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 275.905690000000000000
          Width = 94.488250000000000000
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
            '[SUM(<frxDBProfitOnPost."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 370.393940000000000000
          Width = 90.708720000000000000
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
            '[SUM(<frxDBProfitOnPost."SumIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 461.102660000000000000
          Width = 102.047310000000000000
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
            '[SUM(<frxDBProfitOnPost."SumOut">,MasterData1)]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 638.740570000000000000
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
            '[SUM(<frxDBProfitOnPost."SumProfit">,MasterData1)]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 563.149970000000000000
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
            
              '[IIF(<SUM(<frxDBProfitOnPost."SumIn">,MasterData1)> <> 0,((<SUM(' +
              '<frxDBProfitOnPost."SumOut">,MasterData1)>/<SUM(<frxDBProfitOnPo' +
              'st."SumIn">,MasterData1)>)-1)*100,0)]')
          ParentFont = False
        end
      end
    end
  end
  object frxDBProfitOnPost: TfrxDBDataset
    UserName = 'frxDBProfitOnPost'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CompanyName=CompanyName'
      'NameTovar=NameTovar'
      'SumOut=SumOut'
      'SumIn=SumIn'
      'Liters=Liters'
      'Weight=Weight'
      'KolInPak=KolInPak'
      'Kol=Kol'
      'SumProfit=SumProfit'
      'Nacenka=Nacenka')
    DataSource = dsProfitOnPost
    Left = 744
    Top = 88
  end
  object dsProfitOnPost: TDataSource
    DataSet = quProfitOnPost
    Left = 744
    Top = 40
  end
  object spProfitOnGroupPost: TStoredProc
    OnCalcFields = spProfitOnGroupPostCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ProfitOnGroupPost'
    Left = 608
    Top = 176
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
        Name = '@Buhs'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftString
        Name = '@GroupPost'
        ParamType = ptInput
        Value = '(0)'
      end
      item
        DataType = ftInteger
        Name = '@Tip'
        ParamType = ptInput
      end>
    object spProfitOnGroupPostGroupPostName: TStringField
      FieldName = 'GroupPostName'
      FixedChar = True
      Size = 50
    end
    object spProfitOnGroupPostCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spProfitOnGroupPostKolGift: TBCDField
      FieldName = 'KolGift'
      Precision = 32
      Size = 3
    end
    object spProfitOnGroupPostKolSale: TBCDField
      FieldName = 'KolSale'
      Precision = 32
      Size = 3
    end
    object spProfitOnGroupPostSumGift: TBCDField
      FieldName = 'SumGift'
      Precision = 32
      Size = 2
    end
    object spProfitOnGroupPostSumSale: TBCDField
      FieldName = 'SumSale'
      Precision = 32
      Size = 2
    end
    object spProfitOnGroupPostSumSaleIn: TBCDField
      FieldName = 'SumSaleIn'
      Precision = 32
      Size = 2
    end
    object spProfitOnGroupPostProfit: TBCDField
      FieldName = 'Profit'
      Precision = 32
      Size = 2
    end
    object spProfitOnGroupPostNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spProfitOnGroupPostPercent: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Percent'
      Calculated = True
    end
  end
  object dsProfitOnGroupPost: TDataSource
    DataSet = spProfitOnGroupPost
    Left = 712
    Top = 176
  end
  object frxDBProfitOnGroupPost: TfrxDBDataset
    UserName = 'frxDBProfitOnGroupPost'
    CloseDataSource = False
    DataSource = dsProfitOnGroupPost
    Left = 608
    Top = 232
  end
  object frxReport6: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 42489.450935694410000000
    ReportOptions.LastChange = 42489.617444004630000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport6GetValue
    Left = 712
    Top = 232
    Datasets = <
      item
        DataSet = frxDBProfitOnGroupPost
        DataSetName = 'frxDBProfitOnGroupPost'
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
        object Memo25: TfrxMemoView
          Width = 718.110700000000000000
          Height = 22.677180000000000000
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
      end
      object PageHeader1: TfrxPageHeader
        Height = 37.795300000000000000
        Top = 64.252010000000000000
        Width = 718.110700000000000000
        object Memo9: TfrxMemoView
          Left = 147.401670000000000000
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#182#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo10: TfrxMemoView
          Left = 147.401670000000000000
          Top = 18.897650000000000000
          Width = 79.370130000000000000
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
          Left = 226.771800000000000000
          Top = 18.897650000000000000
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
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 313.700990000000000000
          Top = 18.897650000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1030#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Width = 147.401670000000000000
          Height = 37.795300000000000000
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
        object Memo14: TfrxMemoView
          Left = 464.882190000000000000
          Top = 18.897650000000000000
          Width = 79.370130000000000000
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
        object Memo15: TfrxMemoView
          Left = 544.252320000000000000
          Top = 18.897650000000000000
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
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1056#1030#1057#8230#1056#1109#1056#1169)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 464.882190000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1056#176#1057#1026#1056#1108#1056#1105)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 631.181510000000000000
          Width = 86.929190000000000000
          Height = 37.795300000000000000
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
        object Memo36: TfrxMemoView
          Left = 400.630180000000000000
          Top = 18.897650000000000000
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
            '% '#1056#1029#1056#176#1057#8224)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 718.110700000000000000
        DataSet = frxDBProfitOnGroupPost
        DataSetName = 'frxDBProfitOnGroupPost'
        RowCount = 0
        object Memo2: TfrxMemoView
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."CompanyName"]')
        end
        object Memo3: TfrxMemoView
          Left = 147.401670000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."KolSale"]')
        end
        object Memo4: TfrxMemoView
          Left = 464.882190000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."KolGift"]')
        end
        object Memo5: TfrxMemoView
          Left = 226.771800000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."SumSale"]')
        end
        object Memo6: TfrxMemoView
          Left = 544.252320000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."SumGift"]')
        end
        object Memo7: TfrxMemoView
          Left = 313.700990000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."SumSaleIn"]')
        end
        object Memo8: TfrxMemoView
          Left = 631.181510000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."Profit"]')
        end
        object Memo33: TfrxMemoView
          Left = 400.630180000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataField = 'Percent'
          DataSet = frxDBProfitOnGroupPost
          DataSetName = 'frxDBProfitOnGroupPost'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."Percent"]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 162.519790000000000000
        Width = 718.110700000000000000
        Condition = 'frxDBProfitOnGroupPost."GroupPostName"'
        object Memo1: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBProfitOnGroupPost."GroupPostName"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Height = 18.897650000000000000
        Top = 245.669450000000000000
        Width = 718.110700000000000000
        object Memo18: TfrxMemoView
          Left = 147.401670000000000000
          Width = 79.370130000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."KolSale">,MasterData1)]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109' '#1056#1111#1056#1109' '#1056#1110#1057#1026#1057#1107#1056#1111#1056#1111#1056#181':  ')
        end
        object Memo20: TfrxMemoView
          Left = 226.771800000000000000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."SumSale">,MasterData1)]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 313.700990000000000000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."SumSaleIn">,MasterData1)]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 464.882190000000000000
          Width = 79.370130000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."KolGift">,MasterData1)]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 544.252320000000000000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."SumGift">,MasterData1)]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 631.181510000000000000
          Width = 86.929190000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."Profit">,MasterData1)]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 400.630180000000000000
          Width = 64.252010000000000000
          Height = 18.897650000000000000
          DataSet = frxDBProfitOnGroupPost
          DataSetName = 'frxDBProfitOnGroupPost'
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
            
              '[IIF(SUM(<frxDbProfitOnGroupPost."SumSaleIn">,MasterData1)=0,0,(' +
              'SUM(<frxDbProfitOnGroupPost."SumSale">,MasterData1)/SUM(<frxDbPr' +
              'ofitOnGroupPost."SumSaleIn">,MasterData1)*100-100))]')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        Height = 22.677180000000000000
        Top = 287.244280000000000000
        Width = 718.110700000000000000
        object Memo26: TfrxMemoView
          Left = 147.401670000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."KolSale">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo27: TfrxMemoView
          Width = 147.401670000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clMaroon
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
        object Memo28: TfrxMemoView
          Left = 226.771800000000000000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."SumSale">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 313.700990000000000000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."SumSaleIn">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo30: TfrxMemoView
          Left = 464.882190000000000000
          Width = 79.370130000000000000
          Height = 22.677180000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."KolGift">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 544.252320000000000000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."SumGift">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 631.181510000000000000
          Width = 86.929190000000000000
          Height = 22.677180000000000000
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
            '[SUM(<frxDBProfitOnGroupPost."Profit">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo35: TfrxMemoView
          Left = 400.630180000000000000
          Width = 64.252010000000000000
          Height = 22.677180000000000000
          DataSet = frxDBProfitOnGroupPost
          DataSetName = 'frxDBProfitOnGroupPost'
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
            
              '[IIF(SUM(<frxDbProfitOnGroupPost."SumSaleIn">,MasterData1)=0,0,(' +
              'SUM(<frxDbProfitOnGroupPost."SumSale">,MasterData1)/SUM(<frxDbPr' +
              'ofitOnGroupPost."SumSaleIn">,MasterData1)*100-100))]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
end
