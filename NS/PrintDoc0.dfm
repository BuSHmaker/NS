object fmPrintDoc: TfmPrintDoc
  Left = 19
  Top = 217
  Width = 1070
  Height = 546
  Caption = #1055#1077#1095#1072#1090#1100' '#1076#1086#1082#1091#1084#1077#1085#1090#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ZReport8: TZReport
    Left = 104
    Top = 80
    Width = 137
    Height = 73
    DataSet = quRashod
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Margins.Left = 1
    Margins.Top = 0
    Margins.Bottom = 0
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
      Format.DisplayMask = '0.000'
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
    object zrvFieldCodeUKT: TZRField
      Format.Width = 20
      DataField = 'CodeUKT'
      DataSet = quRashod
    end
    object ZRBand8: TZRBand
      Left = 1
      Top = 10
      Width = 135
      Height = 17
      Frame.Top = 3
      Stretch = False
      BandType = zbtHeader
      object ZRLabel185: TZRLabel
        Left = 3
        Top = 13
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
        Top = 3
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1042#1080#1076#1072#1090#1082#1086#1074#1072' '#1085#1072#1082#1083#1072#1076#1085#1072' '#8470' '
      end
      object ZRLabel187: TZRLabel
        Left = 3
        Top = 5
        Width = 9
        Height = 1
        Caption = #1042#1110#1076' '#1082#1086#1075#1086':'
      end
      object ZRLabel188: TZRLabel
        Left = 85
        Top = 5
        Width = 9
        Height = 1
        Caption = #1051#1110#1094#1077#1085#1079#1110#1103
        WordWrap = True
      end
      object ZRLabel189: TZRLabel
        Left = 3
        Top = 11
        Width = 9
        Height = 1
        AutoSize = zasWidth
        Caption = #1055#1110#1076#1089#1090#1072#1074#1072':'
        WordWrap = True
      end
      object ZRLabel190: TZRLabel
        Left = 3
        Top = 12
        Width = 10
        Height = 1
        Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090':'
        WordWrap = True
      end
      object ZRLabel191: TZRLabel
        Left = 11
        Top = 13
        Width = 47
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1079#1074#1072' '#1090#1086#1074#1072#1088#1091
        WordWrap = True
      end
      object ZRLabel192: TZRLabel
        Left = 77
        Top = 13
        Width = 8
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1054#1076'. '#1074#1080#1084'.'
        WordWrap = True
      end
      object ZRLabel193: TZRLabel
        Left = 26
        Top = 3
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '   '#1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
        Variable = ZRField25
      end
      object ZRLabel194: TZRLabel
        Left = 34
        Top = 3
        Width = 2
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1086#1090
      end
      object ZRLabel195: TZRLabel
        Left = 3
        Top = 8
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel196: TZRLabel
        Left = 12
        Top = 5
        Width = 71
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = ZRField24
      end
      object ZRLabel197: TZRLabel
        Left = 12
        Top = 8
        Width = 71
        Height = 2
        FontStyles = [zfsBold]
        Variable = ZRField23
        WordWrap = True
      end
      object ZRLabel198: TZRLabel
        Left = 85
        Top = 8
        Width = 4
        Height = 1
        Caption = #1050#1086#1076
        WordWrap = True
      end
      object ZRLabel199: TZRLabel
        Left = 90
        Top = 8
        Width = 13
        Height = 1
        Caption = #1050#1086#1076
        Variable = ZRField30
        WordWrap = True
      end
      object ZRLabel200: TZRLabel
        Left = 105
        Top = 8
        Width = 14
        Height = 1
        Visible = False
        Caption = #1054#1087#1090#1086#1074#1072#1103
        Variable = ZRField28
        WordWrap = True
      end
      object ZRLabel201: TZRLabel
        Left = 14
        Top = 12
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel202: TZRLabel
        Left = 96
        Top = 13
        Width = 10
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1110#1083'-'#1090#1100
        WordWrap = True
      end
      object ZRLabel204: TZRLabel
        Left = 106
        Top = 13
        Width = 11
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1110#1085#1072
        WordWrap = True
      end
      object ZRLabel205: TZRLabel
        Left = 117
        Top = 13
        Width = 13
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1072
        WordWrap = True
      end
      object ZRLabel206: TZRLabel
        Left = 37
        Top = 3
        Width = 11
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = 'ZRLabel16'
        Variable = ZRField26
      end
      object ZRLabel207: TZRLabel
        Left = 95
        Top = 5
        Width = 14
        Height = 1
        Caption = 'ZRLabel17'
        Variable = ZRField29
      end
      object ZRLabel208: TZRLabel
        Left = 14
        Top = 11
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel209: TZRLabel
        Left = 2
        Top = 3
        Width = 2
        Height = 1
        Caption = 'ZRLabel10'
        Variable = ZRExpression4
      end
      object ZRLabel210: TZRLabel
        Left = 85
        Top = 10
        Width = 41
        Height = 1
        Caption = 'ZRLabel27'
        Variable = ZRExpression5
      end
      object ZRLabel211: TZRLabel
        Left = 73
        Top = 3
        Width = 57
        Height = 2
        Visible = False
        Caption = 'ZRLabel36'
        WordWrap = True
      end
      object ZRLabel212: TZRLabel
        Left = 13
        Top = 10
        Width = 70
        Height = 1
        Caption = 'ZRLabel42'
        Variable = ZRField31
      end
      object ZRLabel213: TZRLabel
        Left = 3
        Top = 10
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089#1072':'
      end
      object ZRLabel214: TZRLabel
        Left = 58
        Top = 13
        Width = 19
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1077#1088#1090#1080#1092#1110#1082#1072#1090
        WordWrap = True
      end
      object ZRLabel215: TZRLabel
        Left = 120
        Top = 8
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Variable = ZRField33
        WordWrap = True
      end
      object ZRLabel216: TZRLabel
        Left = 13
        Top = 6
        Width = 70
        Height = 2
        Caption = #1050#1086#1084#1091':'
        Variable = ZRField34
        WordWrap = True
      end
      object ZRLabel68: TZRLabel
        Left = 85
        Top = 13
        Width = 11
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1086#1076' '#1059#1050#1058#1047#1045#1044
        WordWrap = True
      end
    end
    object ZRBand9: TZRBand
      Left = 1
      Top = 27
      Width = 135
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
        Left = 96
        Top = 0
        Width = 10
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '5'
        Variable = ZRField20
        WordWrap = True
      end
      object ZRLabel222: TZRLabel
        Left = 106
        Top = 0
        Width = 11
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = ZRField21
        WordWrap = True
      end
      object ZRLabel223: TZRLabel
        Left = 117
        Top = 0
        Width = 13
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
      object ZRLabel69: TZRLabel
        Left = 85
        Top = 0
        Width = 11
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        Caption = '4'
        Variable = zrvFieldCodeUKT
        WordWrap = True
      end
    end
  end
  object ZReport1: TZReport
    Left = 44
    Top = 78
    Width = 138
    Height = 74
    DataSet = quRashod
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Margins.Left = 1
    Margins.Top = 0
    Margins.Bottom = 0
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
      Format.DisplayMask = '0.0000'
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
      Format.DisplayMask = '0.00'
      Format.Width = 10
      DataField = 'SummaWithOutNDS'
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
    object zrvCodeUKT: TZRField
      Format.Width = 20
      DataField = 'CodeUKT'
      DataSet = quRashod
    end
    object ZReport1Header: TZRBand
      Left = 1
      Top = 10
      Width = 136
      Height = 17
      Frame.Top = 3
      Stretch = False
      BandType = zbtHeader
      object ZRLabel38: TZRLabel
        Left = 3
        Top = 13
        Width = 6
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
        Top = 3
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1042#1080#1076#1072#1090#1082#1086#1074#1072' '#1085#1072#1082#1083#1072#1076#1085#1072' '#8470' '
      end
      object ZRLabel3: TZRLabel
        Left = 3
        Top = 5
        Width = 9
        Height = 1
        Caption = #1042#1110#1076' '#1082#1086#1075#1086':'
      end
      object ZRLabel4: TZRLabel
        Left = 85
        Top = 5
        Width = 9
        Height = 1
        Caption = #1051#1110#1094#1077#1085#1079#1110#1103
        WordWrap = True
      end
      object ZRLabel5: TZRLabel
        Left = 3
        Top = 11
        Width = 9
        Height = 1
        AutoSize = zasWidth
        Caption = #1055#1110#1076#1089#1090#1072#1074#1072':'
        WordWrap = True
      end
      object ZRLabel7: TZRLabel
        Left = 3
        Top = 12
        Width = 10
        Height = 1
        Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090':'
        WordWrap = True
      end
      object ZRLabel39: TZRLabel
        Left = 9
        Top = 13
        Width = 47
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1079#1074#1072' '#1090#1086#1074#1072#1088#1091
        WordWrap = True
      end
      object ZRLabel41: TZRLabel
        Left = 86
        Top = 13
        Width = 6
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1054#1076'. '#1074#1080#1084'.'
        WordWrap = True
      end
      object ZRLabel1: TZRLabel
        Left = 26
        Top = 3
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '   '#1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
        Variable = zrvNom
      end
      object ZRLabel156: TZRLabel
        Left = 34
        Top = 3
        Width = 3
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1074#1110#1076
      end
      object ZRLabel157: TZRLabel
        Left = 3
        Top = 8
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel158: TZRLabel
        Left = 12
        Top = 5
        Width = 71
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = zrvSelfNameLong
      end
      object ZRLabel159: TZRLabel
        Left = 12
        Top = 8
        Width = 71
        Height = 2
        FontStyles = [zfsBold]
        Variable = zrvNameLong
        WordWrap = True
      end
      object ZRLabel160: TZRLabel
        Left = 85
        Top = 8
        Width = 4
        Height = 1
        Caption = #1050#1086#1076
        WordWrap = True
      end
      object ZRLabel161: TZRLabel
        Left = 90
        Top = 8
        Width = 13
        Height = 1
        Caption = #1050#1086#1076
        Variable = zrvOKPO
        WordWrap = True
      end
      object ZRLabel162: TZRLabel
        Left = 105
        Top = 8
        Width = 14
        Height = 1
        Visible = False
        Caption = #1054#1087#1090#1086#1074#1072#1103
        Variable = zrvServiceName
        WordWrap = True
      end
      object ZRLabel6: TZRLabel
        Left = 14
        Top = 12
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel8: TZRLabel
        Left = 92
        Top = 13
        Width = 8
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1110#1083'-'#1090#1100
        WordWrap = True
      end
      object ZRLabel11: TZRLabel
        Left = 100
        Top = 13
        Width = 10
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1110#1085#1072' '#1073#1077#1079' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel12: TZRLabel
        Left = 110
        Top = 13
        Width = 10
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1110#1085#1072' '#1079' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel13: TZRLabel
        Left = 120
        Top = 13
        Width = 11
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1072' '#1073#1077#1079' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel16: TZRLabel
        Left = 38
        Top = 3
        Width = 11
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = 'ZRLabel16'
        Variable = zrvDateNakl
      end
      object ZRLabel17: TZRLabel
        Left = 95
        Top = 5
        Width = 14
        Height = 1
        Caption = 'ZRLabel17'
        Variable = zrvLicenseNo
      end
      object ZRLabel18: TZRLabel
        Left = 14
        Top = 11
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel10: TZRLabel
        Left = 2
        Top = 3
        Width = 2
        Height = 1
        Caption = 'ZRLabel10'
        Variable = zrvNameBuh
      end
      object ZRLabel27: TZRLabel
        Left = 85
        Top = 10
        Width = 41
        Height = 1
        Caption = 'ZRLabel27'
        Variable = zrvRealSumma
      end
      object ZRLabel36: TZRLabel
        Left = 73
        Top = 3
        Width = 57
        Height = 2
        Visible = False
        Caption = 'ZRLabel36'
        WordWrap = True
      end
      object ZRLabel42: TZRLabel
        Left = 13
        Top = 10
        Width = 70
        Height = 1
        Caption = 'ZRLabel42'
        Variable = zrvAddress
      end
      object ZRLabel49: TZRLabel
        Left = 3
        Top = 10
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089#1072':'
      end
      object ZRLabel64: TZRLabel
        Left = 56
        Top = 13
        Width = 19
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1077#1088#1090#1080#1092#1110#1082#1072#1090
        WordWrap = True
      end
      object ZRLabel174: TZRLabel
        Left = 120
        Top = 8
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Alignment.X = zawRight
        Variable = zrvNalogNom
        WordWrap = True
      end
      object ZRLabel175: TZRLabel
        Left = 13
        Top = 6
        Width = 70
        Height = 2
        Caption = #1050#1086#1084#1091':'
        Variable = zrvSelfData
        WordWrap = True
      end
      object ZRLabel66: TZRLabel
        Left = 75
        Top = 13
        Width = 11
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1086#1076' '#1059#1050#1058#1047#1045#1044
        WordWrap = True
      end
    end
    object ZReport1Detail: TZRBand
      Left = 1
      Top = 27
      Width = 136
      Height = 1
      Stretch = True
      BandType = zbtDetail
      object ZRLabel51: TZRLabel
        Left = 8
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
        Left = 21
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
        Left = 100
        Top = 0
        Width = 10
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvPriceWithOutNDS
        WordWrap = True
      end
      object ZRLabel53: TZRLabel
        Left = 86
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
        Left = 92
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
        Left = 110
        Top = 0
        Width = 10
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvPriceOut
        WordWrap = True
      end
      object ZRLabel15: TZRLabel
        Left = 120
        Top = 0
        Width = 11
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
        Width = 6
        Height = 1
        Frame.Left = 1
        DataKind = zsdRecordNumber
      end
      object ZRLabel65: TZRLabel
        Left = 56
        Top = 0
        Width = 19
        Height = 1
        Frame.Right = 1
        AutoSize = zasHeight
        Caption = '3'
        Variable = zrvSertificat
        WordWrap = True
      end
      object ZRLabel67: TZRLabel
        Left = 75
        Top = 0
        Width = 11
        Height = 1
        Frame.Right = 1
        Caption = '5'
        Variable = zrvCodeUKT
        WordWrap = True
      end
    end
  end
  object ZReport7: TZReport
    Left = 260
    Top = 79
    Width = 138
    Height = 74
    DataSet = quNaklR
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Margins.Left = 1
    Margins.Top = 0
    Margins.Bottom = 0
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
      Top = 10
      Width = 136
      Height = 10
      Frame.Top = 3
      Stretch = False
      BandType = zbtHeader
      object ZRLabel149: TZRLabel
        Left = 4
        Top = 3
        Width = 22
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1042#1080#1076#1072#1090#1082#1086#1074#1072' '#1085#1072#1082#1083#1072#1076#1085#1072' '#8470' '
      end
      object ZRLabel150: TZRLabel
        Left = 2
        Top = 5
        Width = 9
        Height = 1
        Caption = #1042#1110#1076' '#1082#1086#1075#1086':'
      end
      object ZRLabel151: TZRLabel
        Left = 91
        Top = 5
        Width = 9
        Height = 1
        Caption = #1051#1110#1094#1077#1085#1079#1110#1103
        WordWrap = True
      end
      object ZRLabel152: TZRLabel
        Left = 2
        Top = 8
        Width = 9
        Height = 1
        AutoSize = zasWidth
        Caption = #1055#1110#1076#1089#1090#1072#1074#1072':'
        WordWrap = True
      end
      object ZRLabel154: TZRLabel
        Left = 2
        Top = 9
        Width = 10
        Height = 1
        Caption = #1058#1088#1072#1085#1089#1087#1086#1088#1090':'
        WordWrap = True
      end
      object ZRLabel164: TZRLabel
        Left = 26
        Top = 3
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '   '#1056#1072#1089#1093#1086#1076#1085#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103' '#8470' '
        Variable = ZRField9
      end
      object ZRLabel165: TZRLabel
        Left = 34
        Top = 3
        Width = 3
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1074#1110#1076
      end
      object ZRLabel166: TZRLabel
        Left = 2
        Top = 6
        Width = 8
        Height = 1
        Caption = #1050#1086#1084#1091':'
      end
      object ZRLabel167: TZRLabel
        Left = 12
        Top = 5
        Width = 52
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = ZRField8
      end
      object ZRLabel168: TZRLabel
        Left = 12
        Top = 6
        Width = 52
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Variable = ZRField7
      end
      object ZRLabel169: TZRLabel
        Left = 91
        Top = 7
        Width = 4
        Height = 1
        Caption = #1050#1086#1076
        WordWrap = True
      end
      object ZRLabel170: TZRLabel
        Left = 96
        Top = 7
        Width = 13
        Height = 1
        Caption = #1050#1086#1076
        Variable = ZRField14
        WordWrap = True
      end
      object ZRLabel171: TZRLabel
        Left = 117
        Top = 7
        Width = 14
        Height = 1
        Visible = False
        Caption = #1054#1087#1090#1086#1074#1072#1103
        Variable = ZRField12
        WordWrap = True
      end
      object ZRLabel172: TZRLabel
        Left = 14
        Top = 9
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel177: TZRLabel
        Left = 38
        Top = 3
        Width = 11
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = 'ZRLabel16'
        Variable = ZRField10
      end
      object ZRLabel178: TZRLabel
        Left = 101
        Top = 5
        Width = 14
        Height = 1
        Caption = 'ZRLabel17'
        Variable = ZRField13
      end
      object ZRLabel179: TZRLabel
        Left = 14
        Top = 8
        Width = 1
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        AutoSize = zasWidth
      end
      object ZRLabel180: TZRLabel
        Left = 2
        Top = 3
        Width = 2
        Height = 1
        Caption = 'ZRLabel10'
        Variable = ZRExpression2
      end
      object ZRLabel181: TZRLabel
        Left = 90
        Top = 9
        Width = 41
        Height = 1
        Caption = 'ZRLabel27'
        Variable = ZRExpression3
      end
      object ZRLabel182: TZRLabel
        Left = 73
        Top = 3
        Width = 57
        Height = 2
        Caption = 'ZRLabel36'
        WordWrap = True
      end
      object ZRLabel183: TZRLabel
        Left = 12
        Top = 7
        Width = 56
        Height = 1
        Caption = 'ZRLabel42'
        Variable = ZRField15
      end
      object ZRLabel184: TZRLabel
        Left = 2
        Top = 7
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089#1072':'
      end
    end
  end
  object ZReport2: TZReport
    Left = 48
    Top = 164
    Width = 138
    Height = 60
    DataSet = quRashodTara
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Margins.Left = 1
    Margins.Top = 0
    Margins.Bottom = 0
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
      Top = 10
      Width = 136
      Height = 4
      Stretch = False
      BandType = zbtDetailHeader
      object ZRLabel20: TZRLabel
        Left = 9
        Top = 0
        Width = 77
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1072#1079#1074#1072' '#1090#1072#1088#1080
        WordWrap = True
      end
      object ZRLabel21: TZRLabel
        Left = 92
        Top = 0
        Width = 8
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050#1110#1083'-'#1090#1100
        WordWrap = True
      end
      object ZRLabel22: TZRLabel
        Left = 3
        Top = 0
        Width = 6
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
        Left = 86
        Top = 0
        Width = 6
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1054#1076'. '#1074#1080#1084'.'
        WordWrap = True
      end
      object ZRLabel24: TZRLabel
        Left = 100
        Top = 0
        Width = 20
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062#1110#1085#1072' '#1073#1077#1079' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel26: TZRLabel
        Left = 120
        Top = 0
        Width = 11
        Height = 4
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1057#1091#1084#1072' '#1073#1077#1079' '#1055#1044#1042
        WordWrap = True
      end
    end
    object ZReport2Detail: TZRBand
      Left = 1
      Top = 14
      Width = 136
      Height = 1
      Stretch = False
      BandType = zbtDetail
      object ZRLabel19: TZRLabel
        Left = 9
        Top = 0
        Width = 77
        Height = 1
        Frame.Left = 1
        Frame.Right = 1
        Caption = 'ZRLabel19'
        Variable = zrvNameTara
      end
      object ZRSystemLabel2: TZRSystemLabel
        Left = 3
        Top = 0
        Width = 6
        Height = 1
        Frame.Left = 1
        DataKind = zsdRecordNumber
      end
      object ZRLabel28: TZRLabel
        Left = 86
        Top = 0
        Width = 6
        Height = 1
        Frame.Right = 1
        Alignment.X = zawCenter
        Variable = zrvEdIzm0
        WordWrap = True
      end
      object ZRLabel29: TZRLabel
        Left = 92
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
        Left = 100
        Top = 0
        Width = 20
        Height = 1
        Frame.Right = 1
        Alignment.X = zawRight
        Caption = '6'
        Variable = zrvPriceWithOutNDS0
        WordWrap = True
      end
      object ZRLabel45: TZRLabel
        Left = 120
        Top = 0
        Width = 11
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
      Top = 15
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
  object ZReport5: TZReport
    Left = 378
    Top = 74
    Width = 138
    Height = 74
    DataSet = quTaraPak
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Escapes.Model = emCustom
    Options.Escapes.Values = (
      #27'@'
      ''
      #27'P'
      #27'M'
      #15
      #18
      #27'G'
      #27'H'
      #27'4'
      #27'5'
      #27'-1'
      #27'-0'
      #27'S'#1
      #27'T'
      #27'S'#0
      #27'T'
      ''
      ''
      ''
      '')
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Margins.Left = 1
    Margins.Top = 0
    Margins.Bottom = 0
    PrintIfEmpty = True
    Minimized = True
    object zNameLong: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object ZRExpression1: TZRExpression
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
      Top = 10
      Width = 136
      Height = 10
      Stretch = False
      BandType = zbtHeader
      object ZRLabel101: TZRLabel
        Left = 4
        Top = 1
        Width = 25
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1053#1072#1082#1083#1072#1076#1085#1072' '#1085#1072' '#1087#1086#1074#1077#1088#1085#1077#1085#1085#1103' '#8470' '
      end
      object ZRLabel102: TZRLabel
        Left = 3
        Top = 2
        Width = 9
        Height = 1
        Caption = #1042#1110#1076' '#1082#1086#1075#1086':'
      end
      object ZRLabel106: TZRLabel
        Left = 29
        Top = 1
        Width = 7
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Caption = '_________ '
      end
      object ZRLabel107: TZRLabel
        Left = 37
        Top = 1
        Width = 4
        Height = 1
        FontStyles = [zfsItalic]
        Caption = #1074#1110#1076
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
        Width = 97
        Height = 3
        FontStyles = [zfsBold, zfsItalic]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = ZRFNameLong
        WordWrap = True
      end
      object ZRLabel110: TZRLabel
        Left = 12
        Top = 6
        Width = 97
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Variable = ZRFSelfNameLong
      end
      object ZRLabel115: TZRLabel
        Left = 42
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
        Caption = #1053#1072#1079#1074#1072' '#1090#1072#1088#1080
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
        Caption = #1055#1086#1074#1077#1088#1085#1091#1090#1086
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
        Caption = #1062#1110#1085#1072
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
        Caption = #1057#1091#1084#1072
        WordWrap = True
      end
      object ZRLabel134: TZRLabel
        Left = 12
        Top = 5
        Width = 97
        Height = 1
        Caption = 'ZRLabel42'
        Variable = zretAddress
      end
      object ZRLabel137: TZRLabel
        Left = 3
        Top = 5
        Width = 8
        Height = 1
        Caption = #1040#1076#1088#1077#1089#1072':'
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
        Caption = #1041#1086#1088#1075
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
        Caption = #1047#1072#1083#1080#1096#1086#1082
        WordWrap = True
      end
    end
    object ZRBand4: TZRBand
      Left = 1
      Top = 20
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
      Top = 22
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
        Caption = #1056#1072#1079#1086#1084' '#1073#1077#1079' '#1055#1044#1042':'
      end
      object ZRLabel104: TZRLabel
        Left = 88
        Top = 1
        Width = 4
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1055#1044#1042':'
      end
      object ZRLabel105: TZRLabel
        Left = 64
        Top = 2
        Width = 28
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1042#1089#1100#1086#1075#1086' '#1079#1072' '#1085#1072#1082#1083#1072#1076#1085#1086#1102' '#1085#1072' '#1089#1091#1084#1091':'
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
        Left = 4
        Top = 4
        Width = 102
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
        Caption = #1050#1110#1083#1100#1082#1110#1089#1090#1100' '#1086#1076#1080#1085#1080#1094#1100':'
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
        Caption = #1042#1110#1076#1087#1091#1089#1090#1080#1074
      end
      object ZRLabel121: TZRLabel
        Left = 67
        Top = 7
        Width = 10
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1054#1090#1088#1080#1084#1072#1074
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
        Caption = #1050' '#1074#1080#1076#1072#1090#1082#1086#1074#1086#1081' '#1085#1072#1082#1083#1072#1076#1085#1086#1081' '#8470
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
  object ZReport4: TZReport
    Left = 48
    Top = 221
    Width = 168
    Height = 60
    DataSet = quSelfPost
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Margins.Left = 1
    Margins.Top = 0
    Margins.Bottom = 0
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
      Top = 10
      Width = 166
      Height = 21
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
        Caption = #1050#1110#1083#1100#1082#1110#1089#1090#1100' '#1086#1076#1080#1085#1080#1094#1100':'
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
        Left = 97
        Top = 7
        Width = 33
        Height = 1
        Alignment.X = zawCenter
        AutoSize = zasWidth
        Caption = #1040#1082#1094#1080#1079#1085#1080#1081' '#1079#1073#1110#1088' '#1089#1087#1083#1072#1095#1077#1085#1086' '#1074#1080#1088#1086#1073#1085#1080#1082#1086#1084
        WordWrap = True
      end
      object ZRLabel50: TZRLabel
        Left = 101
        Top = 1
        Width = 15
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1042#1089#1100#1086#1075#1086' '#1073#1077#1079' '#1055#1044#1042':'
        WordWrap = True
      end
      object ZRLabel56: TZRLabel
        Left = 87
        Top = 12
        Width = 38
        Height = 1
        Caption = #1055#1088#1077#1090#1077#1085#1079#1110#1081' '#1087#1086' '#1082#1110#1083#1100#1082#1086#1089#1090#1110' '#1110' '#1103#1082#1086#1089#1090#1110' '#1085#1077#1084#1072#1108
        WordWrap = True
      end
      object ZRLabel57: TZRLabel
        Left = 88
        Top = 3
        Width = 28
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1042#1089#1100#1086#1075#1086' '#1079#1072' '#1085#1072#1082#1083#1072#1076#1085#1086#1102' '#1085#1072' '#1089#1091#1084#1091':'
        WordWrap = True
      end
      object ZRLabel58: TZRLabel
        Left = 4
        Top = 4
        Width = 126
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaString
      end
      object ZRLabel59: TZRLabel
        Left = 87
        Top = 10
        Width = 38
        Height = 1
        Caption = #1054#1090#1088#1080#1084#1072#1074'__________________________________'
        WordWrap = True
      end
      object ZRLabel60: TZRLabel
        Left = 87
        Top = 11
        Width = 38
        Height = 1
        Alignment.X = zawCenter
        Caption = '/'#1055'.'#1030'.'#1041'/'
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
        Caption = #1055#1044#1042':'
      end
      object ZRLabel31: TZRLabel
        Left = 3
        Top = 12
        Width = 18
        Height = 1
        Visible = False
        Caption = #1040#1082#1090' '#1073#1086#1102' '#1076#1086#1076#1072#1108#1090#1100#1089#1103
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
      object ZRLabel30: TZRLabel
        Left = 20
        Top = 11
        Width = 5
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Visible = False
      end
    end
  end
  object ZReport9: TZReport
    Left = 104
    Top = 226
    Width = 168
    Height = 60
    DataSet = quSelfPost
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PageFrom = 1
    Options.PageTo = 1
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    Margins.Left = 1
    Margins.Top = 0
    Margins.Bottom = 0
    PrintIfEmpty = True
    Minimized = True
    object ZRExpression6: TZRExpression
      Format.DisplayMask = '#,##0.00'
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
      Top = 10
      Width = 166
      Height = 22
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
        Caption = #1050#1110#1083#1100#1082#1110#1089#1090#1100' '#1086#1076#1080#1085#1080#1094#1100':'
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
      object zrLabelAkziz2: TZRLabel
        Left = 97
        Top = 7
        Width = 33
        Height = 1
        Alignment.X = zawCenter
        AutoSize = zasWidth
        Caption = #1040#1082#1094#1080#1079#1085#1080#1081' '#1079#1073#1110#1088' '#1089#1087#1083#1072#1095#1077#1085#1086' '#1074#1080#1088#1086#1073#1085#1080#1082#1086#1084
        WordWrap = True
      end
      object ZRLabel227: TZRLabel
        Left = 87
        Top = 12
        Width = 38
        Height = 1
        Caption = #1055#1088#1077#1090#1077#1085#1079#1110#1081' '#1087#1086' '#1082#1110#1083#1100#1082#1086#1089#1090#1110' '#1110' '#1103#1082#1086#1089#1090#1110' '#1085#1077#1084#1072#1108
        WordWrap = True
      end
      object ZRLabel228: TZRLabel
        Left = 88
        Top = 3
        Width = 28
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawCenter
        Caption = #1042#1089#1100#1086#1075#1086' '#1079#1072' '#1085#1072#1082#1083#1072#1076#1085#1086#1102' '#1085#1072' '#1089#1091#1084#1091':'
        WordWrap = True
      end
      object ZRLabel229: TZRLabel
        Left = 3
        Top = 4
        Width = 127
        Height = 1
        FontStyles = [zfsBold, zfsItalic]
        Alignment.X = zawRight
        Caption = '1'
        Variable = ZRExpression7
      end
      object ZRLabel230: TZRLabel
        Left = 87
        Top = 10
        Width = 38
        Height = 1
        Caption = #1054#1090#1088#1080#1084#1072#1074'__________________________________'
        WordWrap = True
      end
      object ZRLabel231: TZRLabel
        Left = 87
        Top = 11
        Width = 38
        Height = 1
        Alignment.X = zawCenter
        Caption = '/'#1055'.'#1030'.'#1041'/'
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
        Visible = False
      end
      object ZRFrameLine9: TZRFrameLine
        Left = 86
        Top = 20
        Width = 40
        Height = 1
        Frame.Bottom = 1
        Visible = False
      end
      object ZRLabel237: TZRLabel
        Left = 4
        Top = 14
        Width = 16
        Height = 1
        Visible = False
        Caption = #1040#1082#1090' '#8470'________'#1086#1090
      end
      object ZRLabel238: TZRLabel
        Left = 19
        Top = 14
        Width = 13
        Height = 1
        Visible = False
        Caption = 'ZRLabel32'
        Variable = ZRField35
      end
      object ZRLabel239: TZRLabel
        Left = 4
        Top = 16
        Width = 27
        Height = 1
        Visible = False
        Caption = #1041#1086#1081'________'#1096#1090'.'
      end
      object ZRLabel240: TZRLabel
        Left = 4
        Top = 18
        Width = 27
        Height = 1
        Visible = False
        Caption = #1053#1077#1076#1086#1074#1086#1079'________'#1096#1090'.'
      end
      object ZRLabel241: TZRLabel
        Left = 17
        Top = 20
        Width = 22
        Height = 1
        Visible = False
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
  object quSetup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select SetupNo,SetupName,ISNULL(ValueInt,-1) ValueInt, ISNULL(Va' +
        'lueStr,'#39#39') ValueStr'
      'from %DataBaseName.dbo.Setup Setup'
      'order by SetupNo')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 664
    Top = 23
  end
  object quWork: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 744
    Top = 135
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select DateNakl,Nom, Post.PostNo,NaklR.Summa,SummaTara,SummaBrea' +
        'k,Buh, '
      
        '           CASE WHEN  (NaklR.PostNo = :InternetShopNo)  or (Buh=' +
        '3 and :PrintingMode = 2)   '
      '                     THEN  :ReceiverName'
      '                      ELSE   NameLong'
      '           END              NameLong,'
      '          Service.ServiceName,NaklR.NaklNo,'
      
        '          Post.OKPO, AddressPost.Address,Post.Phone,Post.NameBan' +
        'k,'
      
        '          Post.RS,Post.MFO,NaklR.SummaRetTara,NaklR.SummaSaleTar' +
        'a ,'
      '          Reestr.NalogNom, Reestr.DateReestr, Reestr.ReestrNo   '
      'from %DataBaseName.dbo.NaklR NaklR '
      
        '                   left outer join %DataBaseName.dbo.Post  Post ' +
        '                         on (Post.PostNo=NaklR.PostNo)'
      
        '                   left outer join %DataBaseName.dbo.AddressPost' +
        ' AddressPost on ((AddressPost.PostNo=NaklR.PostNo)  and (Address' +
        'Post.AddressNo=NaklR.AddressNo))'
      
        '                   left outer join %DataBaseName.dbo.Service  Se' +
        'rvice                on (Service.ServiceNo=NaklR.ServiceNo)'
      
        '                   left outer join (select M.*,D.DocNo from %Dat' +
        'aBaseName.dbo.ReestrNalogNaklM M, %DataBaseName.dbo.ReestrNalogN' +
        'aklD D'
      
        '                                             where M.ReestrNo = ' +
        'D.ReestrNo and M.TipReestr = 1) as Reestr on (NaklR.NaklNo = Ree' +
        'str.DocNo)'
      ''
      'where NaklNo=:NaklNo')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'beer_kh'
      end>
    Left = 48
    Top = 23
    ParamData = <
      item
        DataType = ftInteger
        Name = 'InternetShopNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PrintingMode'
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
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      Precision = 18
      Size = 2
    end
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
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
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklROKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRPhone: TStringField
      FieldName = 'Phone'
      FixedChar = True
      Size = 15
    end
    object quNaklRNameBank: TStringField
      FieldName = 'NameBank'
      FixedChar = True
      Size = 40
    end
    object quNaklRRS: TStringField
      FieldName = 'RS'
      FixedChar = True
      Size = 14
    end
    object quNaklRMFO: TStringField
      FieldName = 'MFO'
      FixedChar = True
      Size = 10
    end
    object quNaklRSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Precision = 18
      Size = 2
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
    object quNaklRDateReestr: TDateTimeField
      FieldName = 'DateReestr'
    end
    object quNaklRReestrNo: TIntegerField
      FieldName = 'ReestrNo'
    end
    object quNaklRPostNo: TSmallintField
      FieldName = 'PostNo'
    end
  end
  object quSelfPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.NameLong,AddressPost.LicenseNo,Post.OKPO,'
      '       Post.Phone,Post.RS,Post.NameBank ,Post.Address,Post.MFO'
      
        'from %DataBaseName.dbo.Post  Post  left outer join %DataBaseName' +
        '.dbo.AddressPost  AddressPost  on Post.PostNo=AddressPost.PostNo'
      'where Post.PostNo=:PostNo'
      ''
      ' '
      ' '
      ' '
      ' '
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 112
    Top = 23
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quSelfPostLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
    object quSelfPostOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quSelfPostPhone: TStringField
      FieldName = 'Phone'
      FixedChar = True
      Size = 15
    end
    object quSelfPostRS: TStringField
      FieldName = 'RS'
      FixedChar = True
      Size = 14
    end
    object quSelfPostNameBank: TStringField
      FieldName = 'NameBank'
      FixedChar = True
      Size = 40
    end
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 250
    end
    object quSelfPostMFO: TStringField
      FieldName = 'MFO'
      FixedChar = True
      Size = 10
    end
  end
  object quPostContracts: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      
        'from %DataBaseName.dbo.Contracts Contracts, %DataBaseName.dbo.Na' +
        'klR NaklR'
      'where  Contracts.PostNo=NaklR.PostNo '
      ' and     NaklR.NaklNo=:NaklNo'
      ' and     Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 200
    Top = 23
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPostContractsNameContract: TStringField
      FieldName = 'NameContract'
      Origin = 'BASE.Contracts.NameContract'
      FixedChar = True
      Size = 50
    end
    object quPostContractsNomContract: TStringField
      FieldName = 'NomContract'
      Origin = 'BASE.Contracts.NomContract'
      FixedChar = True
    end
    object quPostContractsDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
  end
  object quRashod: TRxQuery
    OnCalcFields = quRashodCalcFields
    DatabaseName = 'Base'
    Filter = 'Kol > 0'
    Filtered = True
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip,MAX(Rashod.RasNo) RN,Rashod.Tovar' +
        'No,'
      '       CASE WHEN NaklR.DateNakl >= dbo.[DayChangeCalcSumNaklR]()'
      '            THEN CONVERT(Decimal(18,3),SUM(KolFull))'
      '            ELSE CONVERT(Decimal(18,3),SUM(Kol))'
      '       END Kol,'
      
        '       PriceOut,cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as fl' +
        'oat) PriceWithOutNDS,NameTovar,EdIzm,VidName,'
      '       CONVERT(SmallInt,PrintAkziz) PrintAkziz, '
      
        '       CASE WHEN ISNULL(Tovar.Sertificat,'#39#39')='#39#39' THEN '#39'.'#39'+SPACE(1' +
        '7)+'#39'.'#39'  ELSE  CASE WHEN LEN(Tovar.Sertificat)<19 THEN  Tovar.Ser' +
        'tificat+SPACE(18-LEN(Tovar.Sertificat))+'#39'.'#39'  ELSE Tovar.Sertific' +
        'at END  END Sertificat,'
      '       Tovar.BarCode, Tovar.CodeUKT'
      
        'from %DataBaseName.dbo.Rashod Rashod join %DataBaseName.dbo.Nakl' +
        'R NaklR on NaklR.NaklNo = Rashod.NaklNo,'
      
        '     %DataBaseName.dbo.Tovar Tovar left outer join %DataBaseName' +
        '.dbo.VidTov VidTov on (VidTov.VidNo=Tovar.VidNo),'
      '     %DataBaseName.dbo.TipNDS TipNDS'
      'where (Rashod.NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by NaklR.DateNakl,Rashod.TovarNo,PriceOut,NameTovar,EdIzm,' +
        'VidName,CONVERT(SmallInt,VidTov.PrintAkziz),Tovar.Sertificat, To' +
        'var.BarCode, TipNDSValue, Tovar.CodeUKT'
      'UNION ALL'
      
        'select CONVERT(SmallInt,2) Tip,RashodTara.RasNo RN, RashodTara.T' +
        'araNo TovarNo,'
      '       CASE WHEN NaklR.DateNakl >= dbo.[DayChangeCalcSumNaklR]()'
      '            THEN CONVERT(Decimal(18,3),SUM(KolFull))'
      '            ELSE CONVERT(Decimal(18,3),SUM(Kol))'
      '       END Kol,'
      '       RashodTara.Price PriceOut,'
      '       CASE'
      
        '        WHEN  RashodTara.TipTara=3  THEN cast(RashodTara.Price/(' +
        '100+TipNDS.TipNDSValue)*100 as float)'
      '       ELSE'
      '        cast(RashodTara.Price as float)'
      '       END PriceWithOutNDS,'
      '       Tara.NameTara NameTovar,'#39#1096#1090#39'  EdIzm,'#39#1058#1072#1088#1072#39' VidName,'
      
        '       CONVERT(SmallInt,0) PrintAkziz, '#39#39' Sertificat, '#39#39' BarCode' +
        ', '#39#39' CodeUKT'
      
        'from %DataBaseName.dbo.RashodTara RashodTara,  %DataBaseName.dbo' +
        '.NaklR NaklR,  %DataBaseName.dbo.Tara Tara,  %DataBaseName.dbo.T' +
        'ipNDS TipNDS'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara=3) and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)'
      
        'group by NaklR.DateNakl,RashodTara.RasNo,RashodTara.TaraNo,Rasho' +
        'dTara.TipTara,RashodTara.Price,NameTara, TipNDSValue'
      'order by Tip, RN'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'beer_kh'
      end>
    Left = 296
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
      end>
    object quRashodTip: TSmallintField
      FieldName = 'Tip'
    end
    object quRashodRN: TSmallintField
      FieldName = 'RN'
    end
    object quRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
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
    object quRashodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quRashodPrintAkziz: TSmallintField
      FieldName = 'PrintAkziz'
    end
    object quRashodSertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashodSummaWithOutNDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaWithOutNDS'
      Calculated = True
    end
    object quRashodSummaWithNDS: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaWithNDS'
      Calculated = True
    end
    object quRashodCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
  end
  object quRashodTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select (RashodTara.KolFull) Kol,RashodTara.Price,Tara.NameTara,'
      
        '       CONVERT(FLOAT,RashodTara.Price/ (:PercentNDS /100+1)) Pri' +
        'ceWithOutNDS,'
      '       RashodTara.TaraNo,Tara.EdIzm'
      
        'from %DataBaseName.dbo.RashodTara RashodTara, %DataBaseName.dbo.' +
        'Tara Tara'
      'where RashodTara.NaklNo=:NaklNo and'
      '      Tara.TaraNo=RashodTara.TaraNo and'
      '      RashodTara.TipTara = 1 and'
      '      KolFull > 0'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 384
    Top = 23
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PercentNDS'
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
  object quNaklRTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CASE WHEN NaklR.Buh = 3 and :ReceiverName <> '#39#39' THEN :Rec' +
        'eiverName ELSE Post.NameLong END NameLong,'
      '          NaklR.DateNakl,NaklR.Nom,'
      
        '          NaklR.PostNo,NaklR.SummaTara,AddressPost.Address, Nakl' +
        'R.Buh'
      
        'from %DataBaseName.dbo.NaklR NaklR, %DataBaseName.dbo.Post Post,' +
        ' %DataBaseName.dbo.AddressPost AddressPost'
      'where (NaklR.NaklNo=:NaklNo) and'
      '      (NaklR.PostNo=Post.PostNo) and'
      '      (AddressPost.AddressNo=NaklR.AddressNo) and'
      '      (AddressPost.PostNo=NaklR.PostNo)'
      ''
      ''
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 448
    Top = 103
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
  end
  object quTaraPak: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'exec %DataBasename.dbo.ReturnNaklTara :NaklNo')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBasename'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 560
    Top = 103
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
  end
  object ZRComposite1: TZRComposite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PaperType = zptContinuous
    Options.PreviewMode = zpmWholeReport
    Options.Scissors = False
    PageWidth = 138
    PageHeight = 70
    OnAddReports = ZRComposite1AddReports
    Left = 461
    Top = 202
  end
  object quRashod3: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip,Rashod.TovarNo,SUM(Rashod.Kol) Ko' +
        'l,'
      
        '       PriceOut,cast(PriceOut/1.2 as float) PriceWithOutNDS,Name' +
        'Tovar,EdIzm,VidName,'
      
        '       CONVERT(SmallInt,PrintAkziz) PrintAkziz,Tovar.Sertificat,' +
        ' Tovar.BarCode,'
      '       InfoParty.SeriesNumber,InfoParty.InventoryNumber'
      'from %DataBaseName.dbo.Rashod Rashod left outer join '
      
        '     %DataBaseName.dbo.InfoParty InfoParty on (Rashod.TovarNo=In' +
        'foParty.TovarNo and Rashod.PartyNo=InfoParty.PartyNo),'
      '     %DataBaseName.dbo.Tovar Tovar left outer join '
      
        '     %DataBaseName.dbo.VidTov VidTov on (VidTov.VidNo=Tovar.VidN' +
        'o)'
      'where (NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) '
      'group by Rashod.TovarNo,PriceOut,NameTovar,EdIzm,VidName,'
      '         PrintAkziz,Tovar.Sertificat, Tovar.BarCode,'
      '         InfoParty.SeriesNumber,InfoParty.InventoryNumber'
      'UNION ALL'
      'select CONVERT(SmallInt,2) Tip,RashodTara.TaraNo TovarNo,'
      '       RashodTara.Kol,'
      '       RashodTara.Price PriceOut,'
      '       CASE'
      
        '        WHEN  RashodTara.TipTara=3  THEN cast(RashodTara.Price/1' +
        '.2 as float)'
      '       ELSE'
      '        cast(RashodTara.Price as float)'
      '       END PriceWithOutNDS,'
      '       Tara.NameTara NameTovar,'#39#39'  EdIzm,'#39#39' VidName,'
      
        '       CONVERT(SmallInt,0) PrintAkziz, '#39#39' Sertificat, '#39#39' BarCode' +
        ','
      
        '       CONVERT(varchar(20),null) SeriesNumber,CONVERT(varchar(20' +
        '),null) InventoryNumber'
      
        'from %DataBaseName.dbo.RashodTara RashodTara, %DataBaseName.dbo.' +
        'NaklR NaklR,%DataBaseName.dbo.Tara Tara'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (RashodTara.NaklNo=NaklR.NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara=3)'
      'order by Tip'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 576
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
      end>
    object quRashod3Tip: TSmallintField
      FieldName = 'Tip'
    end
    object quRashod3TovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashod3Kol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashod3PriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashod3PriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashod3NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashod3EdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashod3VidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quRashod3PrintAkziz: TSmallintField
      FieldName = 'PrintAkziz'
    end
    object quRashod3Sertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quRashod3BarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashod3SeriesNumber: TStringField
      FieldName = 'SeriesNumber'
      FixedChar = True
    end
    object quRashod3InventoryNumber: TStringField
      FieldName = 'InventoryNumber'
      FixedChar = True
    end
  end
  object quIsAlcohol: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select %DataBaseName.dbo.IsAlcohol(:NaklNo) IsAlcohol'
      ''
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 768
    Top = 23
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quIsAlcoholIsAlcohol: TBooleanField
      FieldName = 'IsAlcohol'
    end
  end
  object quIsTaraForAlc: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DocDNo'
      'from %DataBaseName.dbo.DocToDoc'
      'where TipDocMNo = 2'
      '  and TipDocDNo = 2'
      '  and DocDNo =:NaklNo'
      '  and %DataBaseName.dbo.IsAlcohol(DocMNo) = 1')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 864
    Top = 23
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quIsTaraForAlcDocDNo: TIntegerField
      FieldName = 'DocDNo'
    end
  end
  object quDoPrintQRcode: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select  R.TovarNo'
      'from %DataBaseName.dbo.Rashod R'
      '     join %DataBaseName.dbo.NaklR N on R.NaklNo=N.NaklNo'
      '     join %DataBaseName.dbo.Tovar T on R.TovarNo=T.TovarNo'
      '     join %DataBaseName.dbo.Company C on T.CompanyNo=C.CompanyNo'
      
        'where R.NaklNo=:NaklNo and C.AddKey1 = 1 and N.VidNaklNo = 1 and' +
        ' N.Buh=2'
      ''
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'b2_kh'
      end>
    Left = 864
    Top = 103
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
  end
end
