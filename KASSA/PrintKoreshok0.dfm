object fmPrintKoreshoks: TfmPrintKoreshoks
  Left = 56
  Top = 78
  Width = 823
  Height = 449
  Caption = #1055#1077#1095#1072#1090#1100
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
    Left = 91
    Top = 40
    Width = 129
    Height = 32
    DataSet = quKoreshoks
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
      DataSet = quKoreshoks
    end
    object zrvDateNakl0: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quKoreshoks
    end
    object zrvSummaDolg: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'SummaDolg'
      DataSet = quKoreshoks
    end
    object zrvSumZayavka: TZRAggregator
      Format.FloatFormat = ffNumber
      Format.DisplayMask = '0.00'
      Variable = zrvZayavka
    end
    object zrvNameLong0: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quKoreshoks
    end
    object zrvMyNameLong: TZRExpression
    end
    object zrvZayavka: TZRField
      Format.DisplayMask = '0.00'
      DataField = 'Zayavka'
      DataSet = quKoreshoks
    end
    object zrvSumma: TZRField
      DataField = 'Summa'
      DataSet = quKoreshoks
    end
    object zrvSotrudName: TZRField
      Format.Width = 50
      DataField = 'SotrudName'
      DataSet = quKoreshoks
    end
    object zrvKoreshokNo0: TZRField
      Format.Width = 10
      DataField = 'KoreshokNo'
      DataSet = quKoreshoks
    end
    object zrvDateKoreshok0: TZRField
      Format.Width = 18
      DataField = 'DateKoreshok'
      DataSet = quKoreshoks
    end
    object zrvBuhLetter: TZRField
      Format.Width = 1
      DataField = 'BuhLetter'
      DataSet = quKoreshoks
    end
    object zrvAddress: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quKoreshoks
    end
    object ZReport1Header: TZRBand
      Left = 2
      Top = 11
      Width = 126
      Height = 6
      Stretch = False
      BandType = zbtHeader
      object ZRFrameLine6: TZRFrameLine
        Left = 0
        Top = 0
        Width = 52
        Height = 6
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine7: TZRFrameLine
        Left = 54
        Top = 0
        Width = 71
        Height = 6
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel71: TZRLabel
        Left = 1
        Top = 1
        Width = 19
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1056#1072#1089#1087#1080#1089#1082#1072
      end
      object ZRLabel72: TZRLabel
        Left = 1
        Top = 2
        Width = 10
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083
      end
      object ZRLabel73: TZRLabel
        Left = 1
        Top = 3
        Width = 10
        Height = 1
        Caption = #1054#1090#1076#1072#1083
      end
      object ZRLabel74: TZRLabel
        Left = 11
        Top = 2
        Width = 38
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvSotrudName
      end
      object ZRLabel75: TZRLabel
        Left = 11
        Top = 3
        Width = 38
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvNameLong0
      end
      object ZRLabel76: TZRLabel
        Left = 55
        Top = 2
        Width = 11
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083
      end
      object ZRLabel77: TZRLabel
        Left = 55
        Top = 3
        Width = 11
        Height = 1
        Caption = #1054#1090#1076#1072#1083
      end
      object ZRLabel78: TZRLabel
        Left = 66
        Top = 3
        Width = 42
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvNameLong0
      end
      object ZRLabel79: TZRLabel
        Left = 66
        Top = 2
        Width = 42
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvSotrudName
      end
      object ZRLabel80: TZRLabel
        Left = 55
        Top = 1
        Width = 19
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1056#1072#1089#1087#1080#1089#1082#1072
      end
      object ZRLabel22: TZRLabel
        Left = 24
        Top = 1
        Width = 8
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvKoreshokNo0
      end
      object ZRLabel24: TZRLabel
        Left = 21
        Top = 1
        Width = 3
        Height = 1
        Caption = #8470
      end
      object ZRLabel26: TZRLabel
        Left = 33
        Top = 1
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel28: TZRLabel
        Left = 36
        Top = 1
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvDateKoreshok0
      end
      object ZRLabel29: TZRLabel
        Left = 47
        Top = 1
        Width = 4
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvBuhLetter
      end
      object ZRLabel32: TZRLabel
        Left = 75
        Top = 1
        Width = 3
        Height = 1
        Caption = #8470
      end
      object ZRLabel41: TZRLabel
        Left = 78
        Top = 1
        Width = 8
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvKoreshokNo0
      end
      object ZRLabel42: TZRLabel
        Left = 87
        Top = 1
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel43: TZRLabel
        Left = 90
        Top = 1
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvDateKoreshok0
      end
      object ZRLabel44: TZRLabel
        Left = 119
        Top = 1
        Width = 4
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvBuhLetter
      end
      object ZRLabel95: TZRLabel
        Left = 1
        Top = 4
        Width = 10
        Height = 1
        Caption = #1040#1076#1088#1077#1089
      end
      object ZRLabel96: TZRLabel
        Left = 11
        Top = 4
        Width = 38
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvAddress
      end
      object ZRLabel97: TZRLabel
        Left = 55
        Top = 4
        Width = 11
        Height = 1
        Caption = #1040#1076#1088#1077#1089
      end
      object ZRLabel98: TZRLabel
        Left = 66
        Top = 4
        Width = 42
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel75'
        Variable = zrvAddress
      end
    end
    object ZReport1Detail: TZRBand
      Left = 2
      Top = 17
      Width = 126
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel51: TZRLabel
        Left = 0
        Top = 0
        Width = 3
        Height = 1
        Frame.Left = 1
        Caption = #8470
      end
      object ZRLabel52: TZRLabel
        Left = 2
        Top = 0
        Width = 6
        Height = 1
        Caption = 'ZRLabel52'
        Variable = zrvNom0
      end
      object ZRLabel53: TZRLabel
        Left = 8
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel54: TZRLabel
        Left = 11
        Top = 0
        Width = 10
        Height = 1
        Caption = 'ZRLabel54'
        Variable = zrvDateNakl0
      end
      object ZRLabel55: TZRLabel
        Left = 22
        Top = 0
        Width = 5
        Height = 1
        Caption = #1044#1086#1083#1075
      end
      object ZRLabel56: TZRLabel
        Left = 42
        Top = 0
        Width = 10
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel56'
        Variable = zrvZayavka
      end
      object ZRLabel60: TZRLabel
        Left = 54
        Top = 0
        Width = 3
        Height = 1
        Frame.Left = 1
        Caption = #8470
      end
      object ZRLabel61: TZRLabel
        Left = 57
        Top = 0
        Width = 7
        Height = 1
        Caption = 'ZRLabel52'
        Variable = zrvNom0
      end
      object ZRLabel62: TZRLabel
        Left = 64
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel63: TZRLabel
        Left = 68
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
        Caption = #1044#1086#1083#1075
      end
      object ZRLabel65: TZRLabel
        Left = 114
        Top = 0
        Width = 11
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = 'ZRLabel56'
        Variable = zrvZayavka
      end
      object ZRLabel3: TZRLabel
        Left = 27
        Top = 0
        Width = 7
        Height = 1
        Alignment.X = zawRight
        Caption = #1044#1086#1083#1075
        Variable = zrvSummaDolg
      end
      object ZRLabel4: TZRLabel
        Left = 35
        Top = 0
        Width = 6
        Height = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel5: TZRLabel
        Left = 104
        Top = 0
        Width = 6
        Height = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel6: TZRLabel
        Left = 91
        Top = 0
        Width = 7
        Height = 1
        Alignment.X = zawRight
        Caption = #1044#1086#1083#1075
        Variable = zrvSummaDolg
      end
    end
    object ZReport1Footer: TZRBand
      Left = 2
      Top = 18
      Width = 126
      Height = 13
      Stretch = False
      BandType = zbtFooter
      object ZRFrameLine8: TZRFrameLine
        Left = 54
        Top = 0
        Width = 71
        Height = 9
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine5: TZRFrameLine
        Left = 0
        Top = 0
        Width = 52
        Height = 9
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel69: TZRLabel
        Left = 26
        Top = 1
        Width = 8
        Height = 1
        Alignment.X = zawRight
        Caption = #1048#1090#1086#1075#1086':'
      end
      object ZRLabel70: TZRLabel
        Left = 96
        Top = 1
        Width = 8
        Height = 1
        Alignment.X = zawRight
        Caption = #1048#1090#1086#1075#1086':'
      end
      object ZRLabel85: TZRLabel
        Left = 3
        Top = 2
        Width = 8
        Height = 1
        Caption = #1057#1076#1072#1083
      end
      object ZRLabel86: TZRLabel
        Left = 4
        Top = 3
        Width = 20
        Height = 1
        Caption = #1044#1077#1085#1100#1075#1080'______________'
      end
      object ZRLabel87: TZRLabel
        Left = 25
        Top = 3
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel88: TZRLabel
        Left = 30
        Top = 3
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel89: TZRLabel
        Left = 30
        Top = 5
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel90: TZRLabel
        Left = 25
        Top = 5
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel91: TZRLabel
        Left = 4
        Top = 5
        Width = 20
        Height = 1
        Caption = #1058#1072#1088#1072' '#1085#1072' '#1089#1091#1084#1084#1091'_________'
      end
      object ZRLabel92: TZRLabel
        Left = 2
        Top = 7
        Width = 19
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083'__________'
      end
      object ZRLabel57: TZRLabel
        Left = 56
        Top = 2
        Width = 8
        Height = 1
        Caption = #1057#1076#1072#1083
      end
      object ZRLabel58: TZRLabel
        Left = 59
        Top = 3
        Width = 20
        Height = 1
        Caption = #1044#1077#1085#1100#1075#1080'______________'
      end
      object ZRLabel59: TZRLabel
        Left = 80
        Top = 3
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel66: TZRLabel
        Left = 85
        Top = 3
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel67: TZRLabel
        Left = 85
        Top = 5
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel68: TZRLabel
        Left = 80
        Top = 5
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel93: TZRLabel
        Left = 59
        Top = 5
        Width = 20
        Height = 1
        Caption = #1058#1072#1088#1072' '#1085#1072' '#1089#1091#1084#1084#1091'_________'
      end
      object ZRLabel94: TZRLabel
        Left = 57
        Top = 7
        Width = 19
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083'__________'
      end
      object ZRTotalLabel1: TZRTotalLabel
        Left = 35
        Top = 1
        Width = 14
        Height = 1
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReport1
        Variable = zrvSumZayavka
      end
      object ZRTotalLabel2: TZRTotalLabel
        Left = 105
        Top = 1
        Width = 14
        Height = 1
        Alignment.X = zawRight
        Kind = ztkSum
        Level = ZReport1
        Variable = zrvSumZayavka
      end
    end
  end
  object ZReport2: TZReport
    Left = 74
    Top = 109
    Width = 128
    Height = 27
    DataSet = quSotrud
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
    object zrvSotrudName0: TZRField
      Format.Width = 30
      DataField = 'SotrudName'
      DataSet = quSotrud
    end
    object zrvDateKoreshok: TZRField
      Format.Width = 18
      DataField = 'DateKoreshok'
      DataSet = quSotrud
    end
    object zrvKoreshokNo: TZRField
      Format.Width = 10
      DataField = 'KoreshokNo'
      DataSet = quSotrud
    end
    object ZRBand1: TZRBand
      Left = 2
      Top = 11
      Width = 125
      Height = 5
      Stretch = False
      BandType = zbtHeader
      object ZRFrameLine1: TZRFrameLine
        Left = 0
        Top = 0
        Width = 52
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine2: TZRFrameLine
        Left = 54
        Top = 0
        Width = 71
        Height = 5
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel7: TZRLabel
        Left = 1
        Top = 1
        Width = 19
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1056#1072#1089#1087#1080#1089#1082#1072
      end
      object ZRLabel16: TZRLabel
        Left = 55
        Top = 1
        Width = 69
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Caption = #1056#1072#1089#1087#1080#1089#1082#1072
      end
      object ZRLabel8: TZRLabel
        Left = 11
        Top = 2
        Width = 38
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvSotrudName0
      end
      object ZRLabel9: TZRLabel
        Left = 1
        Top = 3
        Width = 10
        Height = 1
        Caption = #1054#1090#1076#1072#1083
      end
      object ZRLabel10: TZRLabel
        Left = 1
        Top = 2
        Width = 10
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083
      end
      object ZRLabel12: TZRLabel
        Left = 55
        Top = 3
        Width = 11
        Height = 1
        Caption = #1054#1090#1076#1072#1083
      end
      object ZRLabel13: TZRLabel
        Left = 55
        Top = 2
        Width = 11
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083
      end
      object ZRLabel15: TZRLabel
        Left = 66
        Top = 2
        Width = 42
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvSotrudName0
      end
      object ZRLabel11: TZRLabel
        Left = 21
        Top = 1
        Width = 2
        Height = 1
        Caption = #8470
      end
      object ZRLabel14: TZRLabel
        Left = 23
        Top = 1
        Width = 8
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvKoreshokNo
      end
      object ZRLabel18: TZRLabel
        Left = 32
        Top = 1
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel20: TZRLabel
        Left = 35
        Top = 1
        Width = 9
        Height = 1
        FontStyles = [zfsBold]
        Caption = 'ZRLabel74'
        Variable = zrvDateKoreshok
      end
    end
    object ZRBand2: TZRBand
      Left = 2
      Top = 16
      Width = 125
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel17: TZRLabel
        Left = 0
        Top = 0
        Width = 3
        Height = 1
        Frame.Left = 1
        Caption = #8470
      end
      object ZRLabel19: TZRLabel
        Left = 8
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel21: TZRLabel
        Left = 22
        Top = 0
        Width = 5
        Height = 1
        Caption = #1044#1086#1083#1075
      end
      object ZRLabel23: TZRLabel
        Left = 54
        Top = 0
        Width = 3
        Height = 1
        Frame.Left = 1
        Caption = #8470
      end
      object ZRLabel25: TZRLabel
        Left = 63
        Top = 0
        Width = 2
        Height = 1
        Caption = #1086#1090
      end
      object ZRLabel27: TZRLabel
        Left = 80
        Top = 0
        Width = 6
        Height = 1
        Caption = #1044#1086#1083#1075
      end
      object ZRLabel30: TZRLabel
        Left = 34
        Top = 0
        Width = 18
        Height = 1
        Frame.Right = 1
        Caption = #1057#1091#1084#1084#1072
      end
      object ZRLabel31: TZRLabel
        Left = 97
        Top = 0
        Width = 28
        Height = 1
        Frame.Right = 1
        Caption = #1057#1091#1084#1084#1072
      end
    end
    object ZRBand3: TZRBand
      Left = 2
      Top = 17
      Width = 125
      Height = 9
      Stretch = False
      BandType = zbtFooter
      object ZRFrameLine3: TZRFrameLine
        Left = 54
        Top = 0
        Width = 71
        Height = 9
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine4: TZRFrameLine
        Left = 0
        Top = 0
        Width = 52
        Height = 9
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel33: TZRLabel
        Left = 2
        Top = 2
        Width = 8
        Height = 1
        Caption = #1057#1076#1072#1083
      end
      object ZRLabel34: TZRLabel
        Left = 4
        Top = 3
        Width = 20
        Height = 1
        Caption = #1044#1077#1085#1100#1075#1080'______________'
      end
      object ZRLabel35: TZRLabel
        Left = 2
        Top = 7
        Width = 19
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083'__________'
      end
      object ZRLabel39: TZRLabel
        Left = 25
        Top = 1
        Width = 8
        Height = 1
        Alignment.X = zawRight
        Caption = #1048#1090#1086#1075#1086':'
      end
      object ZRLabel40: TZRLabel
        Left = 88
        Top = 1
        Width = 8
        Height = 1
        Alignment.X = zawRight
        Caption = #1048#1090#1086#1075#1086':'
      end
      object ZRLabel45: TZRLabel
        Left = 25
        Top = 3
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel46: TZRLabel
        Left = 30
        Top = 3
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel47: TZRLabel
        Left = 30
        Top = 5
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel48: TZRLabel
        Left = 25
        Top = 5
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel49: TZRLabel
        Left = 4
        Top = 5
        Width = 20
        Height = 1
        Caption = #1058#1072#1088#1072' '#1085#1072' '#1089#1091#1084#1084#1091'_________'
      end
      object ZRLabel36: TZRLabel
        Left = 84
        Top = 5
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel37: TZRLabel
        Left = 56
        Top = 7
        Width = 19
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083'__________'
      end
      object ZRLabel38: TZRLabel
        Left = 58
        Top = 5
        Width = 20
        Height = 1
        Caption = #1058#1072#1088#1072' '#1085#1072' '#1089#1091#1084#1084#1091'_________'
      end
      object ZRLabel50: TZRLabel
        Left = 79
        Top = 5
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel81: TZRLabel
        Left = 79
        Top = 3
        Width = 4
        Height = 1
        Caption = #1075#1088#1085'.'
      end
      object ZRLabel82: TZRLabel
        Left = 84
        Top = 3
        Width = 19
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'_________'
      end
      object ZRLabel83: TZRLabel
        Left = 58
        Top = 3
        Width = 20
        Height = 1
        Caption = #1044#1077#1085#1100#1075#1080'______________'
      end
      object ZRLabel84: TZRLabel
        Left = 56
        Top = 2
        Width = 8
        Height = 1
        Caption = #1057#1076#1072#1083
      end
    end
  end
  object quKoreshoks: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Koreshok.KoreshokNo, Koreshok.DateKoreshok,KoreshokNakl.S' +
        'ummaZayavki Zayavka,'
      'Koreshok.SummaZayavki Summa, NaklR.Nom,'
      'NaklR.DateNakl,NaklR.SummaDolg,Post.NameLong,'
      '          (Case WHEN  Koreshok.SotrudTip = 1 THEN '
      
        '                                                                ' +
        '     (Select Sotrud.SotrudName '
      
        '                                                                ' +
        '      From Sotrud'
      
        '                                                                ' +
        '      WHERE Sotrud.SotrudNo = Koreshok.SotrudNo)'
      '                     WHEN  Koreshok.SotrudTip = 2 THEN'
      
        '                                                                ' +
        '        '#39#1069#1082#1089#1087#1077#1076#1080#1094#1080#1103#39
      ''
      '            End) as SotrudName,'
      '          (Case WHEN  NaklR.Buh = 1 THEN '#39#1082#39
      '                    WHEN  NaklR.Buh = 2 THEN '#39#1041#39
      '                     WHEN NaklR.Buh = 3 THEN '#39#1050#39
      '            End) as BuhLetter, AddressPost.Address'
      'from Koreshok,NaklR,Post, KoreshokNakl, AddressPost'
      'where KoreshokNakl.KoreshokNo=Koreshok.KoreshokNo   and'
      '      Koreshok.PostNo= Post.PostNo and'
      '      NaklR.NaklNo=KoreshokNakl.NaklNo and'
      '      NaklR.AddressNo =  AddressPost.AddressNo and'
      '      NaklR.PostNo =  AddressPost.PostNo and'
      '      NaklR.SummaDolg > 0 and'
      '      Koreshok.KoreshokNo = :KoreshokNo  and'
      '      Koreshok.Condition = 1'
      'order by NaklR.DateNakl,NaklR.Nom'
      ' ')
    Macros = <>
    Left = 158
    Top = 111
    ParamData = <
      item
        DataType = ftInteger
        Name = 'KoreshokNo'
        ParamType = ptInput
        Value = 0
      end>
    object quKoreshoksZayavka: TBCDField
      FieldName = 'Zayavka'
      Origin = 'KoreshokNakl.SummaZayavki'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshoksSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'Koreshok.SummaZayavki'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quKoreshoksNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'NaklR.Nom'
    end
    object quKoreshoksDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'NaklR.DateNakl'
    end
    object quKoreshoksSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'NaklR.SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quKoreshoksNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quKoreshoksSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 50
    end
    object quKoreshoksKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
    end
    object quKoreshoksDateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
    end
    object quKoreshoksBuhLetter: TStringField
      FieldName = 'BuhLetter'
      FixedChar = True
      Size = 1
    end
    object quKoreshoksAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object quSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Sotrud.SotrudName,  Koreshok.KoreshokNo, Koreshok.DateKor' +
        'eshok'
      'FROM Koreshok, Sotrud '
      'WHERE Koreshok.SotrudNo = Sotrud.SotrudNo and'
      '               Koreshok.KoreshokNo = :KoreshokNo')
    Macros = <>
    Left = 174
    Top = 42
    ParamData = <
      item
        DataType = ftInteger
        Name = 'KoreshokNo'
        ParamType = ptInput
      end>
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quSotrudKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
      Origin = 'Koreshok.KoreshokNo'
    end
    object quSotrudDateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
      Origin = 'Koreshok.DateKoreshok'
    end
  end
end
