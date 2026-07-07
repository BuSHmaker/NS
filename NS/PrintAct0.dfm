object fmPrintAct: TfmPrintAct
  Left = 360
  Top = 154
  Width = 364
  Height = 263
  Caption = 'fmPrintAct'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quActTovarD: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ActTovarD.Kol,ActTovarD.PriceIn,ActTovarD.PriceOut,'
      
        '          cast(ActTovarD.PriceIn / (100+TipNDS.TipNDSValue)*100 ' +
        'as float) PriceInWithOutNDS,'
      '         Tovar.EdIzm,VidTov.VidName,'
      '         Tovar.NameTovar,CONVERT(SmallInt,1) Tip,'
      '         ActTovarD.DetailNo'
      
        'from ActTovarD,Tovar left outer join VidTov on (VidTov.VidNo=Tov' +
        'ar.VidNo), TipNDS'
      'where ActTovarD.ActNo=:ActNo                   and'
      '          ActTovarD.TovarNo=Tovar.TovarNo   and'
      '          ActTovarD.TipNDS = TipNDS.TipNDS'
      'union all'
      
        'select ActTovarDTara.Kol,ActTovarDTara.PriceIn,ActTovarDTara.Pri' +
        'ceOut,'
      
        '          cast(ActTovarDTara.PriceIn / (100+TipNDS.TipNDSValue)*' +
        '100 as float) PriceInWithoutNDS,'
      
        '         CONVERT(VarChar(5),'#39#39') EdIzm,CONVERT(VarChar(20),'#39#39') Vi' +
        'dName,'
      '         Tara.NameTara NameTovar,CONVERT(SmallInt,2) Tip,'
      '         ActTovarDTara.DetailNo'
      'from ActTovarDTara,Tara, TipNDS'
      'where ActTovarDTara.ActNo=:ActNo            and'
      '          ActTovarDTara.TaraNo=Tara.TaraNo  and'
      '          ActTovarDTara.TipNDS = TipNDS.TipNDS'
      '   '
      'order by Tip,DetailNo'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Macros = <>
    Left = 56
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ActNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ActNo'
        ParamType = ptInput
      end>
    object quActTovarDKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quActTovarDPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 20
    end
    object quActTovarDPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 2
    end
    object quActTovarDPriceInWithOutNDS: TFloatField
      FieldName = 'PriceInWithOutNDS'
    end
    object quActTovarDEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quActTovarDVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quActTovarDNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quActTovarDTip: TSmallintField
      FieldName = 'Tip'
    end
    object quActTovarDDetailNo: TSmallintField
      FieldName = 'DetailNo'
    end
  end
  object dsActTovarD: TDataSource
    DataSet = quActTovarD
    Left = 56
    Top = 72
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
    ReportOptions.LastChange = 40781.681274837960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 56
    Top = 184
    Datasets = <
      item
        DataSet = frxDBActTovarD
        DataSetName = 'frxDBActTovarD'
      end
      item
        DataSet = frxDBSelfPost
        DataSetName = 'frxDBSelfPost'
      end
      item
        DataSet = fmActTovar.frxDBActTovarM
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
          Top = 60.472479999999990000
          Width = 453.543600000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              '[IIF(<frxDBActTovarM."Tip"> =2,'#39#1056#1106#1056#1108#1057#8218' '#1057#1027#1056#1111#1056#1105#1057#1027#1056#176#1056#1029#1056#1105#1057#1039#39','#39#1056#1106#1056#1108#1057#8218 +
              ' '#1056#1109#1056#1111#1057#1026#1056#1105#1057#8230#1056#1109#1056#1169#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1057#1039' '#1056#1105#1056#183#1056#187#1056#1105#1057#8364#1056#1108#1056#1109#1056#1030#39')] '#1074#8222#8211' [<frxDBActTo' +
              'varM."Nom">] '#1056#1109#1057#8218' [frxDBActTovarM."DateAct"]')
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
            #1056#1113#1056#1109#1056#1169' '#1056#8226#1056#8221#1056#160#1056#1119#1056#1115#1056#1032' :[frxDBSelfPost."OKPO"]')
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
        DataSet = frxDBActTovarD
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
          Top = 56.692949999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#181#1056#1169#1056#181#1056#1029#1056#1105#1057#8224':')
        end
        object Memo29: TfrxMemoView
          Left = 11.338590000000000000
          Top = 83.149659999999990000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107': ')
        end
        object Memo30: TfrxMemoView
          Left = 124.724490000000000000
          Top = 56.692949999999990000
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
          Top = 83.149659999999990000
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
  object frxDBActTovarD: TfrxDBDataset
    UserName = 'frxDBActTovarD'
    CloseDataSource = False
    DataSource = dsActTovarD
    Left = 56
    Top = 120
  end
  object quActTovarM: TQuery
    OnCalcFields = quActTovarMCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ActTovarM.DateAct,ActTovarM.Nom,ActTovarM.Spravka,Sklads.' +
        'SkladName,'
      
        '       SUM(ActTovarD.Kol*ActTovarD.PriceInWithOutNDS) SummaWithO' +
        'utNDS,'
      '       ActTovarM.SummaIn,ActTovarM.Tip'
      'from ActTovarM,Sklads,ActTovarD'
      'where ActTovarM.ActNo=:ActNo and'
      '      ActTovarM.ActNo=ActTovarD.ActNo and'
      '      ActTovarM.OtdelNo=Sklads.SkladNo'
      
        'group by ActTovarM.DateAct,ActTovarM.Nom,ActTovarM.Spravka,Sklad' +
        's.SkladName,ActTovarM.SummaIn,'
      '         ActTovarM.Tip'
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 136
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ActNo'
        ParamType = ptInput
      end>
    object quActTovarMDateAct: TDateTimeField
      FieldName = 'DateAct'
      Origin = 'BASE.ActTovarM.DateAct'
    end
    object quActTovarMNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.ActTovarM.Nom'
      FixedChar = True
      Size = 10
    end
    object quActTovarMSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.ActTovarM.Spravka'
      FixedChar = True
      Size = 100
    end
    object quActTovarMSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quActTovarMSummaWithOutNDS: TFloatField
      FieldName = 'SummaWithOutNDS'
    end
    object quActTovarMSummaIn: TBCDField
      FieldName = 'SummaIn'
      Precision = 18
      Size = 2
    end
    object quActTovarMTip: TSmallintField
      FieldName = 'Tip'
    end
    object quActTovarMNameTip: TStringField
      FieldKind = fkCalculated
      FieldName = 'NameTip'
      Size = 50
      Calculated = True
    end
  end
  object quSelfPost: TQuery
    OnCalcFields = quSelfPostCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NameLong,SurName,FirstName,Patronymic,OKPO'
      'from Post'
      'where PostNo=:PostNo ')
    Left = 136
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quSelfPostSurName: TStringField
      FieldName = 'SurName'
      FixedChar = True
      Size = 50
    end
    object quSelfPostFirstName: TStringField
      FieldName = 'FirstName'
      FixedChar = True
      Size = 30
    end
    object quSelfPostPatronymic: TStringField
      FieldName = 'Patronymic'
      FixedChar = True
      Size = 40
    end
    object quSelfPostDirector: TStringField
      FieldKind = fkCalculated
      FieldName = 'Director'
      Size = 100
      Calculated = True
    end
    object quSelfPostOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 288
    Top = 16
  end
  object frxDBSelfPost: TfrxDBDataset
    UserName = 'frxDBSelfPost'
    CloseDataSource = False
    DataSet = quSelfPost
    Left = 216
    Top = 80
  end
  object frxDBActTovarM: TfrxDBDataset
    UserName = 'frxDBActTovarM'
    CloseDataSource = False
    DataSet = quActTovarM
    Left = 216
    Top = 24
  end
end
