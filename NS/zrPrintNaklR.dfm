object fmzrPrintNaklR: TfmzrPrintNaklR
  Left = 26
  Top = 146
  Width = 998
  Height = 592
  Caption = 'fmzrPrintNaklR'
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
    Left = 5
    Top = 137
    Width = 138
    Height = 74
    DataSet = quRashod
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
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
    object zrvVidName: TZRField
      Format.Width = 30
      DataField = 'VidName'
      DataSet = quRashod
    end
    object zrvKol: TZRField
      Format.DisplayMask = '0.###'
      Format.Width = 19
      DataField = 'Kol'
      DataSet = quRashod
    end
    object zrvPriceOut: TZRField
      Format.DisplayMask = '0.00##'
      Format.Width = 19
      DataField = 'PriceOut'
      DataSet = quRashod
    end
    object zrvPriceWithOutNDS: TZRField
      Format.DisplayMask = '0.000000'
      Format.Width = 10
      DataField = 'PriceWithOutNDS'
      DataSet = quRashod
    end
    object zrvNameLong: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quNaklR
    end
    object zrvSelfNameLong: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object zrvNom: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quNaklR
    end
    object zrvDateNakl: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object zrvSummaWithOutNDS: TZRField
      Format.DisplayMask = '0.000000'
      Format.Width = 10
      DataField = 'SummaWithOunNDS'
      DataSet = quRashod
    end
    object zrvServiceName: TZRField
      Format.Width = 15
      DataField = 'ServiceName'
      DataSet = quNaklR
    end
    object zrvLicenseNo: TZRField
      Format.Width = 15
      DataField = 'LicenseNo'
      DataSet = quSelfPost
    end
    object zrvOKPO: TZRField
      Format.Width = 10
      DataField = 'OKPO'
      DataSet = quNaklR
    end
    object zrvNameBuh: TZRExpression
      OnGetValue = zrvNameBuhGetValue
    end
    object zrvRealSumma: TZRExpression
      OnGetValue = zrvRealSummaGetValue
    end
    object zrvAddress: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quNaklR
    end
    object zrvSertificat: TZRField
      Format.Width = 60
      DataField = 'Sertificat'
      DataSet = quRashod
    end
    object zrvNalogNom: TZRField
      Format.Width = 10
      DataField = 'NalogNom'
      DataSet = quNaklR
    end
    object zrvSelfData: TZRExpression
      OnGetValue = zrvSelfDataGetValue
    end
    object ZReport1Header: TZRBand
      Left = 1
      Top = 11
      Width = 136
      Height = 14
      Stretch = False
      BandType = zbtHeader
      object ZRLabel38: TZRLabel
        Left = 3
        Top = 10
        Width = 8
        Height = 4
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #8470
        WordWrap = True
      end
      object ZRLabel2: TZRLabel
        Left = 4
        Top = 0
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
      end
      object ZRLabel3: TZRLabel
        Left = 3
        Top = 2
        Width = 8
        Height = 1
        Caption = #1054#1090' '#1082#1086#1075#1086':'
      end
      object ZRLabel4: TZRLabel
        Left = 85
        Top = 2
        Width = 9
        Height = 1
        Caption = #1051#1080#1094#1077#1085#1079#1080#1103
        WordWrap = True
      end
      object ZRLabel5: TZRLabel
        Left = 3
        Top = 8
        Width = 10
        Height = 1
        AutoSize = zasWidth
        Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077':'
        WordWrap = True
      end
      object ZRLabel7: TZRLabel
        Left = 3
        Top = 9
        Width = 10
        Height = 1
        Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090':'
        WordWrap = True
      end
      object ZRLabel39: TZRLabel
        Left = 11
        Top = 10
        Width = 47
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        WordWrap = True
      end
      object ZRLabel41: TZRLabel
        Left = 77
        Top = 10
        Width = 6
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1045#1076'. '#1080#1079#1084'.'
        WordWrap = True
      end
      object ZRLabel1: TZRLabel
        Left = 26
        Top = 0
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '   '#1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
        Variable = zrvNom
      end
      object ZRLabel156: TZRLabel
        Left = 34
        Top = 0
        Width = 2
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1086#1090
      end
      object ZRLabel157: TZRLabel
        Left = 3
        Top = 5
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel158: TZRLabel
        Left = 12
        Top = 2
        Width = 71
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = zrvSelfNameLong
      end
      object ZRLabel159: TZRLabel
        Left = 12
        Top = 5
        Width = 71
        Height = 2
        FontStyles = [zfsBold]
        Variable = zrvNameLong
        WordWrap = True
      end
      object ZRLabel160: TZRLabel
        Left = 85
        Top = 5
        Width = 4
        Height = 1
        Caption = #1050#1086#1076
        WordWrap = True
      end
      object ZRLabel161: TZRLabel
        Left = 90
        Top = 5
        Width = 13
        Height = 1
        Caption = #1050#1086#1076
        Variable = zrvOKPO
        WordWrap = True
      end
      object ZRLabel162: TZRLabel
        Left = 105
        Top = 5
        Width = 14
        Height = 1
        Caption = #1054#1087#1090#1086#1074#1072#1103
        Variable = zrvServiceName
        WordWrap = True
      end
      object ZRLabel6: TZRLabel
        Left = 14
        Top = 9
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel8: TZRLabel
        Left = 83
        Top = 10
        Width = 8
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1086#1083'-'#1074#1086
        WordWrap = True
      end
      object ZRLabel11: TZRLabel
        Left = 91
        Top = 10
        Width = 13
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1077#1085#1072' '#1073#1077#1079' '#1053#1044#1057
        WordWrap = True
      end
      object ZRLabel12: TZRLabel
        Left = 104
        Top = 10
        Width = 12
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1077#1085#1072' '#1089' '#1053#1044#1057
        WordWrap = True
      end
      object ZRLabel13: TZRLabel
        Left = 116
        Top = 10
        Width = 15
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1084#1072' '#1073#1077#1079' '#1053#1044#1057
        WordWrap = True
      end
      object ZRLabel16: TZRLabel
        Left = 37
        Top = 0
        Width = 11
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = 'ZRLabel16'
        Variable = zrvDateNakl
      end
      object ZRLabel17: TZRLabel
        Left = 95
        Top = 2
        Width = 14
        Height = 1
        Caption = 'ZRLabel17'
        Variable = zrvLicenseNo
      end
      object ZRLabel18: TZRLabel
        Left = 14
        Top = 8
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel10: TZRLabel
        Left = 2
        Top = 0
        Width = 2
        Height = 1
        Caption = 'ZRLabel10'
        Variable = zrvNameBuh
      end
      object ZRLabel27: TZRLabel
        Left = 85
        Top = 7
        Width = 41
        Height = 1
        Caption = 'ZRLabel27'
        Variable = zrvRealSumma
      end
      object ZRLabel36: TZRLabel
        Left = 73
        Top = 0
        Width = 57
        Height = 2
        Visible = False
        Caption = 'ZRLabel36'
        WordWrap = True
      end
      object ZRLabel42: TZRLabel
        Left = 13
        Top = 7
        Width = 70
        Height = 1
        Caption = 'ZRLabel42'
        Variable = zrvAddress
      end
      object ZRLabel49: TZRLabel
        Left = 3
        Top = 7
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089':'
      end
      object ZRLabel64: TZRLabel
        Left = 58
        Top = 10
        Width = 19
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1077#1088#1090#1080#1092#1080#1082#1072#1090
        WordWrap = True
      end
      object ZRLabel174: TZRLabel
        Left = 120
        Top = 5
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Variable = zrvNalogNom
        WordWrap = True
      end
      object ZRLabel175: TZRLabel
        Left = 13
        Top = 3
        Width = 70
        Height = 2
        Caption = #1050#1086#1084#1091':'
        Variable = zrvSelfData
        WordWrap = True
      end
    end
    object ZReport1Detail: TZRBand
      Left = 1
      Top = 25
      Width = 136
      Height = 1
      Stretch = True
      BandType = zbtDetail
      object ZRLabel51: TZRLabel
        Left = 10
        Top = 0
        Width = 13
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        Caption = '2'
        Variable = zrvVidName
        WordWrap = True
      end
      object ZRLabel52: TZRLabel
        Left = 23
        Top = 0
        Width = 35
        Height = 1
        Frame.Right = 1
        AutoSize = zasHeight
        Caption = '3'
        Variable = zrvNameTovar
        WordWrap = True
      end
      object ZRLabel55: TZRLabel
        Left = 91
        Top = 0
        Width = 13
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvPriceWithOutNDS
        WordWrap = True
      end
      object ZRLabel53: TZRLabel
        Left = 77
        Top = 0
        Width = 6
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        Caption = '4'
        Variable = zrvEdIzm
        WordWrap = True
      end
      object ZRLabel54: TZRLabel
        Left = 83
        Top = 0
        Width = 8
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '5'
        Variable = zrvKol
        WordWrap = True
      end
      object ZRLabel14: TZRLabel
        Left = 104
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvPriceOut
        WordWrap = True
      end
      object ZRLabel15: TZRLabel
        Left = 116
        Top = 0
        Width = 15
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvSummaWithOutNDS
        WordWrap = True
      end
      object ZRSystemLabel1: TZRSystemLabel
        Left = 3
        Top = 0
        Width = 8
        Height = 1
        Frame.Left = 1
        AutoSize = zasWidth
        DataKind = zsdRecordNumber
      end
      object ZRLabel65: TZRLabel
        Left = 58
        Top = 0
        Width = 19
        Height = 1
        Frame.Right = 1
        AutoSize = zasHeight
        Caption = '3'
        Variable = zrvSertificat
        WordWrap = True
      end
    end
  end
  object ZReport2: TZReport
    Left = 71
    Top = 138
    Width = 138
    Height = 60
    DataSet = quRashodTara
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Margins.Left = 1
    Minimized = True
    object zrvNameTara: TZRField
      Format.Width = 30
      DataField = 'NameTara'
      DataSet = quRashodTara
    end
    object zrvPrice: TZRField
      Format.DisplayMask = '0.00##'
      Format.Width = 19
      DataField = 'Price'
      DataSet = quRashodTara
    end
    object zrvPriceWithOutNDS0: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 10
      DataField = 'PriceWithOutNDS'
      DataSet = quRashodTara
    end
    object zrvKol0: TZRField
      Format.DisplayMask = '0.###'
      Format.Width = 20
      DataField = 'Kol'
      DataSet = quRashodTara
    end
    object zrvSummaWihoutNDS: TZRExpression
      Format.DisplayMask = '0.00####'
      OnGetValue = zrvSummaWihoutNDSGetValue
    end
    object zrvEdIzm0: TZRField
      Format.Width = 5
      DataField = 'EdIzm'
      DataSet = quRashodTara
    end
    object ZReport2DetailHeader: TZRBand
      Left = 1
      Top = 11
      Width = 136
      Height = 4
      Stretch = False
      BandType = zbtDetailHeader
      object ZRLabel20: TZRLabel
        Left = 11
        Top = 0
        Width = 66
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        WordWrap = True
      end
      object ZRLabel21: TZRLabel
        Left = 83
        Top = 0
        Width = 8
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1086#1083'-'#1074#1086
        WordWrap = True
      end
      object ZRLabel22: TZRLabel
        Left = 3
        Top = 0
        Width = 8
        Height = 4
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #8470
        WordWrap = True
      end
      object ZRLabel23: TZRLabel
        Left = 77
        Top = 0
        Width = 6
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1045#1076'. '#1080#1079#1084'.'
        WordWrap = True
      end
      object ZRLabel24: TZRLabel
        Left = 91
        Top = 0
        Width = 25
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1077#1085#1072' '#1073#1077#1079' '#1053#1044#1057
        WordWrap = True
      end
      object ZRLabel26: TZRLabel
        Left = 116
        Top = 0
        Width = 15
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1084#1072' '#1073#1077#1079' '#1053#1044#1057
        WordWrap = True
      end
    end
    object ZReport2Detail: TZRBand
      Left = 1
      Top = 15
      Width = 136
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel19: TZRLabel
        Left = 11
        Top = 0
        Width = 66
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        Caption = 'ZRLabel19'
        Variable = zrvNameTara
      end
      object ZRSystemLabel2: TZRSystemLabel
        Left = 3
        Top = 0
        Width = 8
        Height = 1
        Frame.Left = 1
        AutoSize = zasWidth
        DataKind = zsdRecordNumber
      end
      object ZRLabel28: TZRLabel
        Left = 77
        Top = 0
        Width = 6
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        Variable = zrvEdIzm0
        WordWrap = True
      end
      object ZRLabel29: TZRLabel
        Left = 83
        Top = 0
        Width = 8
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '5'
        Variable = zrvKol0
        WordWrap = True
      end
      object ZRLabel43: TZRLabel
        Left = 91
        Top = 0
        Width = 25
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvPriceWithOutNDS0
        WordWrap = True
      end
      object ZRLabel45: TZRLabel
        Left = 116
        Top = 0
        Width = 15
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvSummaWihoutNDS
        WordWrap = True
      end
    end
    object ZReport2DetailFooter: TZRBand
      Left = 1
      Top = 16
      Width = 136
      Height = 2
      Stretch = False
      BandType = zbtDetailFooter
      object ZRFrameLine2: TZRFrameLine
        Left = 3
        Top = 0
        Width = 128
        Height = 1
        Frame.Top = 1
      end
    end
  end
  object ZReport4: TZReport
    Left = 150
    Top = 140
    Width = 168
    Height = 60
    DataSet = quSelfPost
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
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object zrvAllSummaWithOutNDS: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrvAllSummaWithOutNDSGetValue
    end
    object zrvSummaString: TZRExpression
      OnGetValue = zrvSummaStringGetValue
    end
    object zrvKolString: TZRExpression
      OnGetValue = zrvKolStringGetValue
    end
    object zrvSummaNakl: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrvSummaNaklGetValue
    end
    object zrvAllSummaNDS: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrvAllSummaNDSGetValue
    end
    object zrvDateNakl2: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object zrvFIO: TZRExpression
      OnGetValue = zrvFIOGetValue
    end
    object zrvPlaceCreation: TZRExpression
      OnGetValue = zrvPlaceCreationGetValue
    end
    object ZReport4Group: TZRGroup
    end
    object ZReport4Header: TZRBand
      Left = 1
      Top = 11
      Width = 166
      Height = 26
      Frame.Bottom = 1
      Stretch = False
      BandType = zbtHeader
      object ZRLabel46: TZRLabel
        Left = 3
        Top = 10
        Width = 76
        Height = 1
        Variable = zrvFIO
        WordWrap = True
      end
      object ZRLabel47: TZRLabel
        Left = 3
        Top = 6
        Width = 18
        Height = 1
        Alignment.X = zawCenter
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1077#1076#1080#1085#1080#1094':'
        WordWrap = True
      end
      object ZRLabel48: TZRLabel
        Left = 22
        Top = 6
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
        Caption = '1'
        Variable = zrvKolString
      end
      object zrLabelAkziz: TZRLabel
        Left = 101
        Top = 7
        Width = 36
        Height = 1
        Alignment.X = zawCenter
        AutoSize = zasWidth
        Caption = #1040#1082#1094#1080#1079#1085#1099#1081' '#1089#1073#1086#1088' '#1091#1087#1083#1072#1095#1077#1085' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1084
        WordWrap = True
      end
      object ZRLabel50: TZRLabel
        Left = 102
        Top = 1
        Width = 14
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1048#1090#1086#1075#1086' '#1073#1077#1079' '#1053#1044#1057':'
        WordWrap = True
      end
      object ZRLabel56: TZRLabel
        Left = 87
        Top = 12
        Width = 38
        Height = 1
        Caption = #1055#1088#1077#1090#1077#1085#1079#1080#1081' '#1087#1086' '#1082#1086#1083#1080#1095#1077#1089#1090#1074#1091' '#1080' '#1082#1072#1095#1077#1089#1090#1074#1091' '#1085#1077#1090
        WordWrap = True
      end
      object ZRLabel57: TZRLabel
        Left = 88
        Top = 3
        Width = 28
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1042#1089#1077#1075#1086' '#1087#1086' '#1085#1072#1082#1083#1072#1076#1085#1086#1081' '#1085#1072' '#1089#1091#1084#1084#1091':'
        WordWrap = True
      end
      object ZRLabel58: TZRLabel
        Left = 65
        Top = 4
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
        Caption = '1'
        Variable = zrvSummaString
      end
      object ZRLabel59: TZRLabel
        Left = 87
        Top = 10
        Width = 38
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083'__________________________________'
        WordWrap = True
      end
      object ZRLabel60: TZRLabel
        Left = 87
        Top = 11
        Width = 38
        Height = 1
        Alignment.X = zawCenter
        Caption = '/'#1060'.'#1048'.'#1054'/'
        WordWrap = True
      end
      object ZRFrameLine3: TZRFrameLine
        Left = 3
        Top = 0
        Width = 127
        Height = 1
        Frame.Top = 1
      end
      object ZRLabel61: TZRLabel
        Left = 117
        Top = 1
        Width = 13
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvAllSummaWithOutNDS
      end
      object ZRLabel62: TZRLabel
        Left = 117
        Top = 2
        Width = 13
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvAllSummaNDS
      end
      object ZRLabel63: TZRLabel
        Left = 117
        Top = 3
        Width = 13
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaNakl
      end
      object ZRLabel9: TZRLabel
        Left = 108
        Top = 2
        Width = 8
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = #1053#1044#1057':'
      end
      object ZRLabel30: TZRLabel
        Left = 86
        Top = 14
        Width = 40
        Height = 3
        Caption = 
          #1059#1074#1072#1078#1072#1077#1084#1099#1081' '#1087#1086#1082#1091#1087#1072#1090#1077#1083#1100'! '#1045#1089#1083#1080' '#1091' '#1042#1072#1089' '#1080#1084#1077#1102#1090#1089#1103' '#1087#1088#1077#1090#1077#1085#1079#1080#1080' '#1082' '#1085#1072#1096#1077#1081' '#1089#1083#1091#1078#1073 +
          #1077' '#1101#1082#1089#1087#1077#1076#1080#1094#1080#1080', '#1087#1088#1086#1089#1080#1084' '#1042#1072#1089' '#1080#1079#1083#1086#1078#1080#1090#1100' '#1080#1093' '#1085#1080#1078#1077
        WordWrap = True
      end
      object ZRFrameLine1: TZRFrameLine
        Left = 86
        Top = 18
        Width = 40
        Height = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine4: TZRFrameLine
        Left = 86
        Top = 20
        Width = 40
        Height = 1
        Frame.Bottom = 1
      end
      object ZRLabel31: TZRLabel
        Left = 4
        Top = 14
        Width = 16
        Height = 1
        Caption = #1040#1082#1090' '#8470'________'#1086#1090
      end
      object ZRLabel32: TZRLabel
        Left = 19
        Top = 14
        Width = 13
        Height = 1
        Caption = 'ZRLabel32'
        Variable = zrvDateNakl2
      end
      object ZRLabel33: TZRLabel
        Left = 4
        Top = 16
        Width = 27
        Height = 1
        Caption = #1041#1086#1081'________'#1096#1090'.'
      end
      object ZRLabel34: TZRLabel
        Left = 4
        Top = 18
        Width = 27
        Height = 1
        Caption = #1053#1077#1076#1086#1074#1086#1079'________'#1096#1090'.'
      end
      object ZRLabel35: TZRLabel
        Left = 17
        Top = 20
        Width = 22
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'__________'#1052'.'#1055'.'
      end
      object ZRLabel37: TZRLabel
        Left = 3
        Top = 1
        Width = 9
        Height = 1
        AutoSize = zasWidth
        Caption = 'ZRLabel37'
      end
      object ZRLabel40: TZRLabel
        Left = 3
        Top = 2
        Width = 9
        Height = 1
        AutoSize = zasWidth
        Caption = 'ZRLabel40'
      end
      object ZRLabel176: TZRLabel
        Left = 3
        Top = 7
        Width = 76
        Height = 1
        Caption = 'PlaceCreation'
        Variable = zrvPlaceCreation
        WordWrap = True
      end
    end
  end
  object ZReport3: TZReport
    Left = 118
    Top = 136
    Width = 138
    Height = 74
    DataSet = quRashodTara
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object zrNameTara: TZRField
      Format.Width = 30
      DataField = 'NameTara'
      DataSet = quRashodTara
    end
    object zrKol: TZRField
      Format.DisplayMask = '0.###'
      Format.Width = 20
      DataField = 'Kol'
      DataSet = quRashodTara
    end
    object zrPrice: TZRField
      Format.Width = 19
      DataField = 'Price'
      DataSet = quRashodTara
    end
    object zrPriceWithOutNDS: TZRField
      Format.Width = 10
      DataField = 'PriceWithOutNDS'
      DataSet = quRashodTara
    end
    object zrSummaWihoutNDS: TZRExpression
      OnGetValue = zrvSummaWihoutNDSGetValue
    end
    object zrNom: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quNaklR
    end
    object zrDateNakl: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object zrNameLong: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quNaklR
    end
    object zrOKPO: TZRField
      Format.Width = 10
      DataField = 'OKPO'
      DataSet = quNaklR
    end
    object zrAddress: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quNaklR
    end
    object zrServiceName: TZRField
      Format.Width = 15
      DataField = 'ServiceName'
      DataSet = quNaklR
    end
    object zrSelfNameLong: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object zrLicenseNo: TZRField
      Format.Width = 15
      DataField = 'LicenseNo'
      DataSet = quSelfPost
    end
    object ZRBand1: TZRBand
      Left = 1
      Top = 11
      Width = 136
      Height = 12
      Stretch = False
      BandType = zbtHeader
      object ZRLabel67: TZRLabel
        Left = 4
        Top = 0
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
      end
      object ZRLabel68: TZRLabel
        Left = 3
        Top = 2
        Width = 8
        Height = 1
        Caption = #1054#1090' '#1082#1086#1075#1086':'
      end
      object ZRLabel69: TZRLabel
        Left = 91
        Top = 2
        Width = 9
        Height = 1
        Caption = #1051#1080#1094#1077#1085#1079#1080#1103
        WordWrap = True
      end
      object ZRLabel70: TZRLabel
        Left = 3
        Top = 7
        Width = 10
        Height = 1
        AutoSize = zasWidth
        Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077':'
        WordWrap = True
      end
      object ZRLabel71: TZRLabel
        Left = 3
        Top = 8
        Width = 10
        Height = 1
        Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090':'
        WordWrap = True
      end
      object ZRLabel74: TZRLabel
        Left = 26
        Top = 0
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '   '#1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
        Variable = zrNom
      end
      object ZRLabel75: TZRLabel
        Left = 34
        Top = 0
        Width = 2
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1086#1090
      end
      object ZRLabel76: TZRLabel
        Left = 3
        Top = 3
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel77: TZRLabel
        Left = 12
        Top = 2
        Width = 52
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = zrSelfNameLong
      end
      object ZRLabel78: TZRLabel
        Left = 12
        Top = 3
        Width = 52
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Variable = zrNameLong
      end
      object ZRLabel79: TZRLabel
        Left = 91
        Top = 4
        Width = 4
        Height = 1
        Caption = #1050#1086#1076
        WordWrap = True
      end
      object ZRLabel80: TZRLabel
        Left = 96
        Top = 4
        Width = 13
        Height = 1
        Caption = #1050#1086#1076
        Variable = zrOKPO
        WordWrap = True
      end
      object ZRLabel81: TZRLabel
        Left = 117
        Top = 4
        Width = 14
        Height = 1
        Caption = #1054#1087#1090#1086#1074#1072#1103
        Variable = zrServiceName
        WordWrap = True
      end
      object ZRLabel82: TZRLabel
        Left = 14
        Top = 8
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel87: TZRLabel
        Left = 37
        Top = 0
        Width = 11
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = 'ZRLabel16'
        Variable = zrDateNakl
      end
      object ZRLabel88: TZRLabel
        Left = 101
        Top = 2
        Width = 14
        Height = 1
        Caption = 'ZRLabel17'
        Variable = zrLicenseNo
      end
      object ZRLabel89: TZRLabel
        Left = 14
        Top = 7
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel90: TZRLabel
        Left = 2
        Top = 0
        Width = 2
        Height = 1
      end
      object ZRLabel91: TZRLabel
        Left = 91
        Top = 6
        Width = 41
        Height = 1
        Caption = 'ZRLabel27'
      end
      object ZRLabel92: TZRLabel
        Left = 73
        Top = 0
        Width = 61
        Height = 2
        WordWrap = True
      end
      object ZRLabel93: TZRLabel
        Left = 12
        Top = 4
        Width = 56
        Height = 3
        Caption = 'ZRLabel42'
        Variable = zrAddress
        WordWrap = True
      end
      object ZRLabel94: TZRLabel
        Left = 3
        Top = 4
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089':'
      end
      object ZRLabel66: TZRLabel
        Left = 3
        Top = 9
        Width = 8
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #8470
        WordWrap = True
      end
      object ZRLabel72: TZRLabel
        Left = 11
        Top = 9
        Width = 55
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        WordWrap = True
      end
      object ZRLabel73: TZRLabel
        Left = 66
        Top = 9
        Width = 12
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1045#1076'.'#1080#1079#1084'.'
        WordWrap = True
      end
      object ZRLabel83: TZRLabel
        Left = 78
        Top = 9
        Width = 12
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1086#1083'-'#1074#1086
        WordWrap = True
      end
      object ZRLabel84: TZRLabel
        Left = 90
        Top = 9
        Width = 14
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1077#1085#1072' '#1073#1077#1079' '#1053#1044#1057
        WordWrap = True
      end
      object ZRLabel85: TZRLabel
        Left = 104
        Top = 9
        Width = 13
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1077#1085#1072' '#1089' '#1053#1044#1057
        WordWrap = True
      end
      object ZRLabel86: TZRLabel
        Left = 117
        Top = 9
        Width = 19
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1084#1072' '#1073#1077#1079' '#1053#1044#1057
        WordWrap = True
      end
    end
    object ZRBand2: TZRBand
      Left = 1
      Top = 23
      Width = 136
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel95: TZRLabel
        Left = 117
        Top = 0
        Width = 19
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrSummaWihoutNDS
        WordWrap = True
      end
      object ZRLabel96: TZRLabel
        Left = 104
        Top = 0
        Width = 13
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrPrice
        WordWrap = True
      end
      object ZRLabel97: TZRLabel
        Left = 90
        Top = 0
        Width = 14
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrPriceWithOutNDS
        WordWrap = True
      end
      object ZRLabel98: TZRLabel
        Left = 78
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '5'
        Variable = zrKol
        WordWrap = True
      end
      object ZRLabel99: TZRLabel
        Left = 66
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRSystemLabel3: TZRSystemLabel
        Left = 3
        Top = 0
        Width = 8
        Height = 1
        Frame.Left = 1
        AutoSize = zasWidth
        DataKind = zsdRecordNumber
      end
      object ZRLabel100: TZRLabel
        Left = 10
        Top = 0
        Width = 56
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        Caption = 'ZRLabel19'
        Variable = zrNameTara
      end
    end
    object ZReport3Footer: TZRBand
      Left = 1
      Top = 24
      Width = 136
      Height = 2
      Stretch = False
      BandType = zbtFooter
      object ZRFrameLine5: TZRFrameLine
        Left = 3
        Top = 0
        Width = 133
        Height = 1
        Frame.Top = 1
      end
    end
  end
  object ZReport5: TZReport
    Left = 191
    Top = 139
    Width = 138
    Height = 74
    DataSet = quTaraPak
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object zNameLong: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object ZRExpression1: TZRExpression
      OnGetValue = zrvSummaWihoutNDSGetValue
    end
    object ZRFNameLong: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quNaklR
    end
    object ZRFOKPO: TZRField
      Format.Width = 10
      DataField = 'OKPO'
      DataSet = quNaklR
    end
    object ZRFSelfNameLong: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object zrvNameTara0: TZRField
      Format.Width = 30
      DataField = 'NameTara'
      DataSet = quTaraPak
    end
    object zrvPrice0: TZRField
      Format.DisplayMask = '0.00'
      Format.Width = 19
      DataField = 'Price'
      DataSet = quTaraPak
    end
    object zDateNakl: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object zretAddress: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quNaklR
    end
    object zrvfNom: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quNaklR
    end
    object zrvDolg: TZRField
      Format.Width = 33
      DataField = 'Dolg'
      DataSet = quTaraPak
    end
    object ZReport5Group: TZRGroup
    end
    object ZRBand3: TZRBand
      Left = 1
      Top = 11
      Width = 136
      Height = 10
      Stretch = False
      BandType = zbtHeader
      object ZRLabel101: TZRLabel
        Left = 4
        Top = 1
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1042#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
      end
      object ZRLabel102: TZRLabel
        Left = 3
        Top = 2
        Width = 8
        Height = 1
        Caption = #1054#1090' '#1082#1086#1075#1086':'
      end
      object ZRLabel106: TZRLabel
        Left = 26
        Top = 1
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '_________ '
      end
      object ZRLabel107: TZRLabel
        Left = 34
        Top = 1
        Width = 2
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1086#1090
      end
      object ZRLabel108: TZRLabel
        Left = 3
        Top = 6
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel109: TZRLabel
        Left = 12
        Top = 2
        Width = 52
        Height = 3
        FontStyles = [zfsBold, zfsItalic]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = ZRFNameLong
        WordWrap = True
      end
      object ZRLabel110: TZRLabel
        Left = 12
        Top = 6
        Width = 52
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Variable = ZRFSelfNameLong
      end
      object ZRLabel115: TZRLabel
        Left = 37
        Top = 1
        Width = 12
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '_________________'
        Variable = zDateNakl
      end
      object ZRLabel118: TZRLabel
        Left = 2
        Top = 1
        Width = 2
        Height = 1
      end
      object ZRLabel123: TZRLabel
        Left = 3
        Top = 7
        Width = 9
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #8470
        WordWrap = True
      end
      object ZRLabel124: TZRLabel
        Left = 19
        Top = 7
        Width = 47
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        WordWrap = True
      end
      object ZRLabel126: TZRLabel
        Left = 66
        Top = 7
        Width = 12
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1042#1086#1079#1074#1088#1072#1090', '#1096#1090
        WordWrap = True
      end
      object ZRLabel127: TZRLabel
        Left = 78
        Top = 7
        Width = 14
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1077#1085#1072
        WordWrap = True
      end
      object ZRLabel129: TZRLabel
        Left = 92
        Top = 7
        Width = 18
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1084#1072
        WordWrap = True
      end
      object ZRLabel134: TZRLabel
        Left = 12
        Top = 5
        Width = 76
        Height = 1
        Caption = 'ZRLabel42'
        Variable = zretAddress
      end
      object ZRLabel137: TZRLabel
        Left = 3
        Top = 5
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089':'
      end
      object ZRLabel148: TZRLabel
        Left = 12
        Top = 7
        Width = 7
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1044#1086#1083#1075
        WordWrap = True
      end
      object ZRLabel163: TZRLabel
        Left = 110
        Top = 7
        Width = 14
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1054#1089#1090#1072#1090#1086#1082
        WordWrap = True
      end
    end
    object ZRBand4: TZRBand
      Left = 1
      Top = 21
      Width = 136
      Height = 2
      Stretch = False
      BandType = zbtDetail
      object ZRLabel130: TZRLabel
        Left = 92
        Top = 0
        Width = 18
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        WordWrap = True
      end
      object ZRLabel132: TZRLabel
        Left = 78
        Top = 0
        Width = 14
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = 'Price'
        Variable = zrvPrice0
        WordWrap = True
      end
      object ZRLabel133: TZRLabel
        Left = 66
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        WordWrap = True
      end
      object ZRSystemLabel4: TZRSystemLabel
        Left = 3
        Top = 0
        Width = 9
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        DataKind = zsdRecordNumber
      end
      object ZRLabel135: TZRLabel
        Left = 19
        Top = 0
        Width = 47
        Height = 1
        Frame.Right = 1
        Caption = 'ZRLabel19'
        Variable = zrvNameTara0
      end
      object ZRFrameLine7: TZRFrameLine
        Left = 3
        Top = 1
        Width = 121
        Height = 1
        Frame.Top = 1
      end
      object ZRLabel155: TZRLabel
        Left = 12
        Top = 0
        Width = 7
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        Caption = 'Dolg'
        Variable = zrvDolg
        WordWrap = True
      end
      object ZRLabel173: TZRLabel
        Left = 110
        Top = 0
        Width = 14
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        WordWrap = True
      end
    end
    object ZRBand5: TZRBand
      Left = 1
      Top = 23
      Width = 136
      Height = 8
      Stretch = False
      BandType = zbtFooter
      object ZRLabel103: TZRLabel
        Left = 78
        Top = 0
        Width = 14
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1048#1090#1086#1075#1086' '#1073#1077#1079' '#1053#1044#1057':'
      end
      object ZRLabel104: TZRLabel
        Left = 88
        Top = 1
        Width = 4
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1053#1044#1057':'
      end
      object ZRLabel105: TZRLabel
        Left = 64
        Top = 2
        Width = 28
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1042#1089#1077#1075#1086' '#1087#1086' '#1085#1072#1082#1083#1072#1076#1085#1086#1081' '#1085#1072' '#1089#1091#1084#1084#1091':'
      end
      object ZRLabel111: TZRLabel
        Left = 93
        Top = 0
        Width = 16
        Height = 1
        FontStyles = [zfsBold]
        Caption = '_______________________'
      end
      object ZRLabel112: TZRLabel
        Left = 93
        Top = 1
        Width = 16
        Height = 1
        FontStyles = [zfsBold]
        Caption = '_______________________'
      end
      object ZRLabel113: TZRLabel
        Left = 93
        Top = 2
        Width = 16
        Height = 1
        FontStyles = [zfsBold]
        Caption = '_______________________'
      end
      object ZRLabel114: TZRLabel
        Left = 30
        Top = 4
        Width = 77
        Height = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
      end
      object ZRLabel116: TZRLabel
        Left = 22
        Top = 5
        Width = 30
        Height = 1
        FontStyles = [zfsBold]
        Caption = '_______________________'
      end
      object ZRLabel117: TZRLabel
        Left = 4
        Top = 5
        Width = 18
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1077#1076#1080#1085#1080#1094':'
      end
      object ZRLabel119: TZRLabel
        Left = 15
        Top = 7
        Width = 29
        Height = 1
        FontStyles = [zfsBold]
        Caption = '_______________________'
      end
      object ZRLabel120: TZRLabel
        Left = 4
        Top = 7
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1054#1090#1087#1091#1089#1090#1080#1083
      end
      object ZRLabel121: TZRLabel
        Left = 67
        Top = 7
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1055#1086#1083#1091#1095#1080#1083
      end
      object ZRLabel122: TZRLabel
        Left = 78
        Top = 7
        Width = 29
        Height = 1
        FontStyles = [zfsBold]
        Caption = '_______________________'
      end
      object ZRLabel25: TZRLabel
        Left = 28
        Top = 0
        Width = 9
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '_________________'
        Variable = zrvfNom
      end
      object ZRLabel44: TZRLabel
        Left = 40
        Top = 0
        Width = 12
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '_________________'
        Variable = zDateNakl
      end
      object ZRLabel146: TZRLabel
        Left = 3
        Top = 0
        Width = 24
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = #1050' '#1088#1072#1089#1093#1086#1076#1085#1086#1081' '#1085#1072#1082#1083#1072#1076#1085#1086#1081' '#8470
      end
      object ZRLabel147: TZRLabel
        Left = 37
        Top = 0
        Width = 3
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = #1086#1090
      end
    end
  end
  object ZReport6: TZReport
    Left = 234
    Top = 136
    Width = 167
    Height = 59
    DataSet = quSelfPost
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
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object zrAllSummaWithOutNDS: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrAllSummaWithOutNDSGetValue
    end
    object zrSummaString: TZRExpression
      OnGetValue = zrvSummaStringGetValue
    end
    object zrKolString: TZRExpression
      OnGetValue = zrvKolStringGetValue
    end
    object zrSummaNakl: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrSummaNaklGetValue
    end
    object zrAllSummaNDS: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrAllSummaNDSGetValue
    end
    object zrnDateNakl: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object ZRBand6: TZRBand
      Left = 1
      Top = 11
      Width = 165
      Height = 5
      Stretch = False
      BandType = zbtHeader
      object ZRLabel125: TZRLabel
        Left = 1
        Top = 4
        Width = 38
        Height = 1
        Caption = #1054#1090#1087#1091#1089#1090#1080#1083'___________________________________'
        WordWrap = True
      end
      object ZRLabel128: TZRLabel
        Left = 3
        Top = 2
        Width = 18
        Height = 1
        Alignment.X = zawCenter
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1077#1076#1080#1085#1080#1094':'
        WordWrap = True
      end
      object ZRLabel131: TZRLabel
        Left = 22
        Top = 2
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
        Caption = '1'
        Variable = zrKolString
      end
      object ZRLabel136: TZRLabel
        Left = 96
        Top = 0
        Width = 14
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1048#1090#1086#1075#1086' '#1073#1077#1079' '#1053#1044#1057':'
        WordWrap = True
      end
      object ZRLabel138: TZRLabel
        Left = 82
        Top = 2
        Width = 28
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1042#1089#1077#1075#1086' '#1087#1086' '#1085#1072#1082#1083#1072#1076#1085#1086#1081' '#1085#1072' '#1089#1091#1084#1084#1091':'
        WordWrap = True
      end
      object ZRLabel139: TZRLabel
        Left = 78
        Top = 3
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
        Caption = '1'
        Variable = zrSummaString
      end
      object ZRLabel140: TZRLabel
        Left = 85
        Top = 4
        Width = 38
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083'__________________________________'
        WordWrap = True
      end
      object ZRLabel141: TZRLabel
        Left = 85
        Top = 5
        Width = 38
        Height = 1
        Alignment.X = zawCenter
        Caption = '/'#1060'.'#1048'.'#1054'/'
        WordWrap = True
      end
      object ZRLabel142: TZRLabel
        Left = 111
        Top = 0
        Width = 17
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrAllSummaWithOutNDS
      end
      object ZRLabel143: TZRLabel
        Left = 111
        Top = 1
        Width = 17
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrAllSummaNDS
      end
      object ZRLabel144: TZRLabel
        Left = 111
        Top = 2
        Width = 17
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrSummaNakl
      end
      object ZRLabel145: TZRLabel
        Left = 102
        Top = 1
        Width = 8
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = #1053#1044#1057':'
      end
      object ZRLabel153: TZRLabel
        Left = 3
        Top = 0
        Width = 9
        Height = 1
        AutoSize = zasWidth
        Caption = 'ZRLabel40'
      end
    end
  end
  object ZReport7: TZReport
    Left = 284
    Top = 140
    Width = 138
    Height = 74
    DataSet = quNaklR
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object ZRField1: TZRField
      Format.Width = 50
      DataField = 'NameTovar'
      DataSet = quNaklR
    end
    object ZRField2: TZRField
      Format.Width = 5
      DataField = 'EdIzm'
      DataSet = quNaklR
    end
    object ZRField3: TZRField
      Format.Width = 30
      DataField = 'VidName'
      DataSet = quNaklR
    end
    object ZRField4: TZRField
      Format.Width = 19
      DataField = 'Kol'
      DataSet = quNaklR
    end
    object ZRField5: TZRField
      Format.DisplayMask = '0.00##'
      Format.Width = 19
      DataField = 'PriceOut'
      DataSet = quNaklR
    end
    object ZRField6: TZRField
      Format.DisplayMask = '0.000000'
      Format.Width = 10
      DataField = 'PriceWithOutNDS'
      DataSet = quNaklR
    end
    object ZRField7: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quNaklR
    end
    object ZRField8: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object ZRField9: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quNaklR
    end
    object ZRField10: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object ZRField11: TZRField
      Format.DisplayMask = '0.000000'
      Format.Width = 10
      DataField = 'SummaWithOunNDS'
      DataSet = quNaklR
    end
    object ZRField12: TZRField
      Format.Width = 15
      DataField = 'ServiceName'
      DataSet = quNaklR
    end
    object ZRField13: TZRField
      Format.Width = 15
      DataField = 'LicenseNo'
      DataSet = quSelfPost
    end
    object ZRField14: TZRField
      Format.Width = 10
      DataField = 'OKPO'
      DataSet = quNaklR
    end
    object ZRExpression2: TZRExpression
      OnGetValue = zrvNameBuhGetValue
    end
    object ZRExpression3: TZRExpression
      OnGetValue = zrvRealSummaGetValue
    end
    object ZRField15: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quNaklR
    end
    object ZRField16: TZRField
      Format.Width = 60
      DataField = 'Sertificat'
      DataSet = quNaklR
    end
    object ZRBand7: TZRBand
      Left = 1
      Top = 11
      Width = 136
      Height = 7
      Stretch = False
      BandType = zbtHeader
      object ZRLabel149: TZRLabel
        Left = 4
        Top = 0
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
      end
      object ZRLabel150: TZRLabel
        Left = 3
        Top = 2
        Width = 8
        Height = 1
        Caption = #1054#1090' '#1082#1086#1075#1086':'
      end
      object ZRLabel151: TZRLabel
        Left = 91
        Top = 2
        Width = 9
        Height = 1
        Caption = #1051#1080#1094#1077#1085#1079#1080#1103
        WordWrap = True
      end
      object ZRLabel152: TZRLabel
        Left = 3
        Top = 5
        Width = 10
        Height = 1
        AutoSize = zasWidth
        Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077':'
        WordWrap = True
      end
      object ZRLabel154: TZRLabel
        Left = 3
        Top = 6
        Width = 10
        Height = 1
        Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090':'
        WordWrap = True
      end
      object ZRLabel164: TZRLabel
        Left = 26
        Top = 0
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '   '#1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
        Variable = ZRField9
      end
      object ZRLabel165: TZRLabel
        Left = 34
        Top = 0
        Width = 2
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1086#1090
      end
      object ZRLabel166: TZRLabel
        Left = 3
        Top = 3
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel167: TZRLabel
        Left = 12
        Top = 2
        Width = 52
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = ZRField8
      end
      object ZRLabel168: TZRLabel
        Left = 12
        Top = 3
        Width = 52
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Variable = ZRField7
      end
      object ZRLabel169: TZRLabel
        Left = 91
        Top = 4
        Width = 4
        Height = 1
        Caption = #1050#1086#1076
        WordWrap = True
      end
      object ZRLabel170: TZRLabel
        Left = 96
        Top = 4
        Width = 13
        Height = 1
        Caption = #1050#1086#1076
        Variable = ZRField14
        WordWrap = True
      end
      object ZRLabel171: TZRLabel
        Left = 117
        Top = 4
        Width = 14
        Height = 1
        Caption = #1054#1087#1090#1086#1074#1072#1103
        Variable = ZRField12
        WordWrap = True
      end
      object ZRLabel172: TZRLabel
        Left = 14
        Top = 6
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel177: TZRLabel
        Left = 37
        Top = 0
        Width = 11
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = 'ZRLabel16'
        Variable = ZRField10
      end
      object ZRLabel178: TZRLabel
        Left = 101
        Top = 2
        Width = 14
        Height = 1
        Caption = 'ZRLabel17'
        Variable = ZRField13
      end
      object ZRLabel179: TZRLabel
        Left = 14
        Top = 5
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel180: TZRLabel
        Left = 2
        Top = 0
        Width = 2
        Height = 1
        Caption = 'ZRLabel10'
        Variable = ZRExpression2
      end
      object ZRLabel181: TZRLabel
        Left = 90
        Top = 6
        Width = 41
        Height = 1
        Caption = 'ZRLabel27'
        Variable = ZRExpression3
      end
      object ZRLabel182: TZRLabel
        Left = 73
        Top = 0
        Width = 57
        Height = 2
        Caption = 'ZRLabel36'
        WordWrap = True
      end
      object ZRLabel183: TZRLabel
        Left = 12
        Top = 4
        Width = 56
        Height = 1
        Caption = 'ZRLabel42'
        Variable = ZRField15
      end
      object ZRLabel184: TZRLabel
        Left = 3
        Top = 4
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089':'
      end
    end
  end
  object ZReport8: TZReport
    Left = 346
    Top = 140
    Width = 138
    Height = 74
    DataSet = quRashod
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object ZRField17: TZRField
      Format.Width = 50
      DataField = 'NameTovar'
      DataSet = quRashod
    end
    object ZRField18: TZRField
      Format.Width = 5
      DataField = 'EdIzm'
      DataSet = quRashod
    end
    object ZRField19: TZRField
      Format.Width = 30
      DataField = 'VidName'
      DataSet = quRashod
    end
    object ZRField20: TZRField
      Format.DisplayMask = '0.###'
      Format.Width = 19
      DataField = 'Kol'
      DataSet = quRashod
    end
    object ZRField21: TZRField
      Format.DisplayMask = '0.00##'
      Format.Width = 19
      DataField = 'PriceOut'
      DataSet = quRashod
    end
    object ZRField22: TZRField
      Format.DisplayMask = '0.000000'
      Format.Width = 10
      DataField = 'PriceWithOutNDS'
      DataSet = quRashod
    end
    object ZRField23: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quNaklR
    end
    object ZRField24: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object ZRField25: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quNaklR
    end
    object ZRField26: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object ZRField27: TZRField
      Format.DisplayMask = '0.000000'
      Format.Width = 10
      DataField = 'SummaWithNDS'
      DataSet = quRashod
    end
    object ZRField28: TZRField
      Format.Width = 15
      DataField = 'ServiceName'
      DataSet = quNaklR
    end
    object ZRField29: TZRField
      Format.Width = 15
      DataField = 'LicenseNo'
      DataSet = quSelfPost
    end
    object ZRField30: TZRField
      Format.Width = 10
      DataField = 'OKPO'
      DataSet = quNaklR
    end
    object ZRExpression4: TZRExpression
      OnGetValue = zrvNameBuhGetValue
    end
    object ZRExpression5: TZRExpression
      OnGetValue = zrvRealSummaGetValue
    end
    object ZRField31: TZRField
      Format.Width = 50
      DataField = 'Address'
      DataSet = quNaklR
    end
    object ZRField32: TZRField
      Format.Width = 60
      DataField = 'Sertificat'
      DataSet = quRashod
    end
    object ZRField33: TZRField
      Format.Width = 10
      DataField = 'NalogNom'
      DataSet = quNaklR
    end
    object ZRField34: TZRField
      Format.Width = 250
      DataField = 'Address'
      DataSet = quSelfPost
    end
    object ZRBand8: TZRBand
      Left = 1
      Top = 11
      Width = 136
      Height = 14
      Stretch = False
      BandType = zbtHeader
      object ZRLabel185: TZRLabel
        Left = 3
        Top = 10
        Width = 8
        Height = 4
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #8470
        WordWrap = True
      end
      object ZRLabel186: TZRLabel
        Left = 4
        Top = 0
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
      end
      object ZRLabel187: TZRLabel
        Left = 3
        Top = 2
        Width = 8
        Height = 1
        Caption = #1054#1090' '#1082#1086#1075#1086':'
      end
      object ZRLabel188: TZRLabel
        Left = 85
        Top = 2
        Width = 9
        Height = 1
        Caption = #1051#1080#1094#1077#1085#1079#1080#1103
        WordWrap = True
      end
      object ZRLabel189: TZRLabel
        Left = 3
        Top = 8
        Width = 10
        Height = 1
        AutoSize = zasWidth
        Caption = #1054#1089#1085#1086#1074#1072#1085#1080#1077':'
        WordWrap = True
      end
      object ZRLabel190: TZRLabel
        Left = 3
        Top = 9
        Width = 10
        Height = 1
        Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090':'
        WordWrap = True
      end
      object ZRLabel191: TZRLabel
        Left = 11
        Top = 10
        Width = 47
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        WordWrap = True
      end
      object ZRLabel192: TZRLabel
        Left = 77
        Top = 10
        Width = 8
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1045#1076'. '#1080#1079#1084'.'
        WordWrap = True
      end
      object ZRLabel193: TZRLabel
        Left = 26
        Top = 0
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '   '#1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
        Variable = ZRField25
      end
      object ZRLabel194: TZRLabel
        Left = 34
        Top = 0
        Width = 2
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1086#1090
      end
      object ZRLabel195: TZRLabel
        Left = 3
        Top = 5
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel196: TZRLabel
        Left = 12
        Top = 2
        Width = 71
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = ZRField24
      end
      object ZRLabel197: TZRLabel
        Left = 12
        Top = 5
        Width = 71
        Height = 2
        FontStyles = [zfsBold]
        Variable = ZRField23
        WordWrap = True
      end
      object ZRLabel198: TZRLabel
        Left = 85
        Top = 5
        Width = 4
        Height = 1
        Caption = #1050#1086#1076
        WordWrap = True
      end
      object ZRLabel199: TZRLabel
        Left = 90
        Top = 5
        Width = 13
        Height = 1
        Caption = #1050#1086#1076
        Variable = ZRField30
        WordWrap = True
      end
      object ZRLabel200: TZRLabel
        Left = 105
        Top = 5
        Width = 14
        Height = 1
        Caption = #1054#1087#1090#1086#1074#1072#1103
        Variable = ZRField28
        WordWrap = True
      end
      object ZRLabel201: TZRLabel
        Left = 14
        Top = 9
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel202: TZRLabel
        Left = 85
        Top = 10
        Width = 12
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1086#1083'-'#1074#1086
        WordWrap = True
      end
      object ZRLabel204: TZRLabel
        Left = 97
        Top = 10
        Width = 15
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1077#1085#1072
        WordWrap = True
      end
      object ZRLabel205: TZRLabel
        Left = 112
        Top = 10
        Width = 18
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1084#1072
        WordWrap = True
      end
      object ZRLabel206: TZRLabel
        Left = 37
        Top = 0
        Width = 11
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = 'ZRLabel16'
        Variable = ZRField26
      end
      object ZRLabel207: TZRLabel
        Left = 95
        Top = 2
        Width = 14
        Height = 1
        Caption = 'ZRLabel17'
        Variable = ZRField29
      end
      object ZRLabel208: TZRLabel
        Left = 14
        Top = 8
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel209: TZRLabel
        Left = 2
        Top = 0
        Width = 2
        Height = 1
        Caption = 'ZRLabel10'
        Variable = ZRExpression4
      end
      object ZRLabel210: TZRLabel
        Left = 85
        Top = 7
        Width = 41
        Height = 1
        Caption = 'ZRLabel27'
        Variable = ZRExpression5
      end
      object ZRLabel211: TZRLabel
        Left = 73
        Top = 0
        Width = 57
        Height = 2
        Visible = False
        Caption = 'ZRLabel36'
        WordWrap = True
      end
      object ZRLabel212: TZRLabel
        Left = 13
        Top = 7
        Width = 70
        Height = 1
        Caption = 'ZRLabel42'
        Variable = ZRField31
      end
      object ZRLabel213: TZRLabel
        Left = 3
        Top = 7
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089':'
      end
      object ZRLabel214: TZRLabel
        Left = 58
        Top = 10
        Width = 19
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1077#1088#1090#1080#1092#1080#1082#1072#1090
        WordWrap = True
      end
      object ZRLabel215: TZRLabel
        Left = 120
        Top = 5
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Variable = ZRField33
        WordWrap = True
      end
      object ZRLabel216: TZRLabel
        Left = 13
        Top = 3
        Width = 70
        Height = 2
        Caption = #1050#1086#1084#1091':'
        Variable = ZRField34
        WordWrap = True
      end
    end
    object ZRBand9: TZRBand
      Left = 1
      Top = 25
      Width = 136
      Height = 1
      Stretch = True
      BandType = zbtDetail
      object ZRLabel218: TZRLabel
        Left = 11
        Top = 0
        Width = 47
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        AutoSize = zasHeight
        Caption = '3'
        Variable = ZRField17
        WordWrap = True
      end
      object ZRLabel220: TZRLabel
        Left = 77
        Top = 0
        Width = 8
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        Caption = '4'
        Variable = ZRField18
        WordWrap = True
      end
      object ZRLabel221: TZRLabel
        Left = 85
        Top = 0
        Width = 12
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '5'
        Variable = ZRField20
        WordWrap = True
      end
      object ZRLabel222: TZRLabel
        Left = 97
        Top = 0
        Width = 15
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = ZRField21
        WordWrap = True
      end
      object ZRLabel223: TZRLabel
        Left = 112
        Top = 0
        Width = 18
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = ZRField27
        WordWrap = True
      end
      object ZRSystemLabel5: TZRSystemLabel
        Left = 3
        Top = 0
        Width = 8
        Height = 1
        Frame.Left = 1
        AutoSize = zasWidth
        DataKind = zsdRecordNumber
      end
      object ZRLabel224: TZRLabel
        Left = 58
        Top = 0
        Width = 19
        Height = 1
        Frame.Right = 1
        AutoSize = zasHeight
        Caption = '3'
        Variable = ZRField32
        WordWrap = True
      end
    end
  end
  object ZReport9: TZReport
    Left = 412
    Top = 138
    Width = 168
    Height = 60
    DataSet = quSelfPost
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
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object ZRExpression6: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrvAllSummaWithOutNDSGetValue
    end
    object ZRExpression7: TZRExpression
      OnGetValue = zrvSummaStringGetValue
    end
    object ZRExpression8: TZRExpression
      OnGetValue = zrvKolStringGetValue
    end
    object ZRExpression9: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrvSummaNaklGetValue
    end
    object ZRExpression10: TZRExpression
      Format.DisplayMask = '#,##0.00'
      OnGetValue = zrvAllSummaNDSGetValue
    end
    object ZRField35: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object ZRExpression11: TZRExpression
      OnGetValue = zrvFIOGetValue
    end
    object ZRExpression12: TZRExpression
      OnGetValue = zrvPlaceCreationGetValue
    end
    object ZRGroup1: TZRGroup
    end
    object ZRBand10: TZRBand
      Left = 1
      Top = 11
      Width = 166
      Height = 26
      Frame.Bottom = 1
      Stretch = False
      BandType = zbtHeader
      object ZRLabel203: TZRLabel
        Left = 3
        Top = 10
        Width = 76
        Height = 1
        Variable = ZRExpression11
        WordWrap = True
      end
      object ZRLabel217: TZRLabel
        Left = 3
        Top = 6
        Width = 18
        Height = 1
        Alignment.X = zawCenter
        Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1077#1076#1080#1085#1080#1094':'
        WordWrap = True
      end
      object ZRLabel219: TZRLabel
        Left = 22
        Top = 6
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
        Caption = '1'
        Variable = ZRExpression8
      end
      object ZRLabel225: TZRLabel
        Left = 102
        Top = 7
        Width = 36
        Height = 1
        Alignment.X = zawCenter
        AutoSize = zasWidth
        Caption = #1040#1082#1094#1080#1079#1085#1099#1081' '#1089#1073#1086#1088' '#1091#1087#1083#1072#1095#1077#1085' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1084
        WordWrap = True
      end
      object ZRLabel227: TZRLabel
        Left = 87
        Top = 12
        Width = 38
        Height = 1
        Caption = #1055#1088#1077#1090#1077#1085#1079#1080#1081' '#1087#1086' '#1082#1086#1083#1080#1095#1077#1089#1090#1074#1091' '#1080' '#1082#1072#1095#1077#1089#1090#1074#1091' '#1085#1077#1090
        WordWrap = True
      end
      object ZRLabel228: TZRLabel
        Left = 88
        Top = 3
        Width = 28
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1042#1089#1077#1075#1086' '#1087#1086' '#1085#1072#1082#1083#1072#1076#1085#1086#1081' '#1085#1072' '#1089#1091#1084#1084#1091':'
        WordWrap = True
      end
      object ZRLabel229: TZRLabel
        Left = 65
        Top = 4
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
        Caption = '1'
        Variable = ZRExpression7
      end
      object ZRLabel230: TZRLabel
        Left = 87
        Top = 10
        Width = 38
        Height = 1
        Caption = #1055#1086#1083#1091#1095#1080#1083'__________________________________'
        WordWrap = True
      end
      object ZRLabel231: TZRLabel
        Left = 87
        Top = 11
        Width = 38
        Height = 1
        Alignment.X = zawCenter
        Caption = '/'#1060'.'#1048'.'#1054'/'
        WordWrap = True
      end
      object ZRFrameLine6: TZRFrameLine
        Left = 3
        Top = 0
        Width = 127
        Height = 1
        Frame.Top = 1
      end
      object ZRLabel234: TZRLabel
        Left = 117
        Top = 3
        Width = 13
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = ZRExpression9
      end
      object ZRFrameLine8: TZRFrameLine
        Left = 86
        Top = 18
        Width = 40
        Height = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine9: TZRFrameLine
        Left = 86
        Top = 20
        Width = 40
        Height = 1
        Frame.Bottom = 1
      end
      object ZRLabel237: TZRLabel
        Left = 4
        Top = 14
        Width = 16
        Height = 1
        Caption = #1040#1082#1090' '#8470'________'#1086#1090
      end
      object ZRLabel238: TZRLabel
        Left = 19
        Top = 14
        Width = 13
        Height = 1
        Caption = 'ZRLabel32'
        Variable = ZRField35
      end
      object ZRLabel239: TZRLabel
        Left = 4
        Top = 16
        Width = 27
        Height = 1
        Caption = #1041#1086#1081'________'#1096#1090'.'
      end
      object ZRLabel240: TZRLabel
        Left = 4
        Top = 18
        Width = 27
        Height = 1
        Caption = #1053#1077#1076#1086#1074#1086#1079'________'#1096#1090'.'
      end
      object ZRLabel241: TZRLabel
        Left = 17
        Top = 20
        Width = 22
        Height = 1
        Caption = #1055#1086#1076#1087#1080#1089#1100'__________'#1052'.'#1055'.'
      end
      object ZRLabel242: TZRLabel
        Left = 3
        Top = 1
        Width = 10
        Height = 1
        Visible = False
        AutoSize = zasWidth
        Caption = 'ZRLabel242'
      end
      object ZRLabel243: TZRLabel
        Left = 3
        Top = 2
        Width = 10
        Height = 1
        Visible = False
        AutoSize = zasWidth
        Caption = 'ZRLabel243'
      end
      object ZRLabel244: TZRLabel
        Left = 3
        Top = 7
        Width = 76
        Height = 1
        Caption = 'PlaceCreation'
        Variable = ZRExpression12
        WordWrap = True
      end
    end
  end
  object quRashod: TQuery
    OnCalcFields = quRashodCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip,MAX(Rashod.RasNo) RN, Rashod.Tova' +
        'rNo,'
      '       CONVERT(Decimal(18,3),SUM(Kol)) Kol,'
      '       CASE'
      '        WHEN NaklR.Buh=3 and Rashod.TovarTip=2 THEN BasePrice'
      '       ELSE'
      '          PriceOut'
      '       END PriceOut,'
      '       CASE'
      
        '        WHEN NaklR.Buh=3 and Rashod.TovarTip=2  THEN cast(BasePr' +
        'ice/(100+TipNDS.TipNDSValue)*100 as float)'
      '       ELSE'
      '        cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float)'
      '       END PriceWithOutNDS,'
      '       NameTovar,EdIzm,VidName,'
      '       CONVERT(SmallInt,PrintAkziz) PrintAkziz, Tovar.Sertificat'
      
        'from Rashod,NaklR,Tovar left outer join VidTov on (VidTov.VidNo=' +
        'Tovar.VidNo), TipNDS'
      'where (Rashod.NaklNo=:NaklNo) and'
      '      (Rashod.NaklNo=NaklR.NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by NaklR.Buh,Rashod.TovarNo,Rashod.TovarTip,PriceOut,Rasho' +
        'd.BasePrice,NameTovar,EdIzm,VidName,CONVERT(SmallInt,VidTov.Prin' +
        'tAkziz), '
      '              Tovar.Sertificat, TipNDSValue'
      'UNION ALL'
      
        'select CONVERT(SmallInt,2) Tip,RashodTara.RasNo RN, RashodTara.T' +
        'araNo TovarNo,'
      '       CONVERT(Decimal(18,3),SUM(Kol)) Kol,'
      '       RashodTara.Price PriceOut,'
      '       CASE'
      
        '        WHEN  RashodTara.TipTara=3  THEN cast(RashodTara.Price/(' +
        '100+TipNDS.TipNDSValue)*100 as float)'
      '       ELSE'
      '        cast(RashodTara.Price as float)'
      '       END PriceWithOutNDS,'
      '       Tara.NameTara NameTovar,'#39#39'  EdIzm,'#39#39' VidName,'
      '       CONVERT(SmallInt,0) PrintAkziz, '#39#39' Sertificat'
      'from RashodTara,NaklR,Tara,TipNDS'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara=3) and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)'
      
        'group by RashodTara.RasNo,RashodTara.TaraNo,RashodTara.TipTara,R' +
        'ashodTara.Price,NameTara, TipNDSValue'
      'order by Tip,RN')
    Left = 726
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '18942'
      end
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
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Rashod.Kol'
      Precision = 18
      Size = 3
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Rashod.PriceOut'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 6
    end
    object quRashodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
      DisplayFormat = '0.000000'
    end
    object quRashodPrintAkziz: TSmallintField
      FieldName = 'PrintAkziz'
    end
    object quRashodSummaWithOunNDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaWithOunNDS'
      Calculated = True
    end
    object quRashodSertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quRashodTip: TIntegerField
      FieldName = 'Tip'
    end
    object quRashodRN: TSmallintField
      FieldName = 'RN'
    end
    object quRashodSummaWithNDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaWithNDS'
      Calculated = True
    end
  end
  object quSelfPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.NameLong,AddressPost.LicenseNo,Post.OKPO,'
      '       Post.Phone,Post.RS,Post.NameBank ,Post.Address,Post.MFO'
      
        'from Post left outer join AddressPost on Post.PostNo=AddressPost' +
        '.PostNo'
      'where (Post.PostNo=:PostNo) '
      ' '
      ' '
      ' ')
    Left = 661
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      Size = 40
    end
    object quSelfPostLicenseNo: TStringField
      FieldName = 'LicenseNo'
      Size = 15
    end
    object quSelfPostOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
    object quSelfPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quSelfPostRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quSelfPostNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quSelfPostMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
  end
  object quRashodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select (RashodTara.Kol) Kol,RashodTara.Price,Tara.NameTara,'
      
        '       CONVERT(FLOAT,RashodTara.Price/ (:PercentNDS /100+1)) Pri' +
        'ceWithOutNDS,'
      '       RashodTara.TaraNo, Tara.EdIzm'
      'from RashodTara,Tara'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara<>3)'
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
    Left = 463
    Top = 16
    ParamData = <
      item
        DataType = ftFloat
        Name = 'PercentNDS'
        ParamType = ptInput
        Value = '0'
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
      Precision = 19
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTara.Price'
      Precision = 18
      Size = 6
    end
    object quRashodTaraPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quRashodTaraEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateNakl,Nom,NaklR.Summa,SummaTara,SummaBreak,Buh,'
      
        '          CASE WHEN NaklR.Buh = 3 and :ReceiverName <> '#39#39' THEN :' +
        'ReceiverName ELSE Post.NameLong END NameLong,'
      
        '          Post.DogovorNo,Post.DateDogovor,Service.ServiceName,Na' +
        'klR.NaklNo,'
      
        '          Post.OKPO,Post.DogovorName,AddressPost.Address,NaklR.S' +
        'ummaSaleTara,'
      '          Reestr.NalogNom, Reestr.DateReestr, Reestr.ReestrNo'
      'from NaklR left outer join Post on (Post.PostNo=NaklR.PostNo)'
      
        '           left outer join Service on (Service.ServiceNo=NaklR.S' +
        'erviceNo)'
      
        '           left outer join AddressPost on (NaklR.PostNo=AddressP' +
        'ost.PostNo and NaklR.AddressNo=AddressPost.AddressNo)'
      
        '           left outer join (select M.*,D.DocNo from ReestrNalogN' +
        'aklM M, ReestrNalogNaklD D'
      
        '                                 where M.ReestrNo = D.ReestrNo a' +
        'nd M.TipReestr = 1) as Reestr on (NaklR.NaklNo = Reestr.DocNo)'
      ''
      'where NaklNo=:NaklNo')
    Left = 532
    Top = 16
    ParamData = <
      item
        DataType = ftString
        Name = 'ReceiverName'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'ReceiverName'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      Size = 100
    end
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklRDogovorNo: TStringField
      FieldName = 'DogovorNo'
      Size = 10
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklR.SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Origin = 'BASE.NaklR.SummaBreak'
      Precision = 18
      Size = 2
    end
    object quNaklRDateDogovor: TDateTimeField
      FieldName = 'DateDogovor'
      Origin = 'BASE.Post.DateDogovor'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklROKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklRDogovorName: TStringField
      FieldName = 'DogovorName'
      FixedChar = True
      Size = 50
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Precision = 18
      Size = 2
    end
    object quNaklRNalogNom: TStringField
      FieldName = 'NalogNom'
      FixedChar = True
      Size = 10
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 735
    Top = 184
  end
  object ZRComposite1: TZRComposite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PreviewMode = zpmWholeReport
    PageWidth = 138
    PageHeight = 70
    OnAddReports = ZRComposite1AddReports
    Left = 109
    Top = 419
  end
  object ZRComposite2: TZRComposite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    PageWidth = 138
    PageHeight = 70
    OnAddReports = ZRComposite2AddReports
    Left = 204
    Top = 419
  end
  object quTaraPak1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Tara.TaraNo,  Tara.Price,  Tara.NameTara, Tara.TipNo'
      'from Tara'
      'where ((Tara.TipNo=2) AND'
      '      EXISTS(SELECT *'
      '             FROM NaklR'
      '             WHERE (NaklNo = :NaklNo)   and'
      '                   ((Buh=3) OR (Buh<>3) and'
      '                               (EXISTS(SELECT * FROM RashodTara'
      
        '                                       WHERE RashodTara.TipTaraN' +
        'o = Tara.TaraNo and'
      
        '                                             RashodTara.NaklNo  ' +
        '  = :NaklNo and'
      
        '                                             Tara.Tip    )))   )' +
        ')'
      '      or (Tara.TipNo =1 and (3=:Buh))'
      'GROUP BY Tara.TaraNo, Tara.Price, Tara.NameTara, Tara.TipNo'
      'order by Tara.Price'
      ''
      ' ')
    Left = 591
    Top = 16
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'NaklNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'NaklNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'Buh'
        ParamType = ptInput
      end>
    object quTaraPak1TaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.Tara.TaraNo'
    end
    object quTaraPak1NameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quTaraPak1Price: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.Tara.Price'
      Precision = 18
      Size = 6
    end
    object quTaraPak1TipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.Tara.TipNo'
    end
  end
  object ZRComposite3: TZRComposite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    PageWidth = 138
    PageHeight = 70
    OnAddReports = ZRComposite3AddReports
    Left = 296
    Top = 419
  end
  object quRashodWithTara: TQuery
    OnCalcFields = quRashodCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select *'
      'from'
      '(select 1 Tip,Rashod.RasNo, Rashod.TovarNo,'
      '       CONVERT(Decimal(18,3),SUM(Kol)) Kol,'
      '       CASE'
      '        WHEN NaklR.Buh=3 and Rashod.TovarTip=2 THEN BasePrice'
      '       ELSE'
      '          PriceOut'
      '       END PriceOut,'
      '       CASE'
      
        '        WHEN NaklR.Buh=3 and Rashod.TovarTip=2  THEN cast(BasePr' +
        'ice/1.2 as float)'
      '       ELSE'
      '        cast(PriceOut/1.2 as float)'
      '       END PriceWithOutNDS,'
      '       NameTovar,EdIzm,VidName,'
      '       CONVERT(SmallInt,PrintAkziz) PrintAkziz, Tovar.Sertificat'
      
        'from Rashod,NaklR,Tovar left outer join VidTov on (VidTov.VidNo=' +
        'Tovar.VidNo)'
      'where (Rashod.NaklNo=:NaklNo) and'
      '      (Rashod.NaklNo=NaklR.NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo)'
      
        'group by Rashod.RasNo,NaklR.Buh,Rashod.TovarNo,Rashod.TovarTip,P' +
        'riceOut,Rashod.BasePrice,NameTovar,EdIzm,VidName,CONVERT(SmallIn' +
        't,VidTov.PrintAkziz), Tovar.Sertificat'
      'UNION ALL'
      'select 2 tIp,RashodTara.RasNo, RashodTara.TaraNo TovarNo,'
      '       CONVERT(Decimal(18,3),SUM(Kol)) Kol,'
      '       RashodTara.Price PriceOut,'
      '       CASE'
      
        '        WHEN  RashodTara.TipTara=3  THEN cast(RashodTara.Price/1' +
        '.2 as float)'
      '       ELSE'
      '        cast(RashodTara.Price as float)'
      '       END PriceWithOutNDS,'
      '       Tara.NameTara NameTovar,'#39#39'  EdIzm,'#39#39' VidName,'
      '       CONVERT(SmallInt,0) PrintAkziz, '#39#39' Sertificat'
      'from RashodTara,NaklR,Tara'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara=3)'
      
        'group by RashodTara.RasNo,RashodTara.TaraNo,RashodTara.TipTara,R' +
        'ashodTara.Price,NameTara) as R'
      'order by Tip, RasNo'
      ''
      ''
      ''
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
      ' '
      ' ')
    Left = 828
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '18942'
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object StringField1: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object StringField2: TStringField
      FieldName = 'EdIzm'
      Size = 5
    end
    object StringField3: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object SmallintField1: TSmallintField
      FieldName = 'TovarNo'
    end
    object BCDField1: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Rashod.Kol'
      Precision = 18
      Size = 3
    end
    object BCDField2: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Rashod.PriceOut'
      DisplayFormat = '0.00##'
      Precision = 18
      Size = 6
    end
    object FloatField1: TFloatField
      FieldName = 'PriceWithOutNDS'
      DisplayFormat = '0.000000'
    end
    object SmallintField2: TSmallintField
      FieldName = 'PrintAkziz'
    end
    object FloatField2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaWithOunNDS'
      Calculated = True
    end
    object StringField4: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object IntegerField1: TIntegerField
      FieldName = 'Tip'
    end
    object SmallintField3: TSmallintField
      FieldName = 'RasNo'
    end
  end
  object quTaraPak: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.ReturnNaklTara'
    Left = 250
    Top = 16
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@NaklNo'
        ParamType = ptInput
      end>
    object quTaraPakTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quTaraPakPrice: TBCDField
      FieldName = 'Price'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 6
    end
    object quTaraPakNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quTaraPakTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object quTaraPakDolg: TBCDField
      FieldName = 'Dolg'
      Precision = 32
      Size = 0
    end
  end
end
