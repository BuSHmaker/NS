object fmzrNalogNakl: TfmzrNalogNakl
  Left = 28
  Top = 32
  Width = 985
  Height = 490
  Caption = 'fmzrNalogNakl'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object ZReport1: TZReport
    Left = 55
    Top = 50
    Width = 168
    Height = 96
    DataSet = quRashod
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Options.Font.Condensed = True
    Options.PreviewMode = zpmWholeReport
    Margins.Left = 1
    PrintIfEmpty = True
    Minimized = True
    object zrvNameTovar: TZRField
      Format.Width = 30
      DataField = 'NameTovar'
      DataSet = quRashod
    end
    object zrvEdIzm: TZRField
      Format.Width = 5
      DataField = 'EdIzm'
      DataSet = quRashod
    end
    object zrvPriceOut: TZRField
      Format.Width = 19
      DataField = 'PriceOut'
      DataSet = quRashod
    end
    object zrvKol: TZRField
      Format.Width = 19
      DataField = 'Kol'
      DataSet = quRashod
    end
    object zrvPriceWithOutNDS: TZRField
      Format.DisplayMask = '0.000000'
      Format.Width = 10
      DataField = 'PriceWithOutNDS'
      DataSet = quRashod
    end
    object zrvNom: TZRField
      Format.Width = 10
      DataField = 'Nom'
      DataSet = quNaklR
    end
    object zrvNameLong: TZRField
      Format.Width = 100
      DataField = 'NameLong'
      DataSet = quNaklR
    end
    object zrvDateNakl: TZRField
      Format.Width = 18
      DataField = 'DateNakl'
      DataSet = quNaklR
    end
    object zrvCodeNDS: TZRField
      Format.Width = 12
      DataField = 'CodeNDS'
      DataSet = quNaklR
    end
    object zrvNoSvidNDS: TZRField
      Format.Width = 8
      DataField = 'NoSvidNDS'
      DataSet = quNaklR
    end
    object zrvAddress: TZRField
      Format.Width = 35
      DataField = 'Address'
      DataSet = quNaklR
    end
    object zrvPhone: TZRField
      Format.Width = 15
      DataField = 'Phone'
      DataSet = quNaklR
    end
    object zrvSelfNameLong: TZRField
      Format.Width = 40
      DataField = 'NameLong'
      DataSet = quSelfPost
    end
    object zrvSelfCodeNDS: TZRField
      Format.Width = 12
      DataField = 'CodeNDS'
      DataSet = quSelfPost
    end
    object zrvSelfNoSvidNDS: TZRField
      Format.Width = 8
      DataField = 'NoSvidNDS'
      DataSet = quSelfPost
    end
    object zrvSelfAddress: TZRField
      Format.Width = 30
      DataField = 'Address'
      DataSet = quSelfPost
    end
    object zrvSelfPhone: TZRField
      Format.Width = 15
      DataField = 'Phone'
      DataSet = quSelfPost
    end
    object zrvSumma7: TZRExpression
      OnGetValue = zrvSumma7GetValue
    end
    object zrvSummaNDS: TZRExpression
      Format.DisplayMask = '0.00'
      OnGetValue = zrvSummaNDSGetValue
    end
    object zrvSummaNakl: TZRExpression
      Format.DisplayMask = '0.00'
      OnGetValue = zrvSummaNaklGetValue
    end
    object zrvSummaV_11: TZRExpression
      OnGetValue = zrvSummaV_11GetValue
    end
    object zrvSummaVII_7: TZRExpression
      OnGetValue = zrvSummaVII_7GetValue
    end
    object zrvSummaTara: TZRExpression
      Format.DisplayMask = '0.00'
      OnGetValue = zrvSummaTaraGetValue
    end
    object zrvI: TZRExpression
      OnGetValue = zrvIGetValue
    end
    object ZReport1PageHeader: TZRBand
      Left = 1
      Top = 11
      Width = 166
      Height = 1
      Stretch = False
      BandType = zbtPageHeader
      object ZRSystemLabel1: TZRSystemLabel
        Left = 71
        Top = 0
        Width = 6
        Height = 1
        AutoSize = zasWidth
        DataKind = zsdPageNumber
        WordWrap = True
      end
      object ZRLabel1: TZRLabel
        Left = 67
        Top = 0
        Width = 4
        Height = 1
        Caption = #1057#1090#1088'.'
      end
    end
    object ZReport1Header: TZRBand
      Left = 1
      Top = 12
      Width = 166
      Height = 42
      Stretch = False
      BandType = zbtHeader
      object ZRLabel38: TZRLabel
        Left = 0
        Top = 30
        Width = 4
        Height = 12
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        WordWrap = True
      end
      object ZRFrameLine3: TZRFrameLine
        Left = 39
        Top = 3
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRFrameLine2: TZRFrameLine
        Left = 39
        Top = 0
        Width = 5
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
      end
      object ZRLabel2: TZRLabel
        Left = 0
        Top = 0
        Width = 39
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1054#1088#1080#1075'i'#1085#1072#1083' ('#1074#1080#1076#1072#1108#1090#1100#1089#1103' '#1087#1086#1082#1091#1087#1094#1102')'
      end
      object ZRLabel3: TZRLabel
        Left = 0
        Top = 3
        Width = 39
        Height = 2
        Frame.Left = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1050#1086#1087'i'#1103' ('#1079#1072#1083#1080#1096#1072#1108#1090#1100#1089#1103' '#1091' '#1087#1088#1086#1076#1072#1074#1094#1103')'
      end
      object ZRLabel4: TZRLabel
        Left = 96
        Top = 0
        Width = 35
        Height = 6
        Caption = 
          #1047#1072#1090#1074#1077#1088#1076#1078#1077#1085#1086' '#1085#1072#1082#1072#1079#1086#1084' '#1044#1055#1040' '#1059#1082#1088#1072'i'#1085#1080'       '#1074'i'#1076' 30 '#1090#1088#1072#1074#1085#1103' 1997 '#1088'. '#8470'165' +
          ' ('#1091' '#1088#1077#1076#1072#1082#1094'ii '#1085#1072#1082#1072#1079#1091' '#1044#1055#1040' '#1059#1082#1088#1072'i'#1085#1080' '#1074'i'#1076' 08.10.98 '#1088'. '#8470'469, '#1079' '#1091#1088#1072#1093#1091#1074#1072#1085 +
          #1085#1103#1084' '#1079#1085'i'#1085', '#1074#1085#1077#1089#1077#1085#1085#1080#1093' '#1085#1072#1082#1072#1079#1086#1084' '#1044#1055#1040' '#1059#1082#1088#1072'i'#1085#1080' '#1074'i'#1076' 30.06.05 '#1088'. '#8470' 244)'
        WordWrap = True
      end
      object ZRLabel5: TZRLabel
        Left = 0
        Top = 5
        Width = 44
        Height = 1
        Caption = '('#1053#1077#1087#1086#1090#1088'i'#1073#1085#1077' '#1074#1080#1076'i'#1083#1080#1090#1080' '#1087#1086#1084'i'#1090#1082#1086#1102' "'#1061'")'
        WordWrap = True
      end
      object ZRLabel6: TZRLabel
        Left = 55
        Top = 6
        Width = 34
        Height = 1
        FontStyles = [zfsBold]
        Caption = #1055' '#1054' '#1044' '#1040' '#1058' '#1050' '#1054' '#1042' '#1040'  '#1053' '#1040' '#1050' '#1051' '#1040' '#1044' '#1053' '#1040
        WordWrap = True
      end
      object ZRLabel7: TZRLabel
        Left = 0
        Top = 7
        Width = 33
        Height = 1
        Caption = #1044#1072#1090#1072' '#1074#1080#1087#1080#1089#1082#1080' '#1087#1086#1076#1072#1090#1082#1086#1074#1086#1111' '#1085#1072#1082#1083#1072#1076#1085#1086#1111
        WordWrap = True
      end
      object ZRLabel8: TZRLabel
        Left = 34
        Top = 7
        Width = 14
        Height = 1
        FontStyles = [zfsBold]
        Variable = zrvDateNakl
        WordWrap = True
      end
      object ZRLabel9: TZRLabel
        Left = 115
        Top = 7
        Width = 17
        Height = 1
        FontStyles = [zfsBold]
        Variable = zrvNom
        WordWrap = True
      end
      object ZRLabel10: TZRLabel
        Left = 98
        Top = 7
        Width = 16
        Height = 1
        AutoSize = zasWidth
        Caption = #1055#1086#1088#1103#1076#1082#1086#1074#1080#1081' '#1085#1086#1084#1077#1088
        WordWrap = True
      end
      object ZRLabel13: TZRLabel
        Left = 0
        Top = 11
        Width = 47
        Height = 1
        Caption = #1054#1089#1086#1073#1072' ('#1087#1083#1072#1090#1085#1080#1082' '#1087#1086#1076#1072#1090#1082#1091') - '#1087#1088#1086#1076#1072#1074#1077#1094#1100
        WordWrap = True
      end
      object ZRLabel14: TZRLabel
        Left = -1
        Top = 12
        Width = 69
        Height = 4
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = zrvSelfNameLong
        WordWrap = True
      end
      object ZRLabel15: TZRLabel
        Left = 70
        Top = 12
        Width = 62
        Height = 4
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Caption = #1054#1054#1054' "'#1050#1086#1084#1087#1072#1085#1080#1103' '#1053#1057'"'
        Variable = zrvNameLong
        WordWrap = True
      end
      object ZRLabel16: TZRLabel
        Left = 70
        Top = 11
        Width = 62
        Height = 1
        Caption = #1054#1089#1086#1073#1072' ('#1087#1083#1072#1090#1085#1080#1082' '#1087#1086#1076#1072#1090#1082#1091') - '#1087#1086#1082#1091#1087#1077#1094#1100
        WordWrap = True
      end
      object ZRLabel17: TZRLabel
        Left = 0
        Top = 16
        Width = 56
        Height = 1
        Caption = '('#1085#1072#1079#1074#1072','#1087#1088'i'#1079#1074#1080#1097#1077',i'#1084#39#1103','#1087#1086' '#1073#1072#1090#1100#1082#1086#1074'i - '#1076#1083#1103' '#1092'i'#1079#1080#1095#1085#1086#1111' '#1086#1089#1086#1073#1080')'
        WordWrap = True
      end
      object ZRLabel18: TZRLabel
        Left = 70
        Top = 16
        Width = 62
        Height = 1
        Caption = '('#1085#1072#1079#1074#1072','#1087#1088'i'#1079#1074#1080#1097#1077',i'#1084#39#1103','#1087#1086' '#1073#1072#1090#1100#1082#1086#1074'i - '#1076#1083#1103' '#1092'i'#1079#1080#1095#1085#1086#1111' '#1086#1089#1086#1073#1080')'
        WordWrap = True
      end
      object ZRLabel19: TZRLabel
        Left = 31
        Top = 17
        Width = 14
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = '307509720329'
        Variable = zrvSelfCodeNDS
        WordWrap = True
      end
      object ZRLabel11: TZRLabel
        Left = 0
        Top = 17
        Width = 31
        Height = 2
        Caption = 'I'#1085#1076#1080#1074'i'#1076#1091#1072#1083#1100#1085#1080#1081' '#1087#1086#1076#1072#1090#1082#1086#1074#1080#1081' '#1085#1086#1084#1077#1088' '#1087#1088#1086#1076#1072#1074#1094#1103
        WordWrap = True
      end
      object ZRLabel20: TZRLabel
        Left = 70
        Top = 17
        Width = 28
        Height = 2
        Caption = 'I'#1085#1076#1080#1074'i'#1076#1091#1072#1083#1100#1085#1080#1081' '#1087#1086#1076#1072#1090#1082#1086#1074#1080#1081' '#1085#1086#1084#1077#1088' '#1087#1086#1082#1091#1087#1094#1103
        WordWrap = True
      end
      object ZRLabel21: TZRLabel
        Left = 0
        Top = 20
        Width = 31
        Height = 1
        Caption = #1052'i'#1089#1094#1077' '#1079#1085#1072#1093#1086#1076#1078#1077#1085#1085#1103' '#1087#1088#1086#1076#1072#1074#1094#1103
        WordWrap = True
      end
      object ZRLabel22: TZRLabel
        Left = 70
        Top = 20
        Width = 28
        Height = 1
        Caption = #1052'i'#1089#1094#1077' '#1079#1085#1072#1093#1086#1076#1078#1077#1085#1085#1103' '#1087#1086#1082#1091#1087#1094#1103
        WordWrap = True
      end
      object ZRLabel23: TZRLabel
        Left = 31
        Top = 20
        Width = 33
        Height = 4
        Caption = #1084'. '#1061#1072#1088#1082#1110#1074', '#1074#1091#1083' '#1052#1086#1088#1086#1079#1086#1074#1072' 11'
        Variable = zrvSelfAddress
        WordWrap = True
      end
      object ZRLabel24: TZRLabel
        Left = 98
        Top = 20
        Width = 34
        Height = 4
        Caption = #1052#1110#1089#1094#1077' '#1079#1085#1072#1093#1086#1076#1078#1077#1085#1085#1103' '#1087#1088#1086#1076#1072#1074#1094#1103
        Variable = zrvAddress
        WordWrap = True
      end
      object ZRLabel25: TZRLabel
        Left = 31
        Top = 24
        Width = 33
        Height = 1
        Caption = '51-79-12, 51-79-22, 58-58-55'
        Variable = zrvSelfPhone
        WordWrap = True
      end
      object ZRLabel26: TZRLabel
        Left = 0
        Top = 24
        Width = 31
        Height = 1
        Caption = #1053#1086#1084#1077#1088' '#1090#1077#1083#1077#1092#1086#1085#1072
        WordWrap = True
      end
      object ZRLabel12: TZRLabel
        Left = 98
        Top = 17
        Width = 14
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = '307509720329'
        Variable = zrvCodeNDS
        WordWrap = True
      end
      object ZRLabel27: TZRLabel
        Left = 98
        Top = 24
        Width = 34
        Height = 1
        Caption = '51-79-12, 51-79-22, 58-58-55'
        Variable = zrvPhone
        WordWrap = True
      end
      object ZRLabel28: TZRLabel
        Left = 70
        Top = 24
        Width = 28
        Height = 1
        Caption = #1053#1086#1084#1077#1088' '#1090#1077#1083#1077#1092#1086#1085#1072
        WordWrap = True
      end
      object ZRLabel29: TZRLabel
        Left = 0
        Top = 25
        Width = 31
        Height = 3
        Caption = #1053#1086#1084#1077#1088' '#1089#1074'i'#1076#1086#1094#1090#1074#1072' '#1087#1088#1086' '#1088#1077#1108#1089#1090#1088#1072#1094'i'#1102' '#1087#1083#1072#1090#1085#1080#1082#1072' '#1055#1044#1042' ('#1087#1088#1086#1076#1072#1074#1094#1103')'
        WordWrap = True
      end
      object ZRLabel30: TZRLabel
        Left = 31
        Top = 25
        Width = 28
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.Y = zahCenter
        Caption = '307509720329'
        Variable = zrvSelfNoSvidNDS
        WordWrap = True
      end
      object ZRLabel31: TZRLabel
        Left = 70
        Top = 25
        Width = 28
        Height = 3
        Caption = #1053#1086#1084#1077#1088' '#1089#1074'i'#1076#1086#1094#1090#1074#1072' '#1087#1088#1086' '#1088#1077#1108#1089#1090#1088#1072#1094'i'#1102' '#1087#1083#1072#1090#1085#1080#1082#1072' '#1055#1044#1042' ('#1087#1086#1082#1091#1087#1094#1103')'
        WordWrap = True
      end
      object ZRLabel32: TZRLabel
        Left = 98
        Top = 25
        Width = 28
        Height = 3
        Frame.Left = 1
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        FontStyles = [zfsBold]
        Alignment.Y = zahCenter
        Caption = '307509720329'
        Variable = zrvNoSvidNDS
        WordWrap = True
      end
      object ZRLabel33: TZRLabel
        Left = 0
        Top = 28
        Width = 15
        Height = 1
        Caption = #1059#1084#1086#1074#1072' '#1087#1086#1089#1090#1072#1074#1082#1080
        WordWrap = True
      end
      object ZRLabel34: TZRLabel
        Left = 15
        Top = 28
        Width = 53
        Height = 1
        Caption = #1059#1084#1086#1074#1072' '#1087#1088#1086#1076#1072#1078#1091
        WordWrap = True
      end
      object ZRLabel35: TZRLabel
        Left = 99
        Top = 28
        Width = 30
        Height = 1
        Caption = #1059#1084#1086#1074#1072' '#1087#1088#1086#1076#1072#1078#1091
        WordWrap = True
      end
      object ZRLabel36: TZRLabel
        Left = 70
        Top = 28
        Width = 28
        Height = 1
        Caption = #1060#1086#1088#1084#1072' '#1087#1088#1086#1074#1077#1076#1077#1085#1080#1093' '#1088#1086#1079#1088#1072#1093#1091#1085#1082'i'#1074
        WordWrap = True
      end
      object ZRLabel37: TZRLabel
        Left = 1
        Top = 32
        Width = 1
        Height = 6
        Caption = #1056#1054#1047#1044'I'#1051
        WordWrap = True
      end
      object ZRLabel39: TZRLabel
        Left = 4
        Top = 30
        Width = 11
        Height = 12
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = 
          #1044#1072#1090#1072' '#1074'i'#1076#1074#1072#1085#1090#1072'- '#1078#1077#1085#1085#1103' ('#1074#1080#1082#1086'- '#1085#1072#1085#1085#1103', '#1087#1086#1089#1090#1072#1074#1082#1080', ('#1086#1087#1083#1072#1090#1080') '#1090#1086#1074#1072#1088'i'#1074' ('#1087 +
          #1086#1089#1083#1091#1075')'
        WordWrap = True
      end
      object ZRLabel40: TZRLabel
        Left = 15
        Top = 30
        Width = 51
        Height = 12
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1053#1086#1084#1077#1085#1082#1083#1072#1090#1091#1088#1072' '#1087#1086#1089#1090#1072#1074#1082#1080' '#1090#1086#1074#1072#1088'i'#1074' ('#1087#1086#1089#1083#1091#1075') '#1087#1088#1086#1076#1072#1074#1094#1103
        WordWrap = True
      end
      object ZRLabel41: TZRLabel
        Left = 66
        Top = 30
        Width = 5
        Height = 12
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1054#1076#1080#1085#1080#1094#1103' '#1074#1080#1084'i'#1088#1091' '#1090#1086#1074#1072#1088#1091
        WordWrap = True
      end
      object ZRLabel42: TZRLabel
        Left = 71
        Top = 30
        Width = 7
        Height = 12
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1050'i'#1083#1100#1082'i'#1089#1090#1100' ('#1086#1073#39#1077#1084', '#1086#1073#1089#1103#1075')'
        WordWrap = True
      end
      object ZRLabel43: TZRLabel
        Left = 78
        Top = 30
        Width = 11
        Height = 12
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1062'i'#1085#1072' '#1087#1086#1089#1090#1072#1074#1082#1080' '#1086#1076#1080#1085#1080#1094'i '#1087#1088#1086#1076#1091#1082#1094'i'#1111' '#1073#1077#1079' '#1091#1088#1072#1093#1086#1074#1072#1085#1085#1103' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel44: TZRLabel
        Left = 89
        Top = 30
        Width = 33
        Height = 5
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1054#1073#1089#1103#1075' '#1087#1086#1089#1090#1072#1074#1082#1080' ('#1073#1072#1079#1072' '#1086#1087#1086#1076#1072#1090#1082#1091#1074#1072#1085#1085#1103') '#1073#1077#1079' '#1091#1088#1072#1093#1086#1074#1072#1085#1085#1103' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel45: TZRLabel
        Left = 89
        Top = 35
        Width = 12
        Height = 7
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = '20%'
        WordWrap = True
      end
      object ZRLabel46: TZRLabel
        Left = 101
        Top = 35
        Width = 9
        Height = 7
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = '0%('#1088#1077#1072#1083'i'#1079#1072#1094'i'#1103' '#1085#1072' '#1084#1080#1090#1085'i'#1081' '#1090#1077#1088#1080#1090#1086#1088'i'#1111' '#1059#1082#1088#1072#1111#1085#1080')'
        WordWrap = True
      end
      object ZRLabel47: TZRLabel
        Left = 110
        Top = 35
        Width = 6
        Height = 7
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = '0% ('#1077#1082#1089#1087#1086#1088#1090')'
        WordWrap = True
      end
      object ZRLabel48: TZRLabel
        Left = 116
        Top = 35
        Width = 6
        Height = 7
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1047#1074'i'#1083#1100#1085#1077#1085#1085#1103' '#1074'i'#1076' '#1055#1044#1042' '
        WordWrap = True
      end
      object ZRLabel49: TZRLabel
        Left = 122
        Top = 30
        Width = 10
        Height = 12
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1047#1072#1075#1072#1083#1100#1085#1072' '#1089#1091#1084#1072' '#1082#1086#1096#1090'i'#1074', '#1097#1086' '#1087'i'#1076#1083#1103#1075#1072#1108' '#1086#1087#1083#1072#1090'i'
        WordWrap = True
      end
    end
    object ZReport1ColumnHeader: TZRBand
      Left = 1
      Top = 54
      Width = 166
      Height = 2
      Stretch = True
      BandType = zbtColumnHeader
      object ZRLabel50: TZRLabel
        Left = 0
        Top = 0
        Width = 4
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '1'
        WordWrap = True
      end
      object ZRLabel51: TZRLabel
        Left = 4
        Top = 0
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '2'
        WordWrap = True
      end
      object ZRLabel52: TZRLabel
        Left = 15
        Top = 0
        Width = 51
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '3'
        WordWrap = True
      end
      object ZRLabel53: TZRLabel
        Left = 66
        Top = 0
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '4'
        WordWrap = True
      end
      object ZRLabel54: TZRLabel
        Left = 71
        Top = 0
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '5'
        WordWrap = True
      end
      object ZRLabel55: TZRLabel
        Left = 78
        Top = 0
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '6'
        WordWrap = True
      end
      object ZRLabel56: TZRLabel
        Left = 89
        Top = 0
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '7'
        WordWrap = True
      end
      object ZRLabel57: TZRLabel
        Left = 101
        Top = 0
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '8'
        WordWrap = True
      end
      object ZRLabel58: TZRLabel
        Left = 122
        Top = 0
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '11'
        WordWrap = True
      end
      object ZRLabel59: TZRLabel
        Left = 116
        Top = 0
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '10'
        WordWrap = True
      end
      object ZRLabel60: TZRLabel
        Left = 110
        Top = 0
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = '9'
        WordWrap = True
      end
    end
    object ZReport1Detail: TZRBand
      Left = 1
      Top = 56
      Width = 166
      Height = 1
      Stretch = True
      DesignSize = (
        1163
        15)
      BandType = zbtDetail
      object ZRLabel61: TZRLabel
        Left = 122
        Top = 0
        Width = 10
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawCenter
        Alignment.Y = zahBandTop
        WordWrap = True
      end
      object ZRLabel62: TZRLabel
        Left = 116
        Top = 0
        Width = 6
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawCenter
        Alignment.Y = zahBandTop
        WordWrap = True
      end
      object ZRLabel63: TZRLabel
        Left = 110
        Top = 0
        Width = 6
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawCenter
        Alignment.Y = zahBandTop
        WordWrap = True
      end
      object ZRLabel64: TZRLabel
        Left = 101
        Top = 0
        Width = 9
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawCenter
        Alignment.Y = zahBandTop
        WordWrap = True
      end
      object ZRLabel65: TZRLabel
        Left = 89
        Top = 0
        Width = 12
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawRight
        Alignment.Y = zahBandTop
        Caption = '1'
        Variable = zrvSumma7
      end
      object ZRLabel66: TZRLabel
        Left = 78
        Top = 0
        Width = 11
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawRight
        Alignment.Y = zahBandTop
        Caption = '6'
        Variable = zrvPriceWithOutNDS
        WordWrap = True
      end
      object ZRLabel67: TZRLabel
        Left = 71
        Top = 0
        Width = 7
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawRight
        Alignment.Y = zahBandTop
        Caption = '5'
        Variable = zrvKol
        WordWrap = True
      end
      object ZRLabel68: TZRLabel
        Left = 66
        Top = 0
        Width = 5
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawCenter
        Alignment.Y = zahBandTop
        Caption = '4'
        Variable = zrvEdIzm
        WordWrap = True
      end
      object ZRLabel69: TZRLabel
        Left = 15
        Top = 0
        Width = 51
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.Y = zahBandTop
        Caption = '3'
        Variable = zrvNameTovar
        WordWrap = True
      end
      object ZRLabel70: TZRLabel
        Left = 4
        Top = 0
        Width = 11
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawCenter
        Alignment.Y = zahBandTop
        Caption = '2'
        Variable = zrvDateNakl
        WordWrap = True
      end
      object ZRLabel71: TZRLabel
        Left = 0
        Top = 0
        Width = 4
        Height = 1
        Anchors = [akLeft, akTop, akBottom]
        Frame.Right = 1
        Alignment.X = zawCenter
        Alignment.Y = zahBandTop
        Caption = 'I'
        Variable = zrvI
        WordWrap = True
      end
    end
    object ZReport1Footer: TZRBand
      Left = 1
      Top = 57
      Width = 166
      Height = 34
      Frame.Bottom = 1
      Stretch = True
      BandType = zbtFooter
      object ZRLabel156: TZRLabel
        Left = 4
        Top = 0
        Width = 62
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1042#1089#1100#1086#1075#1086' '#1087#1086' '#1088#1086#1079#1076'i'#1083#1091' I'
        WordWrap = True
      end
      object ZRLabel157: TZRLabel
        Left = 78
        Top = 0
        Width = 11
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        WordWrap = True
      end
      object ZRLabel158: TZRLabel
        Left = 66
        Top = 0
        Width = 5
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel159: TZRLabel
        Left = 71
        Top = 0
        Width = 7
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel160: TZRLabel
        Left = 89
        Top = 0
        Width = 12
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaV_11
        WordWrap = True
      end
      object ZRLabel161: TZRLabel
        Left = 101
        Top = 0
        Width = 9
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel162: TZRLabel
        Left = 110
        Top = 0
        Width = 6
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel163: TZRLabel
        Left = 122
        Top = 0
        Width = 10
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Variable = zrvSummaV_11
        WordWrap = True
      end
      object ZRLabel164: TZRLabel
        Left = 116
        Top = 0
        Width = 6
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel165: TZRLabel
        Left = 4
        Top = 3
        Width = 62
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1058#1086#1074#1072#1088#1085#1086'-'#1090#1088#1072#1085#1089#1087#1086#1088#1090#1085'i '#1074#1080#1090#1088#1072#1090#1080
        WordWrap = True
      end
      object ZRLabel166: TZRLabel
        Left = 66
        Top = 3
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel167: TZRLabel
        Left = 71
        Top = 3
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel168: TZRLabel
        Left = 78
        Top = 3
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        WordWrap = True
      end
      object ZRLabel169: TZRLabel
        Left = 89
        Top = 3
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel170: TZRLabel
        Left = 101
        Top = 3
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel171: TZRLabel
        Left = 110
        Top = 3
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel172: TZRLabel
        Left = 116
        Top = 3
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel173: TZRLabel
        Left = 122
        Top = 3
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel174: TZRLabel
        Left = 4
        Top = 5
        Width = 62
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1047#1074#1086#1088#1086#1090#1085#1072'  ('#1079#1072#1089#1090#1072#1074#1085#1072') '#1090#1072#1088#1072
        WordWrap = True
      end
      object ZRLabel175: TZRLabel
        Left = 66
        Top = 5
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'X'
        WordWrap = True
      end
      object ZRLabel176: TZRLabel
        Left = 71
        Top = 5
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'X'
        WordWrap = True
      end
      object ZRLabel177: TZRLabel
        Left = 78
        Top = 5
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'X'
        WordWrap = True
      end
      object ZRLabel178: TZRLabel
        Left = 89
        Top = 5
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'X'
        WordWrap = True
      end
      object ZRLabel179: TZRLabel
        Left = 101
        Top = 5
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'X'
        WordWrap = True
      end
      object ZRLabel180: TZRLabel
        Left = 110
        Top = 5
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'X'
        WordWrap = True
      end
      object ZRLabel181: TZRLabel
        Left = 116
        Top = 5
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'X'
        WordWrap = True
      end
      object ZRLabel182: TZRLabel
        Left = 122
        Top = 5
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaTara
        WordWrap = True
      end
      object ZRLabel183: TZRLabel
        Left = 15
        Top = 7
        Width = 51
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1053#1072#1076#1073#1072#1074#1082#1072' (+)'
        WordWrap = True
      end
      object ZRLabel184: TZRLabel
        Left = 66
        Top = 7
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel185: TZRLabel
        Left = 71
        Top = 7
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel186: TZRLabel
        Left = 78
        Top = 7
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel187: TZRLabel
        Left = 89
        Top = 7
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel188: TZRLabel
        Left = 101
        Top = 7
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel189: TZRLabel
        Left = 110
        Top = 7
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel190: TZRLabel
        Left = 116
        Top = 7
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel191: TZRLabel
        Left = 122
        Top = 7
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel192: TZRLabel
        Left = 0
        Top = 0
        Width = 4
        Height = 3
        Frame.Top = 1
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel193: TZRLabel
        Left = 0
        Top = 3
        Width = 4
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'II'
        WordWrap = True
      end
      object ZRLabel194: TZRLabel
        Left = 0
        Top = 5
        Width = 4
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'III'
        WordWrap = True
      end
      object ZRLabel195: TZRLabel
        Left = 0
        Top = 7
        Width = 4
        Height = 4
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'IV'
        WordWrap = True
      end
      object ZRLabel196: TZRLabel
        Left = 122
        Top = 9
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel197: TZRLabel
        Left = 122
        Top = 11
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = 'SUM'
        Variable = zrvSummaV_11
        WordWrap = True
      end
      object ZRLabel198: TZRLabel
        Left = 116
        Top = 9
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel199: TZRLabel
        Left = 116
        Top = 11
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel200: TZRLabel
        Left = 110
        Top = 9
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel201: TZRLabel
        Left = 110
        Top = 11
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel202: TZRLabel
        Left = 101
        Top = 9
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel203: TZRLabel
        Left = 101
        Top = 11
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel204: TZRLabel
        Left = 89
        Top = 11
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = 'SUM'
        Variable = zrvSummaV_11
        WordWrap = True
      end
      object ZRLabel205: TZRLabel
        Left = 89
        Top = 9
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel206: TZRLabel
        Left = 71
        Top = 9
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel207: TZRLabel
        Left = 78
        Top = 11
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel208: TZRLabel
        Left = 78
        Top = 9
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel209: TZRLabel
        Left = 66
        Top = 11
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel210: TZRLabel
        Left = 71
        Top = 11
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel211: TZRLabel
        Left = 15
        Top = 9
        Width = 51
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1047#1085#1080#1078#1082#1072' (-)'
        WordWrap = True
      end
      object ZRLabel212: TZRLabel
        Left = 66
        Top = 9
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel213: TZRLabel
        Left = 4
        Top = 11
        Width = 62
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1042#1089#1100#1086#1075#1086' '#1087#1086' '#1088#1086#1079#1076'i'#1083#1072#1093' I+II+IV'
        WordWrap = True
      end
      object ZRLabel214: TZRLabel
        Left = 0
        Top = 11
        Width = 4
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'V'
        WordWrap = True
      end
      object ZRLabel215: TZRLabel
        Left = 4
        Top = 7
        Width = 11
        Height = 4
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1047#1072#1075#1072#1083#1100#1085#1072' '#1089#1091#1084#1072' '#1079' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel216: TZRLabel
        Left = 0
        Top = 13
        Width = 4
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'VI'
        WordWrap = True
      end
      object ZRLabel217: TZRLabel
        Left = 4
        Top = 13
        Width = 62
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1055#1086#1076#1072#1090#1086#1082' '#1085#1072' '#1076#1086#1076#1072#1085#1091' '#1074#1072#1088#1090'i'#1089#1090#1100
        WordWrap = True
      end
      object ZRLabel218: TZRLabel
        Left = 66
        Top = 13
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel219: TZRLabel
        Left = 71
        Top = 13
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel220: TZRLabel
        Left = 78
        Top = 13
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel221: TZRLabel
        Left = 89
        Top = 13
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaNDS
        WordWrap = True
      end
      object ZRLabel222: TZRLabel
        Left = 101
        Top = 13
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel223: TZRLabel
        Left = 110
        Top = 13
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel224: TZRLabel
        Left = 116
        Top = 13
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel225: TZRLabel
        Left = 122
        Top = 13
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaNDS
        WordWrap = True
      end
      object ZRLabel226: TZRLabel
        Left = 0
        Top = 15
        Width = 4
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        Caption = 'VII'
        WordWrap = True
      end
      object ZRLabel227: TZRLabel
        Left = 4
        Top = 15
        Width = 62
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Caption = #1047#1072#1075#1072#1083#1100#1085#1072' '#1089#1091#1084#1072' '#1079' '#1055#1044#1042
        WordWrap = True
      end
      object ZRLabel228: TZRLabel
        Left = 66
        Top = 15
        Width = 5
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel229: TZRLabel
        Left = 71
        Top = 15
        Width = 7
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel230: TZRLabel
        Left = 78
        Top = 15
        Width = 11
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel231: TZRLabel
        Left = 89
        Top = 15
        Width = 12
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaVII_7
        WordWrap = True
      end
      object ZRLabel232: TZRLabel
        Left = 101
        Top = 15
        Width = 9
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel233: TZRLabel
        Left = 110
        Top = 15
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel234: TZRLabel
        Left = 116
        Top = 15
        Width = 6
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawCenter
        WordWrap = True
      end
      object ZRLabel235: TZRLabel
        Left = 122
        Top = 15
        Width = 10
        Height = 2
        Frame.Right = 1
        Frame.Bottom = 1
        Alignment.X = zawRight
        Caption = '1'
        Variable = zrvSummaNakl
        WordWrap = True
      end
      object ZRLabel236: TZRLabel
        Left = 0
        Top = 17
        Width = 132
        Height = 2
        Caption = 
          #1057#1091#1084#1080' '#1055#1044#1042', '#1085#1072#1088#1072#1093#1086#1074#1072#1085'i ('#1089#1087#1083#1072#1095#1077#1085'i) '#1091' '#1079#1074#39#1103#1079#1082#1091' '#1079' '#1087#1086#1089#1090#1072#1074#1082#1086#1102' '#1090#1086#1074#1072#1088'i'#1074' ('#1087 +
          #1086#1089#1083#1091#1075'), '#1079#1072#1079#1085#1072#1095#1077#1085#1080#1093' '#1074' '#1094'i'#1081' '#1085#1072#1082#1083#1072#1076#1085'i'#1081', '#1074#1080#1079#1085#1072#1095#1077#1085'i '#1074'i'#1088#1085#1086' '#1090#1072' '#1074'i'#1076#1087#1086#1074'i'#1076#1072 +
          #1102#1090#1100' '#1089#1091#1084'i '#1087#1086#1076#1072#1090#1082#1086#1074#1080#1093' '#1079#1072#1073#1086#1074#39#1103#1079#1072#1085#1100' '#1087#1088#1086#1076#1072#1074#1094#1103', i '#1074#1082#1083#1102#1095#1077#1085'i '#1076#1086' '#1088#1077#1077#1089#1090#1088#1091' ' +
          #1086#1090#1088#1080#1084#1072#1085#1080#1093' '#1090#1072' '#1074#1080#1076#1072#1085#1080#1093' '#1087#1086#1076#1072#1090#1082#1086#1074#1080#1093' '#1085#1072#1082#1083#1072#1076#1085#1080#1093
        WordWrap = True
      end
      object ZRLabel237: TZRLabel
        Left = 28
        Top = 21
        Width = 74
        Height = 2
        Frame.Bottom = 1
        WordWrap = True
      end
      object ZRLabel238: TZRLabel
        Left = 38
        Top = 23
        Width = 57
        Height = 1
        Caption = '('#1087'i'#1076#1087#1080#1089' i '#1087#1088'i'#1079#1074#1080#1097#1077' '#1086#1089#1086#1073#1080', '#1103#1082#1072' '#1089#1082#1083#1072#1083#1072' '#1087#1086#1076#1072#1090#1082#1086#1074#1091' '#1085#1072#1082#1083#1072#1076#1085#1091')'
        WordWrap = True
      end
      object ZRLabel239: TZRLabel
        Left = 116
        Top = 20
        Width = 11
        Height = 3
        Alignment.X = zawCenter
        Alignment.Y = zahCenter
        Caption = #1052'. '#1055'.'
        WordWrap = True
      end
      object ZRLabel72: TZRLabel
        Left = 1
        Top = 27
        Width = 136
        Height = 1
        Caption = 
          #1086#1087#1088#1080#1073#1091#1090#1082#1091#1074#1072#1085#1085#1103' '#1090#1086#1074#1072#1088'i'#1074',   '#1087#1086#1087#1077#1088#1077#1076#1085#1100#1086' '#1086#1076#1077#1088#1078#1072#1085#1080#1093' '#1074' '#1086#1087#1083#1072#1090#1091' '#1087#1086#1089#1090#1072#1074#1082#1080 +
          ' , '#1076#1072#1090#1072' '#1087#1086#1087#1077#1088#1077#1076#1085#1100#1086#1075#1086' '#1086#1076#1077#1088#1078#1072#1085#1085#1103' '#1087#1086#1089#1083#1091#1075' '#1074' '#1086#1087#1083#1072#1090#1091' '#1087#1086#1089#1090#1072#1074#1082#1080'; '#1076#1083#1103' '
        WordWrap = True
      end
      object ZRLabel73: TZRLabel
        Left = 1
        Top = 26
        Width = 136
        Height = 1
        Caption = 
          '*- '#1076#1072#1090#1072' '#1086#1087#1083#1072#1090#1080' '#1089#1090#1072#1074#1080#1090#1100#1089#1103' '#1091' '#1088#1072#1079'i '#1087#1086#1087#1077#1088#1077#1076#1085#1100#1086'i '#1086#1087#1083#1072#1090#1080' '#1087#1086#1089#1090#1072#1074#1082#1080' , '#1085#1072 +
          ' '#1103#1082#1091' '#1074#1080#1087#1080#1089#1091#1077#1090#1100#1089#1103' '#1087#1086#1076#1072#1090#1082#1086#1074#1072' '#1085#1072#1082#1083#1072#1076#1085#1072' , '#1076#1083#1103' '#1073#1072#1088#1090#1077#1088#1085#1080#1093' '#1086#1087#1077#1088#1072#1094'i'#1081' - '#1076 +
          #1072#1090#1072
        WordWrap = True
      end
      object ZRLabel74: TZRLabel
        Left = 1
        Top = 28
        Width = 136
        Height = 1
        Caption = 
          #1086#1087#1077#1088#1072#1094'i'#1081' '#1079' '#1087#1086#1089#1090#1072#1074#1082#1080' '#1090#1086#1074#1072#1088'i'#1074' ('#1087#1086#1089#1083#1091#1075') '#1079#1072' '#1082#1072#1089#1086#1074#1080#1084' '#1084#1077#1090#1086#1076#1086#1084' '#1074'i'#1076#1087#1086#1074'i'#1076 +
          #1085#1086' '#1076#1086' '#1047#1072#1082#1086#1085#1091' '#1059#1082#1088#1072'i'#1085#1080' "'#1055#1088#1086' '#1087#1086#1076#1072#1090#1086#1082' '#1085#1072' '#1076#1086#1076#1072#1085#1091' '#1074#1072#1088#1090'i'#1089#1090#1100'" '
        WordWrap = True
      end
      object ZRLabel75: TZRLabel
        Left = 2
        Top = 29
        Width = 116
        Height = 1
        Caption = #1040#1082#1094#1080#1079#1085#1080#1081' '#1089#1073'i'#1088' '#1089#1087#1083#1072#1095#1077#1085#1086' '#1074#1080#1088#1086#1073#1085#1080#1082#1086#1084
        WordWrap = True
      end
    end
  end
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Tovar.NameTovar,Tovar.EdIzm,SUM(Rashod.Kol) Kol,Rashod.Pr' +
        'iceOut,'
      '       cast(PriceOut/1.2 as float) PriceWithOutNDS'
      'from Rashod,Tovar'
      'where (NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo)'
      'group by Tovar.NameTovar,Tovar.EdIzm,Rashod.PriceOut      '
      'union all'
      
        'select CONVERT(VarChar(50),Tara.NameTara) NameTovar,CONVERT(VarC' +
        'har(5),Tara.EdIzm) EdIzm,'
      
        '       RashodTara.Kol,RashodTara.Price PriceOut,cast(RashodTara.' +
        'Price/1.2 as float) PriceWithOutNDS'
      'from RashodTara,Tara,NaklR'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara =3) and'
      '      (NaklR.NaklNo=RashodTara.NaklNo) '
      'order by NameTovar'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 15
    Top = 124
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end>
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 30
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      Size = 5
    end
    object quRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.Rashod.PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.Rashod.Kol'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 3
    end
    object quRashodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
      DisplayFormat = '0.000000'
    end
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select DateNakl,Nom,Summa,SummaTara,SummaBreak,Transport,Buh,Nam' +
        'eLong,'
      
        '       Post.DogovorNo,Post.DateDogovor,Post.CodeNDS,Post.NoSvidN' +
        'DS,'
      '       Post.Address,Post.Phone,Post.DogovorName'
      'from NaklR left outer join Post on (Post.PostNo=NaklR.PostNo)'
      'where NaklNo=:NaklNo'
      ' '
      ' ')
    Left = 425
    Top = 92
    ParamData = <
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
    object quNaklRCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quNaklRNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 8
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 30
    end
    object quNaklRPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quNaklRTransport: TBCDField
      FieldName = 'Transport'
      Origin = 'BASE.NaklR.Transport'
      Precision = 18
      Size = 2
    end
    object quNaklRDogovorName: TStringField
      FieldName = 'DogovorName'
      Origin = 'BASE.Post.DogovorName'
      FixedChar = True
      Size = 50
    end
  end
  object quSelfPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NameLong,CodeNDS,NoSvidNDS,Address,Phone'
      'from Post'
      'where (PostNo=:PostNo)'
      ' '
      ' '
      ' '
      ' ')
    Left = 345
    Top = 100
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
    object quSelfPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quSelfPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 8
    end
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 30
    end
    object quSelfPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 12
    Top = 71
  end
  object quPostContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract'
      'from Contracts, NaklR'
      'where  Contracts.PostNo=NaklR.PostNo and'
      'NaklR.NaklNo=:NaklNo'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 29
    Top = 6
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
      Size = 10
    end
    object quPostContractsDateContract: TDateTimeField
      FieldName = 'DateContract'
      Origin = 'BASE.Contracts.DateContract'
    end
  end
  object quRashodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(VarChar(50),Tara.NameTara) NameTovar,CONVERT(VarC' +
        'har(5),'#39#39') EdIzm,'
      
        '       RashodTara.Kol,RashodTara.Price PriceOut,cast(RashodTara.' +
        'Price/1.2 as float) PriceWithOutNDS,'
      '       Tara.EdIzm'
      'from RashodTara,Tara,NaklR'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara <>3) and'
      '      (NaklR.NaklNo=RashodTara.NaklNo) '
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 249
    Top = 100
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaraNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodTaraEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTaraPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quRashodTaraPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
  end
end
