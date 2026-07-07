object zpCheckSklad: TzpCheckSklad
  Left = -4
  Top = -4
  Width = 1032
  Height = 746
  Caption = 'zpCheckSklad'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ZReport1: TZReport
    Left = 58
    Top = 171
    Width = 163
    Height = 70
    DataSet = quRashod
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PreviewMode = zpmWholeReport
    PrintIfEmpty = True
    BeforePrint = ZReport1BeforePrint
    object zrvNameTovar: TZRField
      Format.Width = 50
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
      DataField = 'SkladName'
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
    object zrvExpDate: TZRField
      Format.DisplayMask = 'dd.mm.yy'
      Format.Width = 18
      DataField = 'ExpDate'
      DataSet = quRashod
    end
    object zrvDateTime: TZRField
      DataSet = quRashod
    end
    object ZReport1Group: TZRGroup
      Variable = zrvSkladNo
    end
    object ZReport1Header: TZRBand
      Left = 2
      Top = 1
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
        Width = 91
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
        Left = 80
        Top = 0
        Width = 27
        Height = 1
        Caption = 'ZRLabel29'
        Variable = zrvServiceName
      end
      object ZRLabel41: TZRLabel
        Left = 59
        Top = 0
        Width = 8
        Height = 1
        Enabled = False
        FontStyles = [zfsBold]
        Caption = #1050#1054#1055#1048#1071'!'
      end
      object ZRLTime: TZRLabel
        Left = 109
        Top = 0
        Width = 19
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLTime'
      end
    end
    object ZReport1ColumnHeader: TZRBand
      Left = 2
      Top = 4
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
        Width = 10
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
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
      object ZRLabel86: TZRLabel
        Left = 121
        Top = 0
        Width = 9
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Bottom = 1
        Caption = #1043#1086#1076#1077#1085' '#1076#1086
      end
    end
    object ZReport1Detail: TZRBand
      Left = 2
      Top = 7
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
        Width = 8
        Height = 1
        Frame.Left = 1
        AutoSize = zasWidth
        DataKind = zsdRecordNumber
      end
      object ZRLabel15: TZRLabel
        Left = 96
        Top = 0
        Width = 10
        Height = 1
        Frame.Left = 1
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
      object ZRLabel87: TZRLabel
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
      Top = 8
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
      Top = 9
      Width = 160
      Height = 13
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
        Left = 99
        Top = 1
        Width = 14
        Height = 4
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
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
        Variable = zrvSummaKOplat
      end
    end
  end
  object ZReport2: TZReport
    Left = 38
    Top = 243
    Width = 163
    Height = 21
    DataSet = quRashodTara
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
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
    object zrvEdIzm0: TZRField
      Format.Width = 5
      DataField = 'EdIzm'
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
        Width = 101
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
        Left = 65
        Top = 0
        Width = 8
        Height = 3
        Frame.Top = 1
        Frame.Right = 3
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = #1062#1077#1085#1072
      end
      object ZRLabel88: TZRLabel
        Left = 56
        Top = 0
        Width = 9
        Height = 3
        Frame.Top = 1
        Frame.Right = 3
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = #1045#1076'.'#1080#1079#1084'.'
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
        Width = 43
        Height = 1
        Frame.Right = 1
        Caption = 'ZRLabel42'
        Variable = zrvNameTara
      end
      object ZRLabel43: TZRLabel
        Left = 44
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel43'
        Variable = zrvKol0
      end
      object ZRLabel44: TZRLabel
        Left = 65
        Top = 0
        Width = 8
        Height = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel44'
        Variable = zrvPrice
      end
      object ZRLabel91: TZRLabel
        Left = 56
        Top = 0
        Width = 9
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        Caption = 'ZRLabel43'
        Variable = zrvEdIzm0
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
        Width = 73
        Height = 1
        Frame.Top = 1
      end
    end
  end
  object ZReport3: TZReport
    Left = 254
    Top = 67
    Width = 163
    Height = 60
    DataSet = quDolg
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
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
    Left = 104
    Top = 97
    Width = 163
    Height = 70
    DataSet = quPreCheck
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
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
    object ZRField14: TZRField
      Format.Width = 50
      DataField = 'Address'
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
        Variable = ZRField14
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
        Left = 26
        Top = 0
        Width = 38
        Height = 1
        Frame.Left = 1
        Caption = 'ZRLabel1'
        Variable = ZRField1
      end
      object ZRLabel108: TZRLabel
        Left = 11
        Top = 0
        Width = 15
        Height = 1
        Frame.Left = 1
        Caption = 'ZRLabel2'
        Variable = ZRField4
      end
      object ZRLabel109: TZRLabel
        Left = 5
        Top = 0
        Width = 6
        Height = 1
        Frame.Left = 1
        Caption = 'ZRLabel3'
        Variable = ZRField8
      end
      object ZRLabel110: TZRLabel
        Left = 64
        Top = 0
        Width = 15
        Height = 1
        Frame.Left = 1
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
        Caption = 'ZRLabel6'
        Variable = ZRField7
      end
      object ZRSystemLabel2: TZRSystemLabel
        Left = 0
        Top = 0
        Width = 8
        Height = 1
        Frame.Left = 1
        AutoSize = zasWidth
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
        Caption = 'ZRLabel15'
        Variable = ZRExpression1
      end
      object ZRLabel83: TZRLabel
        Left = 107
        Top = 0
        Width = 13
        Height = 1
        Frame.Left = 1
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
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(Rashod.Kol) Kol,Rashod.PriceOut,NameTovar+'
      
        '       CASE WHEN Tara.NameTara<> '#39#39' THEN   '#39'('#39'+Tara.NameTara+'#39')'#39 +
        ' END NameTovar,VidName,Tovar.EdIzm,'
      
        '       Company.CompanyName,VidTov.Podval,KolPerPak,Rashod.TovarN' +
        'o, Tara.NameTara,'
      '       SUM(Rashod.Kol*Rashod.PriceOut) SummaLine,'
      '       Tovar.BarCode, Tovar.Weight, InfoParty.ExpDate,'
      '       ISNULL(dbo.GetPlaceDisl(Rashod.TovarNo),'#39#39') PlaceDisl'
      
        'from Rashod, Sklads,Tovar left outer join VidTov on (VidTov.VidN' +
        'o=Tovar.VidNo)'
      
        '                         left outer join Company on (Company.Com' +
        'panyNo=Tovar.CompanyNo),'
      
        '                  InfoParty left outer join Tara on (Tara.TaraNo' +
        '=InfoParty.TaraNo)'
      'where (NaklNo=:NaklNo) and'
      '      (InfoParty.PartyNo=Rashod.PartyNo) and'
      '      (InfoParty.TovarNo=Rashod.TovarNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Sklads.SkladNo=Rashod.SkladNo)'
      'group by Rashod.PriceOut,NameTovar,VidName,Tovar.EdIzm,'
      
        '       Company.CompanyName,KolPerPak,VidTov.Podval,Rashod.TovarN' +
        'o,'
      
        '       Tovar.BarCode, Tovar.Weight,NameTara,  VidTov.Podval, Inf' +
        'oParty.ExpDate'
      'order by PlaceDisl,Company.CompanyName,NameTovar,NameTara'
      ''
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
      ' '
      ' ')
    Left = 15
    Top = 19
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      Size = 5
    end
    object quRashodIsTara: TBooleanField
      FieldKind = fkCalculated
      FieldName = 'IsTara'
      Calculated = True
    end
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quRashodPodval: TBooleanField
      FieldName = 'Podval'
    end
    object quRashodCompanyName: TStringField
      FieldName = 'CompanyName'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodSummaLine: TBCDField
      FieldName = 'SummaLine'
      Precision = 32
      Size = 9
    end
    object quRashodKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashodNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object quRashodExpDate: TDateTimeField
      FieldName = 'ExpDate'
      DisplayFormat = 'dd.mm.yy'
    end
    object quRashodPlaceDisl: TStringField
      FieldName = 'PlaceDisl'
      FixedChar = True
      Size = 30
    end
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.DateNakl,NaklR.Buh,NaklR.Summa,'
      
        '       Post.NameLong,Service.ServiceName,AddressPost.Address,Nak' +
        'lR.SummaTara'
      'from NaklR join Post on (Post.PostNo=NaklR.PostNo)'
      
        '           join AddressPost on (AddressPost.AddressNo=NaklR.Addr' +
        'essNo) and (AddressPost.PostNo=NaklR.PostNo)'
      
        '           left outer join Service on (Service.ServiceNo=NaklR.S' +
        'erviceNo)'
      'where NaklNo=:NaklNo'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 370
    Top = 99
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
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 40
    end
    object quNaklRServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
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
  end
  object quRashodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select RashodTara.Kol,RashodTara.Price,Tara.NameTara, RashodTara' +
        '.TipTara, Tara.EdIzm'
      'from RashodTara,Tara'
      'where (NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo)'
      'UNION ALL'
      
        'select RashodTara.Kol,RashodTara.Price,Tara.NameTara, cast(2 as ' +
        'smallint)  TipTara, Tara.EdIzm'
      'from RashodTara,Tara, DocToDoc'
      'where (DocToDoc.DocMNo=:NaklNo)             AND'
      '      (DocToDoc.DocDNo<>:NaklNo)            AND'
      '      (DocToDoc.TipDocMNo = 2 )             AND'
      '      (DocToDoc.TipDocDNo = 2)              AND'
      '      (Tara.TaraNo=RashodTara.TaraNo)       AND'
      '      (RashodTara.NaklNo = DocToDoc.DocDNo)'
      'ORDER BY Tara.NameTara'
      ''
      ' '
      ' '
      ' ')
    Left = 91
    Top = 23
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
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      Size = 30
    end
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodTara.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTara.Price'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quRashodTaraTipTara: TSmallintField
      FieldName = 'TipTara'
    end
    object quRashodTaraEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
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
    Left = 29
    Top = 115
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
    Left = 139
    Top = 142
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
    Left = 260
    Top = 115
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
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 146
    Top = 36
  end
end
