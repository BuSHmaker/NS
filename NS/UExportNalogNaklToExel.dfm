object fmExportNakogNaklToExel: TfmExportNakogNaklToExel
  Left = 348
  Top = 109
  Width = 240
  Height = 183
  Caption = 'ExportToExel_NalogNakl'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object QExport: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NameTovar,EdIzm,Sum(Kol) Kol,PriceOut Price,Post.Name,Ree' +
        'strNalogNaklM.NalogNom,ReestrNalogNaklM.DateReestr'
      'from Rashod,Tovar,ReestrNalogNaklM,ReestrNalogNaklD,Post'
      'where (ReestrNalogNaklD.DocNo=Rashod.NaklNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      --(ReestrNalogNaklM.ReestrNo in (1)) and'
      '      (ReestrNalogNaklM.DateReestr >=:DateBegin)and'
      '      (ReestrNalogNaklM.DateReestr <=:DateEnd )and '
      '      (ReestrNalogNaklM.TipDocNo=2)and'
      '      (ReestrNalogNaklM.PostNo=Post.PostNo)'
      
        'group by NameTovar,EdIzm,PriceOut,Post.Name,ReestrNalogNaklM.Nal' +
        'ogNom,ReestrNalogNaklM.DateReestr'
      'UNION ALL'
      
        'select NameTara NameTovar,'#39#39' EdIzm,Sum(RashodTara.Kol) Kol,Rasho' +
        'dTara.Price Price,Post.Name,ReestrNalogNaklM.NalogNom,ReestrNalo' +
        'gNaklM.DateReestr'
      'from RashodTara,Tara,ReestrNalogNaklM,ReestrNalogNaklD,Post'
      'where (ReestrNalogNaklD.DocNo=RashodTara.NaklNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      --(ReestrNalogNaklM.ReestrNo in (1)) and'
      '      (ReestrNalogNaklM.DateReestr >=:DateBegin)and'
      '      (ReestrNalogNaklM.DateReestr <= :DateEnd)and '
      '      (ReestrNalogNaklM.TipDocNo=2) and'
      '      (ReestrNalogNaklM.PostNo=Post.PostNo)'
      
        'group by NameTara,RashodTara.Price,Post.Name,ReestrNalogNaklM.Na' +
        'logNom,ReestrNalogNaklM.DateReestr'
      'union'
      
        'select cast('#39#1055#1088#1077#1076#1086#1087#1083#1072#1090#1072#39' as VarChar(30)) NameTovar,cast('#39#1075#1088#1085'.'#39' a' +
        's VarChar(5)) EdIzm,1 Kol,PlatP.Summa Price,Post.Name,ReestrNalo' +
        'gNaklM.NalogNom,ReestrNalogNaklM.DateReestr'
      'from PlatP,ReestrNalogNaklM,ReestrNalogNaklD,Post'
      'where (ReestrNalogNaklM.DateReestr >=:DateBegin)and'
      '      (ReestrNalogNaklM.DateReestr <= :DateEnd)and '
      '      --(ReestrNalogNaklM.ReestrNo in (1)) and'
      
        '      (ReestrNalogNaklD.ReestrNo in (ReestrNalogNaklM.ReestrNo))' +
        ' and'
      '      (ReestrNalogNaklM.TipDocNo=5)         and'
      '      (PlatP.Buh=2)                         and'
      '      (ReestrNalogNaklD.DocNo=PlatP.PlatNo) and'
      '      (ReestrNalogNaklM.PostNo=Post.PostNo)'
      'order by NameTovar')
    Macros = <>
    Left = 8
    Top = 8
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DateBegin'
        ParamType = ptInput
        Value = '10.10.2007'
      end
      item
        DataType = ftDateTime
        Name = 'DateEnd'
        ParamType = ptInput
        Value = '10.10.2007'
      end
      item
        DataType = ftDateTime
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = 'DateEnd'
        ParamType = ptInput
      end>
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 39582.497276712970000000
    ReportOptions.LastChange = 39582.520818703710000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 56
    Top = 8
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'frxDBExport'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 209.973333333333300000
      PaperHeight = 296.968333333333300000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      VGuides.Strings = (
        '302,3624'
        '453,5436'
        '548,03185')
      object ReportTitle1: TfrxReportTitle
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Height = 37.795300000000000000
        ParentFont = False
        Top = 18.897650000000000000
        Width = 718.009912533333500000
        object Memo10: TfrxMemoView
          Top = 18.897650000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 302.362400000000000000
          Top = 18.897650000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224#1056#176' '#1056#1105#1056#183#1056#1112#1056#181#1057#1026#1056#181#1056#1029#1056#1105#1057#1039)
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 453.543600000000000000
          Top = 18.897650000000000000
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
            #1056#1113#1056#1109#1056#187#1056#1105#1057#8225#1056#181#1057#1027#1057#8218#1056#1030#1056#1109)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 548.031849999999900000
          Top = 18.897650000000000000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176':')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 718.009912533333500000
        DataSet = frxDBDataset1
        DataSetName = 'frxDBExport'
        RowCount = 0
        Stretched = True
        object Memo1: TfrxMemoView
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'NameTovar'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBExport'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBExport."NameTovar"]')
        end
        object Memo2: TfrxMemoView
          Left = 302.362400000000000000
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'EdIzm'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBExport'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBExport."EdIzm"]')
        end
        object Memo3: TfrxMemoView
          Left = 453.543600000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Kol'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBExport'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBExport."Kol"]')
        end
        object Memo4: TfrxMemoView
          Left = 548.031849999999900000
          Width = 170.078850000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Price'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBExport'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.3f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBExport."Price"]')
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 18.897650000000000000
        Top = 117.165430000000000000
        Width = 718.009912533333500000
        Condition = 'frxDBExport."Name"'
        object Memo5: TfrxMemoView
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          DataField = 'Name'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBExport'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBExport."Name"]')
          ParentFont = False
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 275.905690000000000000
        Width = 718.009912533333500000
      end
      object GroupHeader2: TfrxGroupHeader
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Height = 22.677180000000000000
        ParentFont = False
        Top = 158.740260000000000000
        Width = 718.009912533333500000
        Condition = 'frxDBExport."NalogNom"'
        object Memo6: TfrxMemoView
          Left = 22.677180000000000000
          Width = 204.094620000000000000
          Height = 18.897650000000000000
          DataField = 'NalogNom'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBExport'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBExport."NalogNom"]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 548.031849999999900000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          DataField = 'DateReestr'
          DataSet = frxDBDataset1
          DataSetName = 'frxDBExport'
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBExport."DateReestr"]')
        end
        object Memo8: TfrxMemoView
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1074#8222#8211':')
        end
        object Memo9: TfrxMemoView
          Left = 506.457020000000000000
          Width = 41.574830000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176':')
        end
        object Memo14: TfrxMemoView
          Left = 226.771800000000000000
          Width = 279.685220000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftTop, ftBottom]
        end
      end
      object GroupFooter2: TfrxGroupFooter
        Height = 7.559060000000000000
        Top = 245.669450000000000000
        Width = 718.009912533333500000
      end
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBExport'
    CloseDataSource = False
    DataSet = QExport
    Left = 96
    Top = 8
  end
end
