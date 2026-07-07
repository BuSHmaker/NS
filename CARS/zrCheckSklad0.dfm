object zpCheckSklad: TzpCheckSklad
  Left = 161
  Top = 248
  Width = 660
  Height = 502
  Caption = 'zpCheckSklad'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 16
  object ZReport1: TZReport
    Left = 9
    Top = 99
    Width = 163
    Height = 70
    DataSet = quRashod
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PreviewMode = zpmWholeReport
    PrintIfEmpty = True
    BeforePrint = ZReport1BeforePrint
    Minimized = True
    object zrvNameTovar: TZRField
      Format.Width = 51
      DataField = 'NameTovar'
      DataSet = quRashod
    end
    object zrvEdIzm: TZRField
      Format.Width = 5
      DataField = 'EdIzm'
      DataSet = quRashod
    end
    object zrvKolPerPak: TZRField
      Format.Width = 10
      DataField = 'KolPerPak'
      DataSet = quRashod
    end
    object zrvVidName: TZRField
      Format.Width = 30
      DataField = 'PlaceDisl'
      DataSet = quRashod
    end
    object zrvCompanyName: TZRField
      Format.Width = 20
      DataField = 'CompanyName'
      DataSet = quRashod
    end
    object zrvKol: TZRField
      Format.Width = 19
      DataField = 'Kol'
      DataSet = quRashod
    end
    object zrvPriceOut: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'PriceOut'
      DataSet = quRashod
    end
    object zrvTovarNo: TZRField
      Format.Width = 10
      DataField = 'TovarNo'
      DataSet = quRashod
    end
    object zrvKolPak: TZRExpression
      OnGetValue = zrvKolPakGetValue
    end
    object zrvSkladNo: TZRField
      Format.Width = 10
      DataField = 'SkladNo'
      DataSet = quRashod
    end
    object zrvSkladName: TZRField
      Format.Width = 20
      DataSet = quRashod
    end
    object zrvDateNakl: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object zrvNom: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quNaklR
    end
    object zrvNameLong: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quNaklR
    end
    object zrvAddress: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quNaklR
    end
    object zrvBuh: TZRExpression
      OnGetValue = zrvBuhGetValue
    end
    object zrvServiceName: TZRField
      Format.Width = 15
      DataField = 'ServiceName'
      DataSet = quNaklR
    end
    object zrvSumma: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'Summa'
      DataSet = quNaklR
    end
    object zrvSumKolPak: TZRExpression
      Format.DisplayMask = '0'
      OnGetValue = zrvSumKolPakGetValue
    end
    object zrvSummaLine: TZRField
      Format.Width = 38
      DataField = 'SummaLine'
      DataSet = quRashod
    end
    object zrvSummaFooter: TZRAggregator
      Format.DisplayMask = '0.00'
      Format.Width = 38
      Variable = zrvSummaLine
    end
    object zrvSumKol: TZRAggregator
      Format.DisplayMask = '0.000'
      Format.Width = 19
      Variable = zrvKol
    end
    object zrvSummaKOplat: TZRExpression
      Format.DisplayMask = '0.00'
      OnGetValue = zrvSummaKOplatGetValue
    end
    object zrvBarCode0: TZRField
      Format.Width = 30
      DataField = 'BarCode'
      DataSet = quRashod
    end
    object zrvZakazchik: TZRField
      Format.Width = 50
      DataField = 'PointName'
      DataSet = quPoint
    end
    object zrvExpDate: TZRField
      Format.BlankIfZero = True
      Format.DisplayMask = 'dd.mm.yy'
      Format.Width = 18
      DataField = 'ExpDate'
      DataSet = quRashod
    end
    object zrvKOpl: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'SummaDolg'
      DataSet = quNaklR
    end
    object ZReport1Group: TZRGroup
      Variable = zrvSkladNo
    end
    object ZReport1Header: TZRBand
      Left = 2
      Top = 11
      Width = 160
      Height = 3
      Stretch = False
      BandType = zbtHeader
      object ZRLabel16: TZRLabel
        Left = 31
        Top = 0
        Width = 16
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel16'
        Variable = zrvDateNakl
      end
      object ZRLabel17: TZRLabel
        Left = 5
        Top = 0
        Width = 14
        Height = 1
        Caption = #1063#1077#1082' '#1085#1072' '#1089#1082#1083#1072#1076' N'
      end
      object ZRLabel18: TZRLabel
        Left = 19
        Top = 0
        Width = 8
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel18'
        Variable = zrvNom
      end
      object ZRLabel19: TZRLabel
        Left = 28
        Top = 0
        Width = 3
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel20: TZRLabel
        Left = 5
        Top = 1
        Width = 11
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
      end
      object ZRLabel21: TZRLabel
        Left = 17
        Top = 1
        Width = 92
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel21'
        Variable = zrvNameLong
      end
      object ZRLabel22: TZRLabel
        Left = 5
        Top = 2
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089
      end
      object ZRLabel23: TZRLabel
        Left = 14
        Top = 2
        Width = 51
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel23'
        Variable = zrvAddress
      end
      object ZRLabel28: TZRLabel
        Left = 0
        Top = 0
        Width = 4
        Height = 1
        Caption = 'ZRLabel28'
        Variable = zrvBuh
      end
      object ZRLabel29: TZRLabel
        Left = 85
        Top = 0
        Width = 18
        Height = 1
        Caption = 'ZRLabel29'
        Variable = zrvServiceName
      end
      object ZRLabel41: TZRLabel
        Left = 49
        Top = 0
        Width = 8
        Height = 1
        Enabled = False
        FontStyles = [zfsBold]
        Caption = #1050#1054#1055#1048#1071'!'
      end
      object ZRLtime: TZRLabel
        Left = 108
        Top = 0
        Width = 21
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLTime'
      end
      object ZRLabel86: TZRLabel
        Left = 57
        Top = 0
        Width = 27
        Height = 1
        Caption = 'ZRLabel29'
        Variable = zrvZakazchik
      end
    end
    object ZReport1ColumnHeader: TZRBand
      Left = 2
      Top = 14
      Width = 160
      Height = 3
      Stretch = False
      BandType = zbtColumnHeader
      object ZRLabel7: TZRLabel
        Left = 0
        Top = 0
        Width = 5
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #8470
      end
      object ZRLabel8: TZRLabel
        Left = 5
        Top = 0
        Width = 6
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1050#1086#1076
      end
      object ZRLabel9: TZRLabel
        Left = 23
        Top = 0
        Width = 51
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      end
      object ZRLabel10: TZRLabel
        Left = 74
        Top = 0
        Width = 14
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
      end
      object ZRLabel11: TZRLabel
        Left = 88
        Top = 0
        Width = 8
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1045#1076#1080#1085#1080#1094
      end
      object ZRLabel13: TZRLabel
        Left = 11
        Top = 0
        Width = 12
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1052#1077#1089#1090#1086
      end
      object ZRLabel14: TZRLabel
        Left = 96
        Top = 0
        Width = 11
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1059#1087#1072#1082#1086#1074#1086#1082
      end
      object ZRLabel84: TZRLabel
        Left = 106
        Top = 0
        Width = 15
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
      end
      object ZRLabel87: TZRLabel
        Left = 121
        Top = 0
        Width = 9
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1043#1086#1076#1077#1085#1044#1086
      end
    end
    object ZReport1Detail: TZRBand
      Left = 2
      Top = 17
      Width = 160
      Height = 1
      Stretch = True
      BandType = zbtDetail
      object ZRLabel1: TZRLabel
        Left = 23
        Top = 0
        Width = 51
        Height = 1
        Frame.Left = 1
        AutoSize = zasHeight
        Caption = 'ZRLabel1'
        Variable = zrvNameTovar
        WordWrap = True
      end
      object ZRLabel2: TZRLabel
        Left = 11
        Top = 0
        Width = 12
        Height = 1
        Frame.Left = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = 'ZRLabel2'
        Variable = zrvVidName
      end
      object ZRLabel3: TZRLabel
        Left = 5
        Top = 0
        Width = 6
        Height = 1
        Frame.Left = 1
        Caption = 'ZRLabel3'
        Variable = zrvTovarNo
      end
      object ZRLabel4: TZRLabel
        Left = 74
        Top = 0
        Width = 14
        Height = 1
        Frame.Left = 1
        Caption = 'ZRLabel4'
        Variable = zrvCompanyName
      end
      object ZRLabel5: TZRLabel
        Left = 88
        Top = 0
        Width = 8
        Height = 1
        Frame.Left = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Caption = 'ZRLabel5'
        Variable = zrvKol
      end
      object ZRSystemLabel1: TZRSystemLabel
        Left = 0
        Top = 0
        Width = 5
        Height = 1
        Frame.Left = 1
        DataKind = zsdRecordNumber
      end
      object ZRLabel15: TZRLabel
        Left = 96
        Top = 0
        Width = 11
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel15'
        Variable = zrvKolPak
      end
      object ZRLabel85: TZRLabel
        Left = 106
        Top = 0
        Width = 15
        Height = 1
        Frame.Left = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel6'
        Variable = zrvBarCode0
      end
      object ZRLabel88: TZRLabel
        Left = 121
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel6'
        Variable = zrvExpDate
      end
    end
    object ZReport1GroupFooter: TZRBand
      Left = 2
      Top = 18
      Width = 160
      Height = 1
      Stretch = False
      BandType = zbtGroupFooter
      GroupOrder = 0
      object ZRFrameLine2: TZRFrameLine
        Left = 0
        Top = 0
        Width = 130
        Height = 1
        Frame.Top = 1
      end
    end
    object ZReport1Footer: TZRBand
      Left = 2
      Top = 19
      Width = 160
      Height = 12
      Stretch = False
      BandType = zbtFooter
      object ZRLabel24: TZRLabel
        Left = 11
        Top = 8
        Width = 20
        Height = 1
        Caption = #1057#1076#1072#1083'______________'
      end
      object ZRLabel25: TZRLabel
        Left = 60
        Top = 8
        Width = 22
        Height = 1
        Caption = #1055#1088#1080#1085#1103#1083'______________'
      end
      object ZRLabel26: TZRLabel
        Left = 11
        Top = 5
        Width = 23
        Height = 1
        Caption = #1056#1072#1079#1088#1077#1096#1080#1083'______________'
      end
      object ZRLabel27: TZRLabel
        Left = 60
        Top = 5
        Width = 33
        Height = 1
        Caption = #1055#1088#1080#1085#1103#1083' '#1082' '#1076#1086#1089#1090#1072#1074#1082#1077'______________'
      end
      object ZRLabel30: TZRLabel
        Left = 37
        Top = 1
        Width = 18
        Height = 1
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1077#1076#1080#1085#1080#1094
      end
      object ZRLabel31: TZRLabel
        Left = 49
        Top = 2
        Width = 6
        Height = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel33: TZRLabel
        Left = 55
        Top = 2
        Width = 13
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Caption = 'ZRLabel33'
        Variable = zrvSumma
      end
      object ZRTotalLabel1: TZRTotalLabel
        Left = 55
        Top = 1
        Width = 13
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReport1
        Variable = zrvSumKol
      end
      object ZRLabel34: TZRLabel
        Left = 107
        Top = 1
        Width = 14
        Height = 4
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = 'ZRLabel34'
        Variable = zrvSumKolPak
      end
      object ZRLabel49: TZRLabel
        Left = 43
        Top = 3
        Width = 12
        Height = 1
        Alignment.X = zawRight
        Caption = #1050' '#1086#1087#1083#1072#1090#1077
      end
      object ZRLabel50: TZRLabel
        Left = 55
        Top = 3
        Width = 13
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Caption = 'ZRLabel50'
        Variable = zrvKOpl
      end
    end
  end
  object ZReport2: TZReport
    Left = 15
    Top = 147
    Width = 163
    Height = 21
    DataSet = quRashodTara
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PreviewMode = zpmWholeReport
    Minimized = True
    object zrvNameTara: TZRField
      Format.Width = 30
      DataField = 'NameTara'
      DataSet = quRashodTara
    end
    object zrvKol0: TZRField
      Format.Width = 19
      DataField = 'Kol'
      DataSet = quRashodTara
    end
    object zrvPrice: TZRField
      Format.Width = 19
      DataField = 'Price'
      DataSet = quRashodTara
    end
    object ZReport2Header: TZRBand
      Left = 2
      Top = 11
      Width = 160
      Height = 2
      Stretch = False
      BandType = zbtHeader
      object ZRLabel48: TZRLabel
        Left = 0
        Top = 0
        Width = 91
        Height = 1
        Caption = 'ZRLabel48'
      end
    end
    object ZReport2ColumnHeader: TZRBand
      Left = 2
      Top = 13
      Width = 160
      Height = 3
      Stretch = False
      BandType = zbtColumnHeader
      object ZRLabel45: TZRLabel
        Left = 0
        Top = 0
        Width = 44
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 3
        Frame.Bottom = 1
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      end
      object ZRLabel46: TZRLabel
        Left = 44
        Top = 0
        Width = 12
        Height = 3
        Frame.Top = 1
        Frame.Right = 3
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = #1050#1086#1083'-'#1074#1086
      end
      object ZRLabel47: TZRLabel
        Left = 56
        Top = 0
        Width = 8
        Height = 3
        Frame.Top = 1
        Frame.Right = 3
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = #1062#1077#1085#1072
      end
    end
    object ZReport2Detail: TZRBand
      Left = 2
      Top = 16
      Width = 160
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel42: TZRLabel
        Left = 1
        Top = 0
        Width = 42
        Height = 1
        Caption = 'ZRLabel42'
        Variable = zrvNameTara
      end
      object ZRLabel43: TZRLabel
        Left = 44
        Top = 0
        Width = 11
        Height = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel43'
        Variable = zrvKol0
      end
      object ZRLabel44: TZRLabel
        Left = 56
        Top = 0
        Width = 7
        Height = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel44'
        Variable = zrvPrice
      end
    end
    object ZReport2Footer: TZRBand
      Left = 2
      Top = 17
      Width = 160
      Height = 2
      Stretch = False
      BandType = zbtFooter
      object ZRFrameLine1: TZRFrameLine
        Left = 0
        Top = 0
        Width = 64
        Height = 1
        Frame.Top = 1
      end
    end
  end
  object ZReport3: TZReport
    Left = 67
    Top = 27
    Width = 163
    Height = 60
    DataSet = quDolg
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Minimized = True
    object zrvNom0: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quDolg
    end
    object zrvDateNakl0: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quDolg
    end
    object zrvSummaDolg: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'SummaDolg'
      DataSet = quDolg
    end
    object zrvSumSummaDolg: TZRAggregator
      Format.DisplayMask = '0.00'
      Format.Width = 19
      Variable = zrvSummaDolg
    end
    object zrvNameLong0: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quDolg
    end
    object zrvMyNameLong: TZRExpression
      OnGetValue = zrvMyNameLongGetValue
    end
    object ZReport3Header: TZRBand
      Left = 2
      Top = 11
      Width = 160
      Height = 5
      Stretch = False
      BandType = zbtHeader
      object ZRFrameLine6: TZRFrameLine
        Left = 0
        Top = 0
        Width = 50
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine7: TZRFrameLine
        Left = 50
        Top = 0
        Width = 50
        Height = 5
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel71: TZRLabel
        Left = 1
        Top = 1
        Width = 48
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1050#1086#1087#1080#1103' '#1095#1077#1082#1072
      end
      object ZRLabel72: TZRLabel
        Left = 1
        Top = 2
        Width = 11
        Height = 1
        Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
      end
      object ZRLabel73: TZRLabel
        Left = 1
        Top = 3
        Width = 11
        Height = 1
        Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
      end
      object ZRLabel74: TZRLabel
        Left = 13
        Top = 2
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvMyNameLong
      end
      object ZRLabel75: TZRLabel
        Left = 13
        Top = 3
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvNameLong0
      end
      object ZRLabel76: TZRLabel
        Left = 50
        Top = 2
        Width = 11
        Height = 1
        Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
      end
      object ZRLabel77: TZRLabel
        Left = 50
        Top = 3
        Width = 11
        Height = 1
        Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
      end
      object ZRLabel78: TZRLabel
        Left = 62
        Top = 3
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvNameLong0
      end
      object ZRLabel79: TZRLabel
        Left = 62
        Top = 2
        Width = 36
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvMyNameLong
      end
      object ZRLabel80: TZRLabel
        Left = 50
        Top = 1
        Width = 48
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1050#1086#1087#1080#1103' '#1095#1077#1082#1072
      end
    end
    object ZReport3Detail: TZRBand
      Left = 2
      Top = 16
      Width = 160
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel51: TZRLabel
        Left = 0
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Caption = #1053#1072#1082#1083' '#8470
      end
      object ZRLabel52: TZRLabel
        Left = 9
        Top = 0
        Width = 8
        Height = 1
        Caption = 'ZRLabel52'
        Variable = zrvNom0
      end
      object ZRLabel53: TZRLabel
        Left = 17
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel54: TZRLabel
        Left = 20
        Top = 0
        Width = 10
        Height = 1
        Caption = 'ZRLabel54'
        Variable = zrvDateNakl0
      end
      object ZRLabel55: TZRLabel
        Left = 31
        Top = 0
        Width = 6
        Height = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel56: TZRLabel
        Left = 38
        Top = 0
        Width = 11
        Height = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel56'
        Variable = zrvSummaDolg
      end
      object ZRLabel60: TZRLabel
        Left = 49
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Caption = #1053#1072#1082#1083' '#8470
      end
      object ZRLabel61: TZRLabel
        Left = 59
        Top = 0
        Width = 8
        Height = 1
        Caption = 'ZRLabel52'
        Variable = zrvNom0
      end
      object ZRLabel62: TZRLabel
        Left = 67
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel63: TZRLabel
        Left = 70
        Top = 0
        Width = 10
        Height = 1
        Caption = 'ZRLabel54'
        Variable = zrvDateNakl0
      end
      object ZRLabel64: TZRLabel
        Left = 81
        Top = 0
        Width = 6
        Height = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel65: TZRLabel
        Left = 88
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel56'
        Variable = zrvSummaDolg
      end
    end
    object ZReport3Footer: TZRBand
      Left = 2
      Top = 17
      Width = 160
      Height = 6
      Stretch = False
      BandType = zbtFooter
      object ZRFrameLine8: TZRFrameLine
        Left = 49
        Top = 0
        Width = 51
        Height = 6
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine5: TZRFrameLine
        Left = 0
        Top = 0
        Width = 50
        Height = 6
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel57: TZRLabel
        Left = 2
        Top = 1
        Width = 8
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100
      end
      object ZRLabel58: TZRLabel
        Left = 10
        Top = 4
        Width = 19
        Height = 1
        Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100'_________'
      end
      object ZRLabel59: TZRLabel
        Left = 10
        Top = 2
        Width = 19
        Height = 1
        Caption = #1055#1086#1089#1090#1072#1074#1096#1080#1082'__________'
      end
      object ZRLabel66: TZRLabel
        Left = 53
        Top = 2
        Width = 8
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100
      end
      object ZRLabel67: TZRLabel
        Left = 61
        Top = 2
        Width = 19
        Height = 1
        Caption = #1055#1086#1089#1090#1072#1074#1096#1080#1082'__________'
      end
      object ZRLabel68: TZRLabel
        Left = 61
        Top = 4
        Width = 19
        Height = 1
        Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100'_________'
      end
      object ZRTotalLabel3: TZRTotalLabel
        Left = 33
        Top = 1
        Width = 16
        Height = 1
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReport3
        Variable = zrvSumSummaDolg
      end
      object ZRTotalLabel4: TZRTotalLabel
        Left = 83
        Top = 1
        Width = 16
        Height = 1
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReport3
        Variable = zrvSumSummaDolg
      end
      object ZRLabel69: TZRLabel
        Left = 25
        Top = 1
        Width = 8
        Height = 1
        Alignment.X = zawRight
        Caption = #1048#1090#1086#1075#1086':'
      end
      object ZRLabel70: TZRLabel
        Left = 75
        Top = 1
        Width = 8
        Height = 1
        Alignment.X = zawRight
        Caption = #1048#1090#1086#1075#1086':'
      end
    end
  end
  object ZReport4: TZReport
    Left = 19
    Top = 25
    Width = 163
    Height = 70
    DataSet = quPreCheck
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    BeforePrint = ZReport1BeforePrint
    Minimized = True
    object ZRField1: TZRField
      Format.Width = 50
      DataField = 'NameTovar'
      DataSet = quPreCheck
    end
    object ZRField2: TZRField
      Format.Width = 10
      DataField = 'RasNo'
      DataSet = quPreCheck
    end
    object ZRField3: TZRField
      Format.Width = 10
      DataField = 'KolPerPak'
      DataSet = quPreCheck
    end
    object ZRField4: TZRField
      Format.Width = 30
      DataField = 'VidName'
      DataSet = quPreCheck
    end
    object ZRField5: TZRField
      Format.Width = 20
      DataField = 'CompanyName'
      DataSet = quPreCheck
    end
    object ZRField6: TZRField
      Format.Width = 19
      DataField = 'Kol'
      DataSet = quPreCheck
    end
    object ZRField7: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'PriceOut'
      DataSet = quPreCheck
    end
    object ZRField8: TZRField
      Format.Width = 10
      DataField = 'TovarNo'
      DataSet = quPreCheck
    end
    object ZRExpression1: TZRExpression
      OnGetValue = ZRExpression1GetValue
    end
    object ZRField10: TZRField
      Format.Width = 20
      DataField = 'SkladName'
      DataSet = quPreCheck
    end
    object ZRField11: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quPreCheck
    end
    object ZRField12: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quPreCheck
    end
    object ZRField13: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quPreCheck
    end
    object ZRTime: TZRField
      Format.Width = 50
      DataSet = quPreCheck
    end
    object ZRField15: TZRField
      Format.Width = 15
      DataField = 'ServiceName'
      DataSet = quPreCheck
    end
    object ZRField16: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'Summa'
      DataSet = quPreCheck
    end
    object ZRField17: TZRField
      Format.Width = 38
      DataField = 'SummaLine'
      DataSet = quPreCheck
    end
    object ZRAggregator2: TZRAggregator
      Format.Width = 19
      Variable = ZRField6
    end
    object zrvNaklNo: TZRField
      Format.Width = 10
      DataField = 'NaklNo'
      DataSet = quPreCheck
    end
    object zrvTotal: TZRAggregator
      Format.Width = 19
      Variable = ZRField6
    end
    object zrvBarCode: TZRField
      Format.Width = 30
      DataField = 'BarCode'
      DataSet = quPreCheck
    end
    object ZReport4Group: TZRGroup
      Variable = zrvNaklNo
    end
    object ZReport4GroupHeader: TZRBand
      Left = 2
      Top = 11
      Width = 160
      Height = 7
      Stretch = False
      BandType = zbtGroupHeader
      GroupOrder = 0
      object ZRFrameLine14: TZRFrameLine
        Left = -2
        Top = 0
        Width = 121
        Height = 1
        Frame.Top = 1
      end
      object ZRLabel94: TZRLabel
        Left = 48
        Top = 1
        Width = 16
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel16'
        Variable = ZRField11
      end
      object ZRLabel95: TZRLabel
        Left = 5
        Top = 1
        Width = 42
        Height = 1
        Caption = #1055#1088#1077#1076#1074#1072#1088#1080#1090#1077#1083#1100#1085#1099#1081' '#1089#1073#1086#1088#1086#1095#1085#1099#1081' '#1095#1077#1082' '#1085#1072' '#1089#1082#1083#1072#1076' '#1086#1090' '
      end
      object ZRLabel96: TZRLabel
        Left = 5
        Top = 2
        Width = 11
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
      end
      object ZRLabel97: TZRLabel
        Left = 17
        Top = 2
        Width = 47
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel21'
        Variable = ZRField13
      end
      object ZRLabel98: TZRLabel
        Left = 17
        Top = 3
        Width = 51
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel23'
        Variable = ZRTime
      end
      object ZRLabel99: TZRLabel
        Left = 11
        Top = 4
        Width = 15
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1042#1080#1076
      end
      object ZRLabel100: TZRLabel
        Left = 4
        Top = 4
        Width = 7
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1050#1086#1076
      end
      object ZRLabel102: TZRLabel
        Left = 0
        Top = 4
        Width = 4
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #8470
      end
      object ZRLabel104: TZRLabel
        Left = 26
        Top = 4
        Width = 38
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      end
      object ZRLabel114: TZRLabel
        Left = 64
        Top = 4
        Width = 15
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
      end
      object ZRLabel115: TZRLabel
        Left = 79
        Top = 4
        Width = 9
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1045#1076#1080#1085#1080#1094
      end
      object ZRLabel116: TZRLabel
        Left = 88
        Top = 4
        Width = 9
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1062#1077#1085#1072
      end
      object ZRLabel117: TZRLabel
        Left = 97
        Top = 4
        Width = 10
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1059#1087#1072#1082#1086#1074#1086#1082
      end
      object ZRLabel118: TZRLabel
        Left = 112
        Top = 0
        Width = 8
        Height = 1
        Enabled = False
        FontStyles = [zfsBold]
        Caption = #1050#1054#1055#1048#1071'!'
      end
      object ZRLabel119: TZRLabel
        Left = 68
        Top = 1
        Width = 8
        Height = 1
        Caption = 'ZRLabel18'
        Variable = ZRField12
      end
      object ZRLabel120: TZRLabel
        Left = 65
        Top = 1
        Width = 3
        Height = 1
        Caption = 'N'
      end
      object ZRLabel81: TZRLabel
        Left = 5
        Top = 3
        Width = 11
        Height = 1
        Caption = #1040#1076#1088#1077#1089
      end
      object ZRLabel82: TZRLabel
        Left = 107
        Top = 4
        Width = 13
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
      end
    end
    object ZRBand4: TZRBand
      Left = 2
      Top = 18
      Width = 160
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel107: TZRLabel
        Left = 19
        Top = 0
        Width = 45
        Height = 1
        Frame.Left = 1
        AutoSize = zasHeight
        Caption = 'ZRLabel1'
        Variable = ZRField1
        WordWrap = True
      end
      object ZRLabel108: TZRLabel
        Left = 11
        Top = 0
        Width = 8
        Height = 1
        Frame.Left = 1
        AutoSize = zasHeight
        Caption = 'ZRLabel2'
        Variable = ZRField4
      end
      object ZRLabel109: TZRLabel
        Left = 4
        Top = 0
        Width = 7
        Height = 1
        Frame.Left = 1
        AutoSize = zasHeight
        Caption = 'ZRLabel3'
        Variable = ZRField8
      end
      object ZRLabel110: TZRLabel
        Left = 64
        Top = 0
        Width = 15
        Height = 1
        Frame.Left = 1
        AutoSize = zasHeight
        Caption = 'ZRLabel4'
        Variable = ZRField5
      end
      object ZRLabel111: TZRLabel
        Left = 79
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = 'ZRLabel5'
        Variable = ZRField6
      end
      object ZRLabel112: TZRLabel
        Left = 88
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = 'ZRLabel6'
        Variable = ZRField7
      end
      object ZRSystemLabel2: TZRSystemLabel
        Left = 0
        Top = 0
        Width = 4
        Height = 1
        Frame.Left = 1
        AutoSize = zasHeight
        DataKind = zsdRecordNumber
      end
      object ZRLabel113: TZRLabel
        Left = 97
        Top = 0
        Width = 10
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = 'ZRLabel15'
        Variable = ZRExpression1
      end
      object ZRLabel83: TZRLabel
        Left = 107
        Top = 0
        Width = 13
        Height = 1
        Frame.Left = 1
        AutoSize = zasHeight
        Caption = 'ZRLabel6'
        Variable = zrvBarCode
      end
    end
    object ZReport4GroupFooter: TZRBand
      Left = 2
      Top = 19
      Width = 160
      Height = 7
      Stretch = False
      BandType = zbtGroupFooter
      GroupOrder = 0
      object ZRFrameLine12: TZRFrameLine
        Left = 0
        Top = 6
        Width = 121
        Height = 1
        Frame.Top = 1
      end
      object ZRLabel89: TZRLabel
        Left = 62
        Top = 5
        Width = 22
        Height = 1
        Caption = #1055#1088#1080#1085#1103#1083'______________'
      end
      object ZRLabel90: TZRLabel
        Left = 12
        Top = 5
        Width = 23
        Height = 1
        Caption = #1057#1086#1073#1088#1072#1083'______________'
      end
      object ZRTotalLabel6: TZRTotalLabel
        Left = 86
        Top = 2
        Width = 13
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReport4
        Variable = ZRAggregator2
        AfterPrint = ZRTotalLabel6AfterPrint
      end
      object ZRLabel93: TZRLabel
        Left = 66
        Top = 2
        Width = 18
        Height = 1
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1077#1076#1080#1085#1080#1094
      end
      object ZRFrameLine13: TZRFrameLine
        Left = 0
        Top = 0
        Width = 121
        Height = 1
        Frame.Top = 1
      end
    end
  end
  object ZReportKoreshok: TZReport
    Left = 136
    Top = 4
    Width = 133
    Height = 70
    DataSet = spSelectItemHodkaForKoreshok
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Options.LastPageFooter = False
    Minimized = True
    object zrvOrderNo: TZRField
      Format.Width = 10
      DataField = 'OrderNo'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvName: TZRField
      Format.Width = 30
      DataField = 'Name'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvAddress0: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvWorkTime: TZRField
      Format.Width = 50
      DataField = 'WorkTime'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvShortName: TZRField
      Format.Width = 5
      DataField = 'ShortName'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvKolPak0: TZRField
      Format.FloatFormat = ffFixed
      Format.DisplayMask = '0'
      Format.Width = 19
      DataField = 'KolPak'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvWeight: TZRField
      Format.DisplayMask = '0'
      Format.Width = 19
      DataField = 'Weight'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvNakls: TZRField
      Format.Width = 250
      DataField = 'Nakls'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvK: TZRField
      Format.Width = 10
      DataField = 'K'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvS: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'S'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvTotalWeight: TZRAggregator
      Format.DisplayMask = '0'
      Format.Width = 19
      Variable = zrvWeight
    end
    object zrvTotalKolPak: TZRAggregator
      Format.DisplayMask = '0'
      Format.Width = 19
      Variable = zrvKolPak0
    end
    object zrvTotalSumma: TZRAggregator
      Format.DisplayMask = '0.00'
      Format.Width = 19
      Variable = zrvS
    end
    object zrvHodkaNom: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quHodkaM2
    end
    object zrvDateHodka: TZRField
      Format.Width = 18
      DataField = 'DateHodka'
      DataSet = quHodkaM2
    end
    object zrvCarName: TZRField
      Format.Width = 50
      DataField = 'CarName'
      DataSet = quHodkaM2
    end
    object zrvExpeditorName: TZRField
      Format.Width = 50
      DataField = 'ExpeditorName'
      DataSet = quHodkaM2
    end
    object zrvDriverName: TZRField
      Format.Width = 50
      DataField = 'DriverName'
      DataSet = quHodkaM2
    end
    object zrvTotalK: TZRAggregator
      Format.DisplayMask = '0.00'
      Format.Width = 10
      Variable = zrvK
    end
    object zrvKolKeg: TZRField
      Format.Width = 10
      DataField = 'KolKeg'
      DataSet = spSelectItemHodkaForKoreshok
    end
    object zrvTotalKeg: TZRAggregator
      Format.Width = 10
      Variable = zrvKolKeg
    end
    object ZReportKoreshokGroup: TZRGroup
    end
    object ZReportKoreshokGroup0: TZRGroup
    end
    object ZReportKoreshokGroup1: TZRGroup
    end
    object ZReportKoreshokGroup2: TZRGroup
    end
    object ZReportKoreshokHeader: TZRBand
      Left = 2
      Top = 11
      Width = 130
      Height = 5
      Stretch = False
      BandType = zbtHeader
      object ZRLabel91: TZRLabel
        Left = 1
        Top = 0
        Width = 8
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1061#1086#1076#1082#1072' '#8470
      end
      object ZRLabel92: TZRLabel
        Left = 10
        Top = 0
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel92'
        Variable = zrvHodkaNom
      end
      object ZRLabel101: TZRLabel
        Left = 21
        Top = 0
        Width = 2
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1086#1090
      end
      object ZRLabel103: TZRLabel
        Left = 24
        Top = 0
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel103'
        Variable = zrvDateHodka
      end
      object ZRLabel105: TZRLabel
        Left = 1
        Top = 1
        Width = 11
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1040#1074#1090#1086#1084#1086#1073#1080#1083#1100':'
      end
      object ZRLabel106: TZRLabel
        Left = 13
        Top = 1
        Width = 52
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel106'
        Variable = zrvCarName
      end
      object ZRLabel121: TZRLabel
        Left = 1
        Top = 2
        Width = 11
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1069#1082#1089#1087#1077#1076#1080#1090#1086#1088':'
      end
      object ZRLabel122: TZRLabel
        Left = 13
        Top = 2
        Width = 52
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel122'
        Variable = zrvExpeditorName
      end
      object ZRLabel123: TZRLabel
        Left = 1
        Top = 3
        Width = 11
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1042#1086#1076#1080#1090#1077#1083#1100':'
      end
      object ZRLabel124: TZRLabel
        Left = 13
        Top = 3
        Width = 52
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel124'
        Variable = zrvDriverName
      end
    end
    object ZReportKoreshokColumnHeader: TZRBand
      Left = 2
      Top = 16
      Width = 130
      Height = 5
      Stretch = False
      BandType = zbtColumnHeader
      object ZRLabel125: TZRLabel
        Left = 0
        Top = 0
        Width = 4
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #8470
      end
      object ZRLabel126: TZRLabel
        Left = 4
        Top = 0
        Width = 12
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
      end
      object ZRLabel127: TZRLabel
        Left = 16
        Top = 0
        Width = 19
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1040#1076#1088#1077#1089
      end
      object ZRLabel128: TZRLabel
        Left = 35
        Top = 0
        Width = 8
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1042#1088#1077#1084#1103' '#1088#1072#1073#1086#1090#1099
        WordWrap = True
      end
      object ZRLabel129: TZRLabel
        Left = 43
        Top = 0
        Width = 7
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1047#1072#1082#1072#1079'-'#1095#1080#1082
        WordWrap = True
      end
      object ZRLabel130: TZRLabel
        Left = 50
        Top = 0
        Width = 6
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1071#1097#1080#1082
        WordWrap = True
      end
      object ZRLabel131: TZRLabel
        Left = 61
        Top = 0
        Width = 7
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1042#1077#1089
        WordWrap = True
      end
      object ZRLabel132: TZRLabel
        Left = 68
        Top = 0
        Width = 10
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #8470' '#1085#1072#1082#1083'.'
        WordWrap = True
      end
      object ZRLabel133: TZRLabel
        Left = 78
        Top = 0
        Width = 4
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1050
        WordWrap = True
      end
      object ZRLabel134: TZRLabel
        Left = 82
        Top = 0
        Width = 10
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1057#1091#1084#1084#1072
        WordWrap = True
      end
      object ZRLabel135: TZRLabel
        Left = 92
        Top = 0
        Width = 1
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        WordWrap = True
      end
      object ZRLabel137: TZRLabel
        Left = 93
        Top = 0
        Width = 10
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1057#1091#1084#1084#1072' '#1092#1072#1082#1090
        WordWrap = True
      end
      object ZRLabel138: TZRLabel
        Left = 103
        Top = 0
        Width = 9
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1042#1088#1077#1084#1103' '#1087#1088#1080#1073#1099#1090#1080#1103
        WordWrap = True
      end
      object ZRLabel139: TZRLabel
        Left = 112
        Top = 0
        Width = 9
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1042#1088#1077#1084#1103' '#1091#1073#1099#1090#1080#1103
        WordWrap = True
      end
      object ZRLabel140: TZRLabel
        Left = 121
        Top = 0
        Width = 9
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1055#1086#1082'-'#1085#1080#1103' '#1089#1087#1080#1076#1086#1084#1077#1090#1088#1072
        WordWrap = True
      end
      object ZRLabel136: TZRLabel
        Left = 56
        Top = 0
        Width = 5
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahBandCenter
        Caption = #1050#1045#1043
        WordWrap = True
      end
    end
    object ZReportKoreshokDetail: TZRBand
      Left = 2
      Top = 21
      Width = 130
      Height = 2
      Stretch = True
      BandType = zbtDetail
      object ZRLabel144: TZRLabel
        Left = 0
        Top = 0
        Width = 4
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        AutoSize = zasHeight
        Caption = #8470
        Variable = zrvOrderNo
        WordWrap = True
      end
      object ZRLabel145: TZRLabel
        Left = 4
        Top = 0
        Width = 12
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        AutoSize = zasHeight
        Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        Variable = zrvName
        WordWrap = True
      end
      object ZRLabel146: TZRLabel
        Left = 16
        Top = 0
        Width = 19
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        AutoSize = zasHeight
        Caption = #1040#1076#1088#1077#1089
        Variable = zrvAddress0
        WordWrap = True
      end
      object ZRLabel147: TZRLabel
        Left = 35
        Top = 0
        Width = 8
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        AutoSize = zasHeight
        Caption = #1042#1088#1077#1084#1103' '#1088#1072#1073#1086#1090#1099
        Variable = zrvWorkTime
        WordWrap = True
      end
      object ZRLabel148: TZRLabel
        Left = 68
        Top = 0
        Width = 10
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        AutoSize = zasHeight
        Caption = #8470' '#1085#1072#1082#1083'.'
        Variable = zrvNakls
        WordWrap = True
      end
      object ZRLabel149: TZRLabel
        Left = 61
        Top = 0
        Width = 7
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = #1042#1077#1089
        Variable = zrvWeight
        WordWrap = True
      end
      object ZRLabel150: TZRLabel
        Left = 50
        Top = 0
        Width = 6
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = #1071#1097#1080#1082
        Variable = zrvKolPak0
        WordWrap = True
      end
      object ZRLabel151: TZRLabel
        Left = 43
        Top = 0
        Width = 7
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        AutoSize = zasHeight
        Caption = #1047#1072#1082#1072#1079'-'#1095#1080#1082
        Variable = zrvShortName
        WordWrap = True
      end
      object ZRLabel152: TZRLabel
        Left = 78
        Top = 0
        Width = 4
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = #1050
        Variable = zrvK
        WordWrap = True
      end
      object ZRLabel153: TZRLabel
        Left = 82
        Top = 0
        Width = 10
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = #1057#1091#1084#1084#1072
        Variable = zrvS
        WordWrap = True
      end
      object ZRLabel154: TZRLabel
        Left = 92
        Top = 0
        Width = 1
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        AutoSize = zasHeight
        WordWrap = True
      end
      object ZRLabel155: TZRLabel
        Left = 121
        Top = 0
        Width = 9
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        AutoSize = zasHeight
        WordWrap = True
      end
      object ZRLabel159: TZRLabel
        Left = 103
        Top = 0
        Width = 9
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        AutoSize = zasHeight
        WordWrap = True
      end
      object ZRLabel160: TZRLabel
        Left = 112
        Top = 0
        Width = 9
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        AutoSize = zasHeight
        WordWrap = True
      end
      object ZRLabel162: TZRLabel
        Left = 93
        Top = 0
        Width = 10
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        AutoSize = zasHeight
        WordWrap = True
      end
      object ZRLabel161: TZRLabel
        Left = 56
        Top = 0
        Width = 5
        Height = 2
        Align = zalHeight
        Frame.Left = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        AutoSize = zasHeight
        Caption = #1071#1097#1080#1082
        Variable = zrvKolKeg
        WordWrap = True
      end
    end
    object ZReportKoreshokFooter: TZRBand
      Left = 2
      Top = 23
      Width = 130
      Height = 7
      Stretch = False
      BandType = zbtFooter
      object ZRLabel163: TZRLabel
        Left = 28
        Top = 3
        Width = 78
        Height = 1
        FontStyles = [zfsBold]
        Caption = 
          #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' ___________ '#1085#1072' '#1089#1091#1084#1084#1091' ____________ '#1075#1088#1085'.      '#1050#1072#1089#1089#1080#1088' __' +
          '_____________'
      end
      object ZRLabel164: TZRLabel
        Left = 83
        Top = 5
        Width = 23
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1069#1082#1089#1087#1077#1076#1080#1090#1086#1088' _________________'
      end
      object ZRLabel165: TZRLabel
        Left = 0
        Top = 0
        Width = 51
        Height = 2
        Frame.Left = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Caption = #1048#1090#1086#1075#1086
      end
      object ZRLabel168: TZRLabel
        Left = 69
        Top = 0
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        WordWrap = True
      end
      object ZRTotalLabel5: TZRTotalLabel
        Left = 83
        Top = 0
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReportKoreshok
        Variable = zrvTotalSumma
      end
      object ZRTotalLabel7: TZRTotalLabel
        Left = 79
        Top = 0
        Width = 4
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReportKoreshok
        Variable = zrvTotalK
      end
      object ZRTotalLabel8: TZRTotalLabel
        Left = 51
        Top = 0
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReportKoreshok
        Variable = zrvTotalKolPak
      end
      object ZRTotalLabel9: TZRTotalLabel
        Left = 62
        Top = 0
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReportKoreshok
        Variable = zrvTotalWeight
      end
      object ZRTotalLabel10: TZRTotalLabel
        Left = 57
        Top = 0
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReportKoreshok
        Variable = zrvTotalKeg
      end
    end
  end
  object ZRComposite1: TZRComposite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PreviewMode = zpmWholeReport
    PageWidth = 163
    PageHeight = 60
    OnAddReports = ZRComposite1AddReports
    Left = 111
    Top = 49
  end
  object quDolg: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.DateNakl,NaklR.SummaDolg,Post.NameLong'
      'from NaklR,Post'
      'where NaklR.DateOpl<=:DateNakl   and'
      '      NaklR.PostNo=:PostNo       and'
      '      NaklR.AddressNo=:AddressNo and'
      '      NaklR.SummaDolg>0          and'
      '      NaklR.Buh in (1,3)         and'
      '      NaklR.PostNo=Post.PostNo'
      'order by NaklR.DateNakl,NaklR.Nom'
      ' '
      ' '
      ' ')
    Left = 247
    Top = 20
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AddressNo'
        ParamType = ptInput
      end>
    object quDolgNom: TIntegerField
      FieldName = 'Nom'
    end
    object quDolgDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quDolgSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object quDolgNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
  end
  object quPreCheck: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select Post.NameLong,AddressPost.Address,OrderD.RasNo,'
      
        '       Tovar.NameTovar, (OrderD.Kol+OrderD.KolB) Kol, OrderM.Dat' +
        'eNakl,'
      '       OrderM.NaklNo, OrderM.AddressNo, Post.PostNo, OrderM.Nom,'
      '       OrderD.PriceOut, Company.CompanyName, VidTov.VidName,'
      '       OrderD.TovarNo, Tovar.KolPerPak,Tovar.BarCode'
      'from OrderD, OrderM, Tovar, Post, AddressPost, VidTov,Company '
      'Where OrderD.NaklNo=OrderM.NaklNo and'
      '      OrderD.TovarNo =Tovar.TovarNo and'
      '      VidTov.VidNo =Tovar.VidNo and'
      '      (OrderD.Kol+OrderD.KolB) > 0 and'
      '      Company.CompanyNo =Tovar.CompanyNo and'
      '      Post.PostNo = OrderM.PostNo and'
      '      Post.PostNo = AddressPost.PostNo and'
      '      OrderM.AddressNo = AddressPost.AddressNo and'
      '      OrderM.DateNakl >= :DateBegin and'
      '      OrderM.DateNakl <= :DateEnd and '
      '      Tovar.KolHold<=(select Sum(Kol) KolOstatok '
      '                      from Ostatok,Sklads'
      '                      where Ostatok.SkladNo=Sklads.SkladNo and'
      '                            Sklads.Priority>0 and'
      '                             Tovar.TovarNo = Ostatok.TovarNo )'
      '      and %_where'
      'Order by Post.PostNo,OrderM.AddressNo, OrderD.RasNo'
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
    Left = 404
    Top = 25
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
        Value = 0d
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
        Value = 0d
      end>
    object quPreCheckNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quPreCheckAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quPreCheckRasNo: TSmallintField
      FieldName = 'RasNo'
    end
    object quPreCheckNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPreCheckKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quPreCheckDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quPreCheckNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quPreCheckAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quPreCheckPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quPreCheckNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 10
    end
    object quPreCheckPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quPreCheckCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quPreCheckVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quPreCheckTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quPreCheckKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quPreCheckBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.Nom,NaklR.DateNakl,NaklR.Buh,NaklR.Summa,NaklR.Summ' +
        'aDolg,'
      
        '       Post.NameLong,Service.ServiceName,AddressPost.Address,Nak' +
        'lR.SummaTara'
      
        'from %Base.dbo.NaklR NaklR join %Base.dbo.Post  Post on (Post.Po' +
        'stNo=NaklR.PostNo)'
      
        '           join %Base.dbo.AddressPost AddressPost on (AddressPos' +
        't.AddressNo=NaklR.AddressNo) and (AddressPost.PostNo=NaklR.PostN' +
        'o)'
      
        '           left outer join %Base.dbo.Service Service on (Service' +
        '.ServiceNo=NaklR.ServiceNo)'
      'where NaklNo = :NaklNo ')
    Macros = <
      item
        DataType = ftString
        Name = 'Base'
        ParamType = ptInput
        Value = 'NSLtd'
      end>
    Left = 72
    Top = 238
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklRServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(Rashod.Kol)  Kol,Rashod.PriceOut,NameTovar+'
      
        '       CASE WHEN Tara.NameTara<> '#39#39' THEN   '#39'('#39'+Tara.NameTara+'#39')'#39 +
        ' END NameTovar,'
      '       VidName, Tovar.EdIzm,Company.CompanyName,'
      '       KolPerPak,Rashod.TovarNo, InfoParty.ExpDate,'
      
        '       SUM(Rashod.Kol*Rashod.PriceOut) SummaLine,Tovar.BarCode, ' +
        'Tara.NameTara,'
      
        '       ISNULL(%Base.dbo.GetPlaceDisl(Rashod.TovarNo),'#39' '#39') PlaceD' +
        'isl'
      ''
      
        'from %Base.dbo.Rashod Rashod, %Base.dbo.Sklads Sklads,%Base.dbo.' +
        'Tovar Tovar'
      
        '      left outer join %Base.dbo.VidTov VidTov on (VidTov.VidNo=T' +
        'ovar.VidNo)'
      
        '      left outer join %Base.dbo.Company Company on (Company.Comp' +
        'anyNo=Tovar.CompanyNo ),'
      
        '      %Base.dbo.InfoParty InfoParty left outer join %Base.dbo.Ta' +
        'ra Tara on (Tara.TaraNo=InfoParty.TaraNo)'
      'where (NaklNo=:NaklNo)                   and'
      '      (Tovar.TovarNo=Rashod.TovarNo)     and'
      '      (InfoParty.PartyNo=Rashod.PartyNo) and'
      '      (InfoParty.TovarNo=Rashod.TovarNo) and'
      '      (Sklads.SkladNo=Rashod.SkladNo)'
      
        'group by Rashod.TovarNo, Rashod.PriceOut,NameTovar,Tara.NameTara' +
        ','
      '               VidName, Tovar.EdIzm,Company.CompanyName,'
      
        '                KolPerPak,Rashod.TovarNo, InfoParty.ExpDate,Tova' +
        'r.BarCode'
      ''
      'order by PlaceDisl,Company.CompanyName,NameTovar')
    Macros = <
      item
        DataType = ftString
        Name = 'Base'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 72
    Top = 294
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quRashodKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodSummaLine: TBCDField
      FieldName = 'SummaLine'
      Precision = 32
      Size = 9
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashodExpDate: TDateTimeField
      FieldName = 'ExpDate'
      DisplayFormat = 'dd.mm.yy'
    end
    object quRashodNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodPlaceDisl: TStringField
      FieldName = 'PlaceDisl'
      FixedChar = True
      Size = 30
    end
  end
  object quRashodTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select RashodTara.Kol,RashodTara.Price,Tara.NameTara'
      'from %Base.dbo.RashodTara RashodTara,%Base.dbo.Tara Tara'
      'where (NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo)'
      'UNION ALL'
      'select RashodTara.Kol,RashodTara.Price,Tara.NameTara'
      
        'from %Base.dbo.RashodTara RashodTara,%Base.dbo.Tara Tara, %Base.' +
        'dbo.DocToDoc DocToDoc'
      'where (DocToDoc.DocMNo=:NaklNo)               AND'
      '      (DocToDoc.TipDocMNo = 2 )               AND'
      '      (DocToDoc.TipDocDNo = 2 )               AND'
      '      (Tara.TaraNo=RashodTara.TaraNo)         AND'
      '      (RashodTara.NaklNo = DocToDoc.DocDNo)   AND'
      '      (RashodTara.NaklNo <> :NaklNo)'
      'ORDER BY Tara.NameTara')
    Macros = <
      item
        DataType = ftString
        Name = 'Base'
        ParamType = ptInput
        Value = 'NSLtd'
      end>
    Left = 72
    Top = 358
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object quPoint: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from points'
      'where PointNo = :PointNo')
    Macros = <>
    Left = 320
    Top = 22
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PointNo'
        ParamType = ptInput
      end>
    object quPointPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.points.PointNo'
    end
    object quPointPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.points.PointName'
      FixedChar = True
      Size = 50
    end
    object quPointShortName: TStringField
      FieldName = 'ShortName'
      Origin = 'BASE.points.ShortName'
      FixedChar = True
      Size = 5
    end
    object quPointDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.points.DataBaseName'
      FixedChar = True
      Size = 50
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 491
    Top = 174
  end
  object quHodkaM2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select HodkaM.Nom,Cars.CarName,Expeditors.ExpeditorName,HodkaM.D' +
        'ateHodka,'
      '       Drivers.DriverName, HodkaM.HodkaNo'
      
        'from HodkaM left outer join Expeditors on HodkaM.ExpeditorNo=Exp' +
        'editors.ExpeditorNo'
      '            left outer join Cars on Cars.CarNo=HodkaM.CarNo'
      
        '            left outer join Drivers on HodkaM.DriverNo=Drivers.D' +
        'riverNo'
      'where HodkaM.HodkaNo=:HodkaNo'
      ' '
      ' '
      ' '
      ' ')
    Left = 491
    Top = 22
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptUnknown
      end>
    object quHodkaM2Nom: TIntegerField
      FieldName = 'Nom'
    end
    object quHodkaM2CarName: TStringField
      FieldName = 'CarName'
      Size = 50
    end
    object quHodkaM2ExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      Size = 50
    end
    object quHodkaM2DateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quHodkaM2DriverName: TStringField
      FieldName = 'DriverName'
      FixedChar = True
      Size = 50
    end
    object quHodkaM2HodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
  end
  object spSelectItemHodkaForKoreshok: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectItemHodkaForKoreshok'
    Left = 491
    Top = 94
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Order'
        ParamType = ptInput
        Value = '0'
      end>
    object spSelectItemHodkaForKoreshokPostNo: TIntegerField
      FieldName = 'PostNo'
    end
    object spSelectItemHodkaForKoreshokAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object spSelectItemHodkaForKoreshokPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spSelectItemHodkaForKoreshokName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spSelectItemHodkaForKoreshokAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object spSelectItemHodkaForKoreshokKolPak: TBCDField
      FieldName = 'KolPak'
      DisplayFormat = '0'
      Precision = 18
      Size = 3
    end
    object spSelectItemHodkaForKoreshokPhone: TStringField
      FieldName = 'Phone'
      FixedChar = True
      Size = 15
    end
    object spSelectItemHodkaForKoreshokWorkTime: TStringField
      FieldName = 'WorkTime'
      FixedChar = True
      Size = 50
    end
    object spSelectItemHodkaForKoreshokOrderNo: TSmallintField
      FieldName = 'OrderNo'
    end
    object spSelectItemHodkaForKoreshokWeight: TBCDField
      FieldName = 'Weight'
      DisplayFormat = '0'
      Precision = 18
      Size = 3
    end
    object spSelectItemHodkaForKoreshokNakls: TStringField
      FieldName = 'Nakls'
      FixedChar = True
      Size = 250
    end
    object spSelectItemHodkaForKoreshokShortName: TStringField
      FieldName = 'ShortName'
      FixedChar = True
      Size = 5
    end
    object spSelectItemHodkaForKoreshokK: TSmallintField
      FieldName = 'K'
      DisplayFormat = '0'
    end
    object spSelectItemHodkaForKoreshokS: TBCDField
      FieldName = 'S'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 3
    end
    object spSelectItemHodkaForKoreshokKolKeg: TSmallintField
      FieldName = 'KolKeg'
    end
    object spSelectItemHodkaForKoreshokSotrudInfo: TStringField
      FieldName = 'SotrudInfo'
      FixedChar = True
      Size = 255
    end
  end
  object frxDBDataset1t: TfrxDBDataset
    UserName = 'frxDBDataset1t'
    CloseDataSource = False
    FieldAliases.Strings = (
      'PostNo=PostNo'
      'AddressNo=AddressNo'
      'PointNo=PointNo'
      'Name=Name'
      'Address=Address'
      'KolPak=KolPak'
      'Phone=Phone'
      'WorkTime=WorkTime'
      'OrderNo=OrderNo'
      'Weight=Weight'
      'Nakls=Nakls'
      'ShortName=ShortName'
      'K=K'
      'S=S'
      'KolKeg=KolKeg'
      'SotrudInfo=SotrudInfo')
    DataSet = spSelectItemHodkaForKoreshok
    Left = 320
    Top = 112
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38547.747020949100000000
    ReportOptions.LastChange = 43353.721124594910000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 320
    Top = 184
    Datasets = <
      item
        DataSet = frxDBDataset1t
        DataSetName = 'frxDBDataset1t'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 90.708720000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Left = 15.118120000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1168#1056#1109#1056#1169#1056#1108#1056#176' '#1074#8222#8211)
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 79.370130000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Nom]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 143.622140000000000000
          Width = 18.897650000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 15.118120000000000000
          Top = 18.897650000000000000
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109#1056#1112#1056#1109#1056#177#1056#1105#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 15.118120000000000000
          Top = 37.795300000000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 15.118120000000000000
          Top = 56.692950000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#8217#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 170.078850000000000000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDquHodkaM2'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DateHodka]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 102.047310000000000000
          Top = 18.897650000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[CarName]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 102.047310000000000000
          Top = 37.795300000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[ExpeditorName]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 102.047310000000000000
          Top = 56.692950000000000000
          Width = 200.315090000000000000
          Height = 15.118120000000000000
          DataSetName = 'frxDBDquHodkaM2'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DriverName]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 340.157700000000000000
          Top = 3.779530000000000000
          Width = 377.952985350000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1119#1056#1109#1056#1108#1056#176#1056#183#1056#176#1056#1029#1056#1105#1057#1039' '#1057#1027#1056#1111#1056#1105#1056#1169#1056#1109#1056#1112#1056#181#1057#8218#1057#1026#1056#176' '#1056#1111#1057#1026#1056#1105' '#1056#1030#1057#8249#1056#181#1056#183#1056#1169#1056#181': ___' +
              '__________________________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          Left = 340.157700000000000000
          Top = 56.692950000000000000
          Width = 377.952985350000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#164#1056#152#1056#1115' '#1056#1105' '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034' '#1056#1109#1057#8230#1057#1026#1056#176#1056#1029#1056#1029#1056#1105#1056#1108#1056#176': ___________________' +
              '__________________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 888.189550000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169' '#1056#1112#1056#176#1057#1026#1057#8364#1057#1026#1057#1107#1057#8218#1056#176)
        end
        object Memo43: TfrxMemoView
          Left = 986.457330000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[HodkaNo]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 30.236240000000000000
        Top = 132.283550000000000000
        Width = 1084.725110000000000000
        Stretched = True
        object Memo12: TfrxMemoView
          Width = 26.456710000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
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
        object Memo11: TfrxMemoView
          Left = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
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
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 117.165430000000000000
          Width = 139.842610000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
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
        object Memo14: TfrxMemoView
          Left = 257.008040000000000000
          Width = 45.354360000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1057#1026#1056#176#1056#177#1056#1109#1057#8218#1057#8249)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 340.157700000000000000
          Width = 30.236240000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1031#1057#8240'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 370.393940000000000000
          Width = 41.574830000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 411.968770000000000000
          Width = 105.826840000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1029#1056#176#1056#1108#1056#187'.')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 517.795610000000000000
          Width = 15.118120000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 532.913730000000000000
          Width = 49.133890000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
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
        object Memo15: TfrxMemoView
          Left = 302.362400000000000000
          Width = 37.795300000000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8212#1056#176#1056#1108#1056#176#1056#183'- '#1057#8225#1056#1105#1056#1108)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 582.047620000000000000
          Width = 52.913405350000000000
          Height = 30.236240000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176' '#1057#8222#1056#176#1056#1108#1057#8218)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 634.961040000000000000
          Width = 158.740245350000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1056#1111#1057#1026#1056#176#1056#1030#1056#1108#1056#176)
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 793.701300000000000000
          Width = 291.023795350000000000
          Height = 30.236220470000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#152#1056#1029#1057#8222#1056#1109#1057#1026#1056#1112#1056#176#1057#8224#1056#1105#1057#1039' '#1056#1109#1056#177' '#1056#176#1056#1110#1056#181#1056#1029#1057#8218#1056#176#1057#8230)
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 1084.725110000000000000
        DataSet = frxDBDataset1t
        DataSetName = 'frxDBDataset1t'
        RowCount = 0
        Stretched = True
        object Memo30: TfrxMemoView
          Width = 26.456710000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'OrderNo'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1t."OrderNo"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 26.456710000000000000
          Width = 90.708720000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'Name'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1t."Name"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 117.165430000000000000
          Width = 139.842610000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'Address'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1t."Address"]')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 257.008040000000000000
          Width = 45.354360000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'WorkTime'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1t."WorkTime"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 340.157700000000000000
          Width = 30.236240000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1t."KolPak"]  '
            
              '[IIF(<frxDBDataset1t."KolKeg">=0,'#39#39','#39'K'#39')][IIF(<frxDBDataset1t."K' +
              'olKeg">=0,'#39#39',<frxDBDataset1t."KolKeg">)]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 370.393940000000000000
          Width = 41.574830000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'Weight'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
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
            '[frxDBDataset1t."Weight"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 411.968770000000000000
          Width = 105.826840000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'Nakls'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          DisplayFormat.DecimalSeparator = ','
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1t."Nakls"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 517.795610000000000000
          Width = 15.118120000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'K'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1t."K"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo39: TfrxMemoView
          Left = 532.913730000000000000
          Width = 49.133890000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'S'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBDataset1t."S"]')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 302.362400000000000000
          Width = 37.795300000000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'ShortName'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1t."ShortName"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 582.047620000000000000
          Width = 52.913405350000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo26: TfrxMemoView
          Left = 634.961040000000000000
          Width = 158.740245350000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo41: TfrxMemoView
          Left = 793.701300000000000000
          Width = 291.023795350000000000
          Height = 18.897637800000000000
          StretchMode = smMaxHeight
          DataField = 'SotrudInfo'
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBDataset1t."SotrudInfo"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 151.181200000000000000
        Top = 302.362400000000000000
        Width = 1084.725110000000000000
        object Memo49: TfrxMemoView
          Width = 340.157700000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            #1056#152#1057#8218#1056#1109#1056#1110#1056#1109':')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 340.157700000000000000
          Width = 30.236240000000000000
          Height = 30.236240000000000000
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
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
            '[SUM(<frxDBDataset1t."KolPak">,MasterData1)]'
            'K[SUM(<frxDBDataset1t."KolKeg">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 370.393940000000000000
          Width = 41.574830000000000000
          Height = 30.236240000000000000
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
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
            '[SUM(<frxDBDataset1t."Weight">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 411.968770000000000000
          Width = 105.826840000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 517.795610000000000000
          Width = 15.118120000000000000
          Height = 30.236240000000000000
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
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
            '[SUM(<frxDBDataset1t."K">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Left = 532.913730000000000000
          Width = 49.133890000000000000
          Height = 30.236240000000000000
          DataSet = frxDBDataset1t
          DataSetName = 'frxDBDataset1t'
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
            '[SUM(<frxDBDataset1t."S">,MasterData1)]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Left = 238.110390000000000000
          Top = 45.354360000000000000
          Width = 283.464750000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109'_______ '#1056#1029#1056#176' '#1057#1027#1057#1107#1056#1112#1056#1112#1057#1107' ______________  '#1056#1110#1057#1026#1056#1029'. ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 551.811380000000000000
          Top = 37.795300000000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1113#1056#176#1057#1027#1057#1027#1056#1105#1057#1026' _________________ ')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          Left = 551.811380000000000000
          Top = 60.472480000000000000
          Width = 166.299320000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#173#1056#1108#1057#1027#1056#1111#1056#181#1056#1169#1056#1105#1057#8218#1056#1109#1057#1026'_____________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          ShiftMode = smDontShift
          Left = 37.795300000000000000
          Top = 90.708720000000000000
          Width = 302.362385350000000000
          Height = 26.456690470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1056#1111#1057#1026#1056#1105' '#1056#1111#1057#1026#1056#1105#1056#181#1056#183#1056#1169#1056#181' '#1057#1027' '#1056#1112#1056#176#1057#1026#1057#8364#1057#1026#1057#1107#1057#8218#1056#176': __________' +
              '___________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          ShiftMode = smDontShift
          Left = 37.795300000000000000
          Top = 128.504020000000000000
          Width = 302.362385350000000000
          Height = 22.677160470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1119#1056#1109#1056#1108#1056#176#1056#183#1056#176#1056#1029#1056#1105#1057#1039' '#1057#1027#1056#1111#1056#1105#1056#1169#1056#1109#1056#1112#1056#181#1057#8218#1057#1026#1056#176' '#1056#1111#1057#1026#1056#1105' '#1056#1111#1057#1026#1056#1105#1056#181#1056#183#1056#1169#1056#181': _' +
              '_______________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          ShiftMode = smDontShift
          Left = 377.953000000000000000
          Top = 90.708720000000000000
          Width = 381.732515350000000000
          Height = 26.456690470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1115#1057#1027#1057#8218#1056#176#1057#8218#1056#1109#1056#1108' '#1057#8218#1056#1109#1056#1111#1056#187#1056#1105#1056#1030#1056#176' '#1056#1030' '#1056#177#1056#176#1056#1108#1056#181' ___________________ '#1056#187 +
              #1056#1105#1057#8218#1057#1026#1056#1109#1056#1030)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo64: TfrxMemoView
          ShiftMode = smDontShift
          Left = 377.953000000000000000
          Top = 128.504020000000000000
          Width = 377.952985350000000000
          Height = 22.677160470000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#164#1056#152#1056#1115' '#1056#1105' '#1056#1111#1056#1109#1056#1169#1056#1111#1056#1105#1057#1027#1057#1034' '#1056#1109#1057#8230#1057#1026#1056#176#1056#1029#1056#1029#1056#1105#1056#1108#1056#176' ____________________' +
              '_________________')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 582.047620000000000000
          Width = 52.913420000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
      end
      object Memo55: TfrxMemoView
        Left = 340.157700000000000000
        Width = 377.952985350000000000
        Height = 18.897630470000000000
        StretchMode = smMaxHeight
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Memo.UTF8 = (
          
            #1056#8217#1057#1026#1056#181#1056#1112#1057#1039' '#1056#1030#1057#8249#1056#181#1056#183#1056#1169#1056#176' '#1056#1029#1056#176' '#1056#1112#1056#176#1057#1026#1057#8364#1057#1026#1057#1107#1057#8218':____________________' +
            '__________________')
        ParentFont = False
        VAlign = vaCenter
      end
    end
  end
end
