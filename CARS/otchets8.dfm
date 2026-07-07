object fmOtchet8: TfmOtchet8
  Left = 210
  Top = 140
  Width = 746
  Height = 448
  Caption = #1063#1077#1082' '#1085#1072' '#1089#1082#1083#1072#1076'  '#1080' '#1087#1088'.'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    738
    421)
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 16
    Top = 8
    Width = 713
    Height = 137
    Caption = #1063#1077#1082' '#1085#1072' '#1089#1082#1083#1072#1076
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = -8
    Top = 152
    Width = 721
    Height = 201
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = #1058#1088#1077#1073#1086#1074#1072#1085#1080#1077
    TabOrder = 1
    object zrReqHeader: TZReport
      Left = 8
      Top = 16
      Width = 140
      Height = 60
      DataSet = spRequirementHeader
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      Options.Font.Condensed = True
      Options.PaperType = zptContinuous
      Options.PreviewMode = zpmWholeReport
      Options.Scissors = False
      Minimized = True
      object zrvNom: TZRField
        Format.Width = 10
        DataField = 'Nom'
        DataSet = spRequirementHeader
      end
      object zrvDateNakl: TZRField
        Format.DisplayMask = 'dd.mm.yy'
        Format.Width = 18
        DataField = 'DateNakl'
        DataSet = spRequirementHeader
      end
      object zrvNameLong: TZRField
        Format.Width = 100
        DataField = 'NameLong'
        DataSet = spRequirementHeader
      end
      object zrvSumma: TZRField
        Format.FloatFormat = ffFixed
        Format.DisplayMask = '0.00'
        Format.Width = 19
        DataField = 'Summa'
        DataSet = spRequirementHeader
      end
      object zrvAddress: TZRField
        Format.Width = 250
        DataField = 'Address'
        DataSet = spRequirementHeader
      end
      object zrvPointName: TZRField
        Format.Width = 50
        DataField = 'PointName'
        DataSet = spRequirementHeader
      end
      object zrvTotal: TZRAggregator
        Format.FloatFormat = ffFixed
        Format.Digits = 2
        Format.Width = 19
        Variable = zrvSumma
      end
      object zrvSummaAll: TZRExpression
        Format.FloatFormat = ffFixed
        Format.Digits = 2
        OnGetValue = zrvSummaAllGetValue
      end
      object zrReqHeaderDetailHeader: TZRBand
        Left = 2
        Top = 11
        Width = 137
        Height = 1
        Stretch = False
        BandType = zbtDetailHeader
        object ZRLabel1: TZRLabel
          Left = 0
          Top = 0
          Width = 10
          Height = 1
          Caption = #8470
        end
        object ZRLabel2: TZRLabel
          Left = 10
          Top = 0
          Width = 10
          Height = 1
          Caption = #1044#1072#1090#1072
        end
        object ZRLabel3: TZRLabel
          Left = 20
          Top = 0
          Width = 30
          Height = 1
          Alignment.X = zawCenter
          Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        end
        object ZRLabel4: TZRLabel
          Left = 50
          Top = 0
          Width = 10
          Height = 1
          Alignment.X = zawRight
          Caption = #1057#1091#1084#1084#1072
        end
        object ZRLabel5: TZRLabel
          Left = 61
          Top = 0
          Width = 42
          Height = 1
          Alignment.X = zawCenter
          Caption = #1040#1076#1088#1077#1089
        end
        object ZRLabel6: TZRLabel
          Left = 104
          Top = 0
          Width = 10
          Height = 1
          Caption = #1047#1072#1082#1072#1079#1095#1080#1082
        end
      end
      object zrReqHeaderDetail: TZRBand
        Left = 2
        Top = 12
        Width = 137
        Height = 1
        Stretch = True
        BandType = zbtDetail
        object ZRLabel7: TZRLabel
          Left = 0
          Top = 0
          Width = 10
          Height = 1
          AutoSize = zasHeight
          Caption = 'ZRLabel7'
          Variable = zrvNom
          WordWrap = True
        end
        object ZRLabel8: TZRLabel
          Left = 10
          Top = 0
          Width = 10
          Height = 1
          AutoSize = zasHeight
          Caption = #1044#1072#1090#1072
          Variable = zrvDateNakl
          WordWrap = True
        end
        object ZRLabel9: TZRLabel
          Left = 20
          Top = 0
          Width = 30
          Height = 1
          AutoSize = zasHeight
          Caption = 'ZRLabel3'
          Variable = zrvNameLong
          WordWrap = True
        end
        object ZRLabel10: TZRLabel
          Left = 50
          Top = 0
          Width = 10
          Height = 1
          Alignment.X = zawRight
          AutoSize = zasHeight
          Caption = #1057#1091#1084#1084#1072
          Variable = zrvSumma
          WordWrap = True
        end
        object ZRLabel11: TZRLabel
          Left = 61
          Top = 0
          Width = 43
          Height = 1
          AutoSize = zasHeight
          Caption = #1040#1076#1088#1077#1089
          Variable = zrvAddress
          WordWrap = True
        end
        object ZRLabel12: TZRLabel
          Left = 104
          Top = 0
          Width = 10
          Height = 1
          AutoSize = zasHeight
          Caption = #1047#1072#1082#1072#1079#1095#1080#1082
          Variable = zrvPointName
          WordWrap = True
        end
      end
      object zrReqHeaderDetailFooter: TZRBand
        Left = 2
        Top = 13
        Width = 137
        Height = 1
        Stretch = False
        BandType = zbtDetailFooter
        object ZRLabel13: TZRLabel
          Left = 50
          Top = 0
          Width = 10
          Height = 1
          Alignment.X = zawRight
          Caption = #1057#1091#1084#1084#1072
          Variable = zrvSummaAll
        end
      end
    end
    object zrReqTovar: TZReport
      Left = 24
      Top = 120
      Width = 140
      Height = 60
      DataSet = spRequirementTovar2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      Options.Font.Condensed = True
      Options.PaperType = zptContinuous
      Options.PreviewMode = zpmWholeReport
      Options.Scissors = False
      Minimized = True
      object zrvPointName0: TZRField
        Format.Width = 50
        DataField = 'PointName'
        DataSet = spRequirementTovar2
      end
      object zrvSkladName: TZRField
        Format.Width = 20
        DataField = 'SkladName'
        DataSet = spRequirementTovar2
      end
      object zrvTovarNo: TZRField
        Format.Width = 10
        DataField = 'TovarNo'
        DataSet = spRequirementTovar2
      end
      object zrvNameTovar: TZRField
        Format.Width = 50
        DataField = 'NameTovar'
        DataSet = spRequirementTovar2
      end
      object zrvNameTara: TZRField
        Format.Width = 30
        DataField = 'NameTara'
        DataSet = spRequirementTovar2
      end
      object zrvCompanyName: TZRField
        Format.Width = 15
        DataField = 'CompanyName'
        DataSet = spRequirementTovar2
      end
      object zrvKol: TZRField
        Format.Width = 19
        DataField = 'Kol'
        DataSet = spRequirementTovar2
      end
      object zrvExpDate: TZRField
        Format.DisplayMask = 'dd.mm.yy'
        Format.Width = 18
        DataField = 'ExpDate'
        DataSet = spRequirementTovar2
      end
      object zrvSkaldPoint: TZRExpression
        OnGetValue = zrvSkaldPointGetValue
      end
      object zrvTotal0: TZRAggregator
        Format.Width = 19
        Variable = zrvKol
      end
      object zrvKolPerPak: TZRField
        Format.Width = 11
        DataField = 'KolPerPak'
        DataSet = spRequirementTovar2
      end
      object zrvKolPak: TZRExpression
        OnGetValue = zrvKolPakGetValue
      end
      object zrvNameTovarTara: TZRExpression
        OnGetValue = zrvNameTovarTaraGetValue
      end
      object zrvAllKolPak: TZRExpression
        Format.FloatFormat = ffFixed
        OnGetValue = zrvAllKolPakGetValue
      end
      object zrvBarCode: TZRField
        Format.Width = 30
        DataField = 'BarCode'
        DataSet = spRequirementTovar2
      end
      object zrvPlaceDisl: TZRField
        Format.Width = 30
        DataField = 'PlaceDisl'
        DataSet = spRequirementTovar2
      end
      object zrvAllWeight: TZRExpression
        Format.FloatFormat = ffFixed
        OnGetValue = zrvAllWeightGetValue
      end
      object zrvAllVolume: TZRExpression
        Format.DisplayMask = '0.00'
        OnGetValue = zrvAllVolumeGetValue
      end
      object zrReqTovarHeader: TZRBand
        Left = 2
        Top = 11
        Width = 137
        Height = 3
        Stretch = False
        BandType = zbtHeader
        object ZRLabel14: TZRLabel
          Left = 46
          Top = 2
          Width = 26
          Height = 1
          Alignment.X = zawCenter
          AutoSize = zasHeight
          Caption = #1058#1088#1077#1073#1086#1074#1072#1085#1080#1077' '#1085#1072' '#1087#1086#1075#1088#1091#1079#1082#1091
        end
        object ZRLDate: TZRLabel
          Left = 105
          Top = 0
          Width = 20
          Height = 1
          AutoSize = zasHeight
          Caption = 'ZRLDate'
        end
        object ZRLHodkaNo: TZRLabel
          Left = 0
          Top = 0
          Width = 7
          Height = 1
          Alignment.X = zawCenter
          Caption = 'ZRLHodkaNo'
        end
        object ZRLAuto: TZRLabel
          Left = 8
          Top = 0
          Width = 81
          Height = 1
          Caption = 'ZRLAuto'
        end
        object ZRLKolNaklHodka: TZRLabel
          Left = 0
          Top = 1
          Width = 39
          Height = 1
          Caption = 'ZRLKolNaklHodka'
        end
        object ZRLKolNakl: TZRLabel
          Left = 72
          Top = 2
          Width = 20
          Height = 1
          AutoSize = zasHeight
          Caption = 'ZRLKolNakl'
        end
      end
      object zrReqTovarColumnHeader: TZRBand
        Left = 2
        Top = 14
        Width = 137
        Height = 3
        Stretch = False
        BandType = zbtColumnHeader
        object ZRLabel38: TZRLabel
          Left = 0
          Top = 0
          Width = 6
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawCenter
          Caption = #1050#1086#1076
        end
        object ZRLabel37: TZRLabel
          Left = 6
          Top = 0
          Width = 12
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawCenter
          Caption = #1052#1077#1089#1090#1086
        end
        object ZRLabel39: TZRLabel
          Left = 18
          Top = 0
          Width = 51
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawCenter
          AutoSize = zasHeight
          Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        end
        object ZRLabel40: TZRLabel
          Left = 69
          Top = 0
          Width = 15
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawCenter
          Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        end
        object ZRLabel41: TZRLabel
          Left = 84
          Top = 0
          Width = 8
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawCenter
          Caption = #1050#1086#1083'-'#1074#1086
        end
        object ZRLabel42: TZRLabel
          Left = 92
          Top = 0
          Width = 10
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawCenter
          Caption = #1059#1087#1072#1082#1086#1074#1086#1082
        end
        object ZRLabel43: TZRLabel
          Left = 102
          Top = 0
          Width = 15
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawCenter
          Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
        end
        object ZRLabel44: TZRLabel
          Left = 117
          Top = 0
          Width = 9
          Height = 3
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          Alignment.X = zawRight
          Caption = #1043#1086#1076#1077#1085' '#1076#1086
        end
      end
      object zrReqTovarDetail: TZRBand
        Left = 2
        Top = 17
        Width = 137
        Height = 1
        Stretch = True
        BandType = zbtDetail
        object ZRLabel23: TZRLabel
          Left = 0
          Top = 0
          Width = 6
          Height = 2
          Frame.Right = 1
          Caption = #1050#1086#1076
          Variable = zrvTovarNo
          WordWrap = True
        end
        object ZRLabel24: TZRLabel
          Left = 18
          Top = 0
          Width = 51
          Height = 1
          Frame.Right = 1
          AutoSize = zasHeight
          Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
          Variable = zrvNameTovarTara
          WordWrap = True
        end
        object ZRLabel25: TZRLabel
          Left = 69
          Top = 0
          Width = 15
          Height = 1
          Frame.Right = 1
          Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
          Variable = zrvCompanyName
        end
        object ZRLabel26: TZRLabel
          Left = 84
          Top = 0
          Width = 8
          Height = 1
          Frame.Right = 1
          FontStyles = [zfsBold]
          Alignment.X = zawRight
          Caption = #1050#1086#1083'-'#1074#1086
          Variable = zrvKol
          WordWrap = True
        end
        object ZRLabel27: TZRLabel
          Left = 92
          Top = 0
          Width = 10
          Height = 1
          Frame.Right = 1
          Alignment.X = zawRight
          Caption = #1059#1087#1072#1082#1086#1074#1086#1082
          Variable = zrvKolPak
          WordWrap = True
        end
        object ZRLabel28: TZRLabel
          Left = 117
          Top = 0
          Width = 9
          Height = 1
          Caption = #1043#1086#1076#1077#1085' '#1076#1086
          Variable = zrvExpDate
          WordWrap = True
        end
        object ZRLabel21: TZRLabel
          Left = 6
          Top = 0
          Width = 12
          Height = 1
          Frame.Right = 1
          FontStyles = [zfsBold]
          Alignment.X = zawCenter
          Caption = #1050#1086#1076
          Variable = zrvPlaceDisl
          WordWrap = True
        end
        object ZRLabel36: TZRLabel
          Left = 102
          Top = 0
          Width = 15
          Height = 1
          Frame.Right = 1
          Alignment.X = zawRight
          Caption = #1050#1086#1083'-'#1074#1086
          Variable = zrvBarCode
          WordWrap = True
        end
      end
      object zrReqTovarFooter: TZRBand
        Left = 2
        Top = 18
        Width = 137
        Height = 5
        Stretch = False
        BandType = zbtFooter
        object ZRLabel29: TZRLabel
          Left = 98
          Top = 2
          Width = 13
          Height = 3
          Frame.Left = 1
          Frame.Top = 1
          Frame.Right = 1
          Frame.Bottom = 1
          FontStyles = [zfsBold]
          Alignment.X = zawCenter
          Caption = 'ZRLabel29'
          Variable = zrvAllKolPak
        end
        object ZRLAllWeight: TZRLabel
          Left = 74
          Top = 2
          Width = 12
          Height = 1
          Alignment.X = zawRight
          Caption = 'ZRLAllWeight'
          Variable = zrvAllWeight
        end
        object ZRLAllVolume: TZRLabel
          Left = 74
          Top = 4
          Width = 12
          Height = 1
          Alignment.X = zawRight
          Caption = 'ZRLAllVolume'
          Variable = zrvAllVolume
        end
        object ZRLabel15: TZRLabel
          Left = 87
          Top = 2
          Width = 5
          Height = 1
          AutoSize = zasHeight
          Caption = #1082#1075
        end
        object ZRLabel16: TZRLabel
          Left = 87
          Top = 4
          Width = 5
          Height = 1
          AutoSize = zasHeight
          Caption = #1084' '#1082#1091#1073'.'
        end
        object ZRLabel17: TZRLabel
          Left = 0
          Top = 0
          Width = 126
          Height = 1
          Frame.Top = 1
          Alignment.X = zawCenter
          AutoSize = zasHeight
        end
      end
    end
    object zrReqTara: TZReport
      Left = 56
      Top = 32
      Width = 140
      Height = 60
      DataSet = spRequirementTara
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      Options.Font.Condensed = True
      Options.PaperType = zptContinuous
      Options.PreviewMode = zpmWholeReport
      Options.Scissors = False
      Minimized = True
      object zrvKol0: TZRField
        Format.Width = 33
        DataField = 'Kol'
        DataSet = spRequirementTara
      end
      object zrvPrice: TZRField
        Format.FloatFormat = ffFixed
        Format.Digits = 2
        Format.Width = 19
        DataField = 'Price'
        DataSet = spRequirementTara
      end
      object zrvNameTara0: TZRField
        Format.Width = 30
        DataField = 'NameTara'
        DataSet = spRequirementTara
      end
      object zrReqTaraHeader: TZRBand
        Left = 2
        Top = 11
        Width = 137
        Height = 2
        Stretch = False
        BandType = zbtHeader
        object ZRLabel30: TZRLabel
          Left = 2
          Top = 1
          Width = 27
          Height = 1
          Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1072#1088#1099
        end
        object ZRLabel31: TZRLabel
          Left = 29
          Top = 1
          Width = 8
          Height = 1
          Alignment.X = zawRight
          Caption = #1050#1086#1083'-'#1074#1086
        end
        object ZRLabel32: TZRLabel
          Left = 37
          Top = 1
          Width = 8
          Height = 1
          Alignment.X = zawRight
          Caption = #1062#1077#1085#1072
        end
      end
      object zrReqTaraDetail: TZRBand
        Left = 2
        Top = 13
        Width = 137
        Height = 1
        Stretch = True
        BandType = zbtDetail
        object ZRLabel33: TZRLabel
          Left = 2
          Top = 0
          Width = 27
          Height = 1
          AutoSize = zasHeight
          Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1090#1072#1088#1099
          Variable = zrvNameTara0
          WordWrap = True
        end
        object ZRLabel34: TZRLabel
          Left = 29
          Top = 0
          Width = 8
          Height = 1
          Alignment.X = zawRight
          AutoSize = zasHeight
          Caption = #1050#1086#1083'-'#1074#1086
          Variable = zrvKol0
        end
        object ZRLabel35: TZRLabel
          Left = 37
          Top = 0
          Width = 8
          Height = 1
          Alignment.X = zawRight
          AutoSize = zasHeight
          Caption = #1062#1077#1085#1072
          Variable = zrvPrice
        end
      end
    end
  end
  object quNaklR1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.DateNakl,NaklR.Buh,NaklR.Summa,'
      
        '       Post.NameLong,Service.ServiceName,AddressPost.Address,Nak' +
        'lR.SummaDolg,'
      '       NaklR.SummaTara,NaklR.AddTaraAuto, NaklR.PointNo '
      'from NaklR join Post on ((Post.PostNo=NaklR.PostNo)'
      '                     and (Post.PointNo=NaklR.PointNo))'
      
        '           join AddressPost on ((AddressPost.AddressNo=NaklR.Add' +
        'ressNo)'
      
        '                            and (AddressPost.PostNo=NaklR.PostNo' +
        ')'
      
        '                            and  (AddressPost.PointNo=NaklR.Poin' +
        'tNo))'
      
        '           left outer join Service on ((Service.ServiceNo=NaklR.' +
        'ServiceNo)'
      
        '                            and (Service.ServiceNo=NaklR.Service' +
        'No))'
      'where NaklR.NaklNo=:NaklNo and'
      '      NaklR.PointNo = :PointNo ')
    Left = 104
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PointNo'
        ParamType = ptInput
      end>
    object quNaklR1Nom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklR1DateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklR1NameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 40
    end
    object quNaklR1ServiceName: TStringField
      FieldName = 'ServiceName'
      FixedChar = True
      Size = 15
    end
    object quNaklR1Buh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklR1Summa: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklR1Address: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklR1SummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklR1SummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklR1AddTaraAuto: TBooleanField
      FieldName = 'AddTaraAuto'
    end
    object quNaklR1PointNo: TSmallintField
      FieldName = 'PointNo'
    end
  end
  object quRashod1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select SUM(Rashod.Kol) Kol,Rashod.PriceOut,NameTovar,VidName,EdI' +
        'zm,'
      
        '       Company.CompanyName,KolPerPak,Rashod.TovarNo, Tara.NameTa' +
        'ra,'
      
        '       Rashod.SkladNo,Sklads.SkladName,Tovar.BarCode, Tovar.Weig' +
        'ht'
      
        'from Rashod, Sklads,Tovar left outer join VidTov on ((VidTov.Vid' +
        'No=Tovar.VidNo)'
      
        '                                                and (VidTov.Poin' +
        'tNo = Tovar.PointNo))'
      
        '                         left outer join Company on ((Company.Co' +
        'mpanyNo=Tovar.CompanyNo)'
      
        '                                                and (Company.Poi' +
        'ntNo = Tovar.PointNo)),'
      
        '                  InfoParty left outer join Tara on ((Tara.TaraN' +
        'o=InfoParty.TaraNo)'
      
        '                                                and (Tara.PointN' +
        'o = InfoParty.PointNo))'
      'where (NaklNo=:NaklNo)                   and'
      '      (Rashod.PointNo=:PointNo)          and'
      '      (InfoParty.PartyNo=Rashod.PartyNo) and'
      '      (InfoParty.PointNo=Rashod.PointNo) and'
      '      (InfoParty.TovarNo=Rashod.TovarNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo)     and'
      '      (Tovar.PointNo=Rashod.PointNo)     and'
      '      (Sklads.SkladNo=Rashod.SkladNo)    and'
      '      (Sklads.PointNo=Rashod.PointNo)'
      'group by Rashod.PriceOut,NameTovar,VidName,EdIzm,'
      '       Company.CompanyName,KolPerPak,Rashod.TovarNo,'
      
        '       Rashod.SkladNo,Sklads.SkladName,Tovar.BarCode, Tovar.Weig' +
        'ht,NameTara'
      
        'order by Rashod.SkladNo,VidName,Company.CompanyName,NameTovar,Na' +
        'meTara'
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
    Left = 12
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PointNo'
        ParamType = ptUnknown
      end>
    object quRashod1NameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object quRashod1EdIzm: TStringField
      FieldName = 'EdIzm'
      Size = 5
    end
    object quRashod1IsTara: TBooleanField
      FieldKind = fkCalculated
      FieldName = 'IsTara'
      Calculated = True
    end
    object quRashod1VidName: TStringField
      FieldName = 'VidName'
      Size = 30
    end
    object quRashod1CompanyName: TStringField
      FieldName = 'CompanyName'
    end
    object quRashod1Kol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashod1PriceOut: TBCDField
      FieldName = 'PriceOut'
      DisplayFormat = '0.00####'
      Precision = 18
      Size = 6
    end
    object quRashod1TovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quRashod1SkladNo: TSmallintField
      FieldName = 'SkladNo'
    end
    object quRashod1SkladName: TStringField
      FieldName = 'SkladName'
      FixedChar = True
    end
    object quRashod1KolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quRashod1BarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quRashod1Weight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object quRashod1NameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object quRashodTara1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Kol,Price,NameTara, 1 GR'
      'FROM'
      
        '(select RashodTara.Kol, CONVERT(NUMERIC(18,2),RashodTara.Price) ' +
        'Price,Tara.NameTara'
      'from RashodTara,Tara'
      'where (NaklNo=:NaklNo)                   and'
      '      (RashodTara.PointNo = :PointNo)    and'
      '      (Tara.TaraNo=RashodTara.TaraNo)    and'
      '      (Tara.PointNo=RashodTara.PointNo)'
      'UNION ALL'
      
        'SELECT RashodTara.Kol Kol,  CONVERT(NUMERIC(18,2),RashodTara.Pri' +
        'ce) Price,Tara.NameTara'
      'FROM RashodTara, Tara, DocToDoc'
      'WHERE DocToDoc.DocMNo=:NaklNo              AND'
      '      DocToDoc.PointNo=RashodTara.PointNo  AND'
      '      DocToDoc.TipDocMNo = 2               AND'
      '      DocToDoc.TipDocDNo = 2               AND'
      '      RashodTara.PointNo = :PointNo        AND'
      '      RashodTara.NaklNo=DocToDoc.DocDNo    AND'
      '      RashodTara.TaraNo=Tara.TaraNo        AND'
      '      RashodTara.PointNo=Tara.PointNo'
      'GROUP BY Tara.NameTara , RashodTara.Kol, RashodTara.Price'
      ') as ddd'
      'order by NameTara'
      ''
      ''
      '')
    Left = 184
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PointNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PointNo'
        ParamType = ptInput
      end>
    object quRashodTara1Kol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quRashodTara1Price: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 2
    end
    object quRashodTara1NameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTara1GR: TIntegerField
      FieldName = 'GR'
    end
  end
  object frxReportCheck: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38579.507701053200000000
    ReportOptions.LastChange = 42528.716474687500000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportCheckGetValue
    Left = 336
    Top = 48
    Datasets = <
      item
        DataSet = frDBdsRashod
        DataSetName = 'frDBdsRashodCheck'
      end
      item
        DataSet = frDBdsRashodTara
        DataSetName = 'frDBdsRashodTaraCheck'
      end
      item
        DataSet = frxDBquNaklR
        DataSetName = 'frxDBquNaklRCheck'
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
        Height = 154.960730000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo2: TfrxMemoView
          Left = 15.118120000000000000
          Top = 56.692949999999990000
          Width = 56.692950000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -29
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Stars]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 75.590600000000000000
          Top = 60.472480000000000000
          Width = 105.826840000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#167#1056#181#1056#1108' '#1056#1029#1056#176' '#1057#1027#1056#1108#1056#187#1056#176#1056#1169' '#1074#8222#8211' ')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 181.417440000000000000
          Top = 60.472480000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[Nom]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 234.330860000000000000
          Top = 60.472480000000000000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 260.787570000000000000
          Top = 60.472480000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[DateNakl]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 75.590600000000000000
          Top = 86.929190000000000000
          Width = 98.267780000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#187#1057#1107#1057#8225#1056#176#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 177.637910000000000000
          Top = 86.929190000000000000
          Width = 532.913730000000000000
          Height = 34.015770000000000000
          StretchMode = smActualHeight
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[NameLong]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 75.590600000000000000
          Top = 120.944960000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1106#1056#1169#1057#1026#1056#181#1057#1027)
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Width = 151.181200000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[CurrentDateTime]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 608.504330000000000000
          Top = 56.692949999999990000
          Width = 147.401670000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[ServiceName]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 177.637910000000000000
          Top = 120.944960000000000000
          Width = 578.268090000000000000
          Height = 34.015770000000010000
          StretchMode = smActualHeight
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[Address]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 71.811070000000000000
          Top = 37.795300000000000000
          Width = 139.842610000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1169#1057#1026#1056#176#1056#183#1056#1169#1056#181#1056#187#1056#181#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 211.653680000000000000
          Top = 37.795300000000000000
          Width = 166.299320000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[PointName]')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 355.275820000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1106#1056#1030#1057#8218#1056#1109':')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 415.748300000000000000
          Width = 226.771800000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[CarName]')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 355.275820000000000000
          Top = 18.897650000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1112#1056#176#1057#1026#1057#8364#1057#1026#1057#1107#1057#8218' '#1074#8222#8211' ')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 442.205010000000000000
          Top = 18.897650000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[HodkaNom]')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 498.897960000000000000
          Top = 18.897650000000000000
          Width = 26.456710000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            #1056#1109#1057#8218)
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 532.913730000000000000
          Top = 18.897650000000000000
          Width = 132.283550000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[DateHodka]')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 672.756340000000000000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1074#8222#8211' [OrderNo]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 275.905690000000000000
        Width = 755.906000000000000000
        DataSet = frDBdsRashod
        DataSetName = 'frDBdsRashodCheck'
        RowCount = 0
        Stretched = True
        object Memo24: TfrxMemoView
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[LINE#]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 34.015770000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodCheck."TovarNo"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 79.370130000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'PlaceDisl'
          DataSet = frDBdsRashod
          DataSetName = 'frDBdsRashodCheck'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBdsRashodCheck."PlaceDisl"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 151.181200000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[TovarTara]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 404.409710000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashodCheck."CompanyName"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo29: TfrxMemoView
          Left = 487.559370000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodCheck."Kol"] ')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 608.504330000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBdsRashodCheck."BarCode"]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 548.031850000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[KolPak]')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 702.992580000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frDBdsRashod
          DataSetName = 'frDBdsRashodCheck'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = 'dd.mm.yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          HideZeros = True
          Memo.UTF8 = (
            '[frDBdsRashodCheck."ExpDate"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        Height = 22.677180000000000000
        Top = 578.268090000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Left = 642.419312530000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 196.535560000000000000
        Width = 755.906000000000000000
        object Memo13: TfrxMemoView
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211)
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 34.015770000000000000
          Width = 45.354360000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 79.370130000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#8218#1056#1109)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 151.181200000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1057#8218#1056#1109#1056#1030#1056#176#1057#1026#1056#176'/'#1057#8218#1056#176#1057#1026#1057#8249)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 404.409710000000000000
          Width = 83.149660000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183'-'#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 487.559370000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8226#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 608.504330000000000000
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
            #1056#1025#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 548.031850000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1032#1056#1111#1056#176#1056#1108#1056#1109#1056#1030#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo62: TfrxMemoView
          Left = 702.992580000000000000
          Width = 52.913420000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#8220#1056#1109#1056#1169#1056#181#1056#1029' '#1056#1169#1056#1109)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 200.315090000000000000
        Top = 355.275820000000000000
        Width = 755.906000000000000000
        object Memo42: TfrxMemoView
          Left = 309.921460000000000000
          Top = 15.118119999999980000
          Width = 162.519790000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109' '#1056#181#1056#1169#1056#1105#1056#1029#1056#1105#1057#8224)
        end
        object Memo43: TfrxMemoView
          Left = 476.220780000000000000
          Top = 15.118119999999980000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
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
            '[SUM(<frDBdsRashodCheck."Kol">,MasterData1)]')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 582.047620000000000000
          Top = 26.456709999999990000
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1056#181#1057#1027)
        end
        object Memo45: TfrxMemoView
          Left = 627.401980000000000000
          Top = 26.456709999999990000
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[AllWeight]')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          Left = 377.953000000000000000
          Top = 41.574830000000020000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#1112#1056#176)
        end
        object Memo47: TfrxMemoView
          Left = 476.220780000000000000
          Top = 41.574830000000020000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[Summa]')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          Left = 377.953000000000000000
          Top = 64.252009999999990000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          HAlign = haRight
          Memo.UTF8 = (
            #1056#1113' '#1056#1109#1056#1111#1056#187#1056#176#1057#8218#1056#181)
        end
        object Memo49: TfrxMemoView
          Left = 476.220780000000000000
          Top = 64.252009999999990000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[SummaDolg]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 619.842920000000000000
          Top = 52.913419999999970000
          Width = 60.472480000000000000
          Height = 41.574830000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[AllKolPak]')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 26.456710000000000000
          Top = 125.826840000000000000
          Width = 249.448980000000000000
          Height = 22.677180000000000000
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1057#1026#1056#181#1057#8364#1056#1105#1056#187' ___________________')
        end
        object Memo52: TfrxMemoView
          Left = 385.512060000000000000
          Top = 125.826840000000000000
          Width = 287.244280000000000000
          Height = 22.677180000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1029#1057#1039#1056#187' '#1056#1108' '#1056#1169#1056#1109#1057#1027#1057#8218#1056#176#1056#1030#1056#1108#1056#181' ___________________')
        end
        object Memo53: TfrxMemoView
          Left = 26.456710000000000000
          Top = 167.401670000000000000
          Width = 253.228510000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1038#1056#1169#1056#176#1056#187' ___________________')
        end
        object Memo54: TfrxMemoView
          Left = 385.512060000000000000
          Top = 167.401670000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1105#1056#1029#1057#1039#1056#187' ___________________')
        end
      end
    end
    object Page2: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      PrintOnPreviousPage = True
      object GroupHeader2: TfrxGroupHeader
        Height = 49.133890000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        Condition = 'frDBdsRashodTaraCheck."GR"'
        object Memo55: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000000000
          Width = 680.315400000000000000
          Height = 18.897650000000000000
          DataSet = frxDBquNaklR
          DataSetName = 'frxDBquNaklRCheck'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            '[NameLong]')
          ParentFont = False
        end
        object Memo56: TfrxMemoView
          Left = 3.779530000000000000
          Top = 30.236240000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
        end
        object Memo57: TfrxMemoView
          Left = 249.448980000000000000
          Top = 30.236240000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
        end
        object Memo58: TfrxMemoView
          Left = 377.953000000000000000
          Top = 30.236240000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#166#1056#181#1056#1029#1056#176)
        end
      end
      object MasterData2: TfrxMasterData
        Height = 18.897650000000000000
        Top = 90.708720000000000000
        Width = 718.110700000000000000
        DataSet = frDBdsRashodTara
        DataSetName = 'frDBdsRashodTaraCheck'
        RowCount = 0
        object Memo59: TfrxMemoView
          Left = 3.779530000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRashodTaraCheck."NameTara"]')
        end
        object Memo60: TfrxMemoView
          Left = 249.448980000000000000
          Width = 128.504020000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodTaraCheck."Kol"]')
        end
        object Memo61: TfrxMemoView
          Left = 377.953000000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRashodTaraCheck."Price"]')
        end
      end
    end
  end
  object frDBdsRashod: TfrxDBDataset
    UserName = 'frDBdsRashodCheck'
    CloseDataSource = False
    FieldAliases.Strings = (
      'Kol=Kol'
      'PriceOut=PriceOut'
      'NameTovar=NameTovar'
      'VidName=VidName'
      'EdIzm=EdIzm'
      'CompanyName=CompanyName'
      'KolPerPak=KolPerPak'
      'TovarNo=TovarNo'
      'NameTara=NameTara'
      'SkladNo=SkladNo'
      'SkladName=SkladName'
      'BarCode=BarCode'
      'Weight=Weight'
      'ExpDate=ExpDate'
      'PlaceDisl=PlaceDisl')
    DataSet = quRashod
    Left = 408
    Top = 24
  end
  object frDBdsRashodTara: TfrxDBDataset
    UserName = 'frDBdsRashodTaraCheck'
    CloseDataSource = False
    DataSet = quRashodTara
    Left = 168
    Top = 80
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 56
    Top = 88
  end
  object dsRashodTara: TDataSource
    DataSet = quRashodTara
    Left = 256
    Top = 80
  end
  object frxDBquNaklR: TfrxDBDataset
    UserName = 'frxDBquNaklRCheck'
    CloseDataSource = False
    DataSet = quNaklR
    Left = 472
    Top = 72
  end
  object frxDotMatrixExport1: TfrxDotMatrixExport
    UseFileCache = True
    ShowProgress = True
    EscModel = 0
    GraphicFrames = False
    SaveToFile = False
    UseIniSettings = True
    Left = 488
    Top = 16
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select SUM(Rashod.Kol) Kol,Rashod.PriceOut,NameTovar,VidName,Tov' +
        'ar.EdIzm,'
      
        '       Company.CompanyName,KolPerPak,Rashod.TovarNo, Tara.NameTa' +
        'ra,'
      '       Tovar.BarCode, Tovar.Weight, InfoParty.ExpDate,'
      
        '       ISNULL(%DataBaseName.dbo.GetPlaceDisl(Rashod.TovarNo),'#39#39')' +
        ' PlaceDisl'
      
        'from %DataBaseName.dbo.Rashod Rashod, %DataBaseName.dbo.Sklads S' +
        'klads,'
      
        '     %DataBaseName.dbo.Tovar Tovar left outer join %DataBaseName' +
        '.dbo.VidTov VidTov'
      
        '                                          on (VidTov.VidNo=Tovar' +
        '.VidNo)'
      
        '                             left outer join %DataBaseName.dbo.C' +
        'ompany Company'
      
        '                                          on (Company.CompanyNo=' +
        'Tovar.CompanyNo),'
      
        '     %DataBaseName.dbo.InfoParty InfoParty left outer join %Data' +
        'BaseName.dbo.Tara Tara'
      
        '                                          on (Tara.TaraNo=InfoPa' +
        'rty.TaraNo)'
      'where (Rashod.NaklNo=:NaklNo)               and'
      '      (InfoParty.PartyNo=Rashod.PartyNo) and'
      '      (InfoParty.TovarNo=Rashod.TovarNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo)     and'
      '      (Sklads.SkladNo=Rashod.SkladNo)'
      'group by Rashod.PriceOut,NameTovar,VidName, InfoParty.ExpDate,'
      '       Company.CompanyName,KolPerPak,Rashod.TovarNo,Tovar.EdIzm,'
      '       Tovar.BarCode, Tovar.Weight,NameTara'
      'order by PlaceDisl,Company.CompanyName,NameTovar,NameTara')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'bir_kh'
      end>
    Left = 64
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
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
    object quRashodNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodBarCode: TStringField
      FieldName = 'BarCode'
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
    end
    object quRashodPlaceDisl: TStringField
      FieldName = 'PlaceDisl'
      FixedChar = True
      Size = 30
    end
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.Nom,NaklR.DateNakl,NaklR.Buh,NaklR.Summa,'
      
        '       Post.NameLong,Service.ServiceName,AddressPost.Address,Nak' +
        'lR.SummaDolg,'
      '       NaklR.SummaTara,NaklR.AddTaraAuto'
      'from   %DataBaseName.dbo.NaklR NaklR'
      '       join %DataBaseName.dbo.Post Post'
      '                          on (Post.PostNo=NaklR.PostNo)'
      '       join %DataBaseName.dbo.AddressPost AddressPost'
      
        '                          on ((AddressPost.AddressNo=NaklR.Addre' +
        'ssNo)'
      '                          and (AddressPost.PostNo=NaklR.PostNo))'
      '       left outer join %DataBaseName.dbo.Service Service'
      '                          on (Service.ServiceNo=NaklR.ServiceNo)'
      'where NaklR.NaklNo=:NaklNo')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'NSLtd'
      end>
    Left = 144
    Top = 8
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
    object quNaklRSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaTara: TBCDField
      FieldName = 'SummaTara'
      Precision = 18
      Size = 2
    end
    object quNaklRAddTaraAuto: TBooleanField
      FieldName = 'AddTaraAuto'
    end
  end
  object quRashodTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(Kol) Kol,Price,NameTara, 1 GR'
      'FROM'
      
        '(select RashodTara.Kol, CONVERT(NUMERIC(18,2),RashodTara.Price) ' +
        'Price,Tara.NameTara'
      
        'from %DataBaseName.dbo.RashodTara RashodTara,%DataBaseName.dbo.T' +
        'ara Tara'
      'where  (RashodTara.NaklNo=:NaklNo)                  AND'
      '      (Tara.TaraNo=RashodTara.TaraNo)'
      'UNION ALL'
      
        'SELECT SUM(RashodTara.Kol) Kol,  CONVERT(NUMERIC(18,2),RashodTar' +
        'a.Price) Price,Tara.NameTara'
      
        'FROM %DataBaseName.dbo.RashodTara RashodTara, %DataBaseName.dbo.' +
        'Tara Tara,'
      '     %DataBaseName.dbo.DocToDoc DocToDoc'
      'WHERE DocToDoc.DocMNo=:NaklNo              AND'
      '      DocToDoc.DocDNo<>:NaklNo             AND'
      '      DocToDoc.TipDocMNo = 2               AND'
      '      DocToDoc.TipDocDNo = 2               AND'
      '      RashodTara.NaklNo=DocToDoc.DocDNo    AND'
      '      RashodTara.TaraNo=Tara.TaraNo'
      'GROUP BY Tara.NameTara,  RashodTara.Price'
      ') as ddd'
      'group by Price,NameTara'
      'order by NameTara'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBaseName'
        ParamType = ptInput
        Value = 'NSltd'
      end>
    Left = 248
    Top = 24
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
      Precision = 21
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 2
    end
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTaraGR: TIntegerField
      FieldName = 'GR'
    end
  end
  object quWork: TRxQuery
    DatabaseName = 'Base'
    Macros = <>
    Left = 560
    Top = 80
  end
  object spRequirementHeader: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.RequirementHeader'
    Left = 224
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@PointAndNakl'
        ParamType = ptInput
      end>
    object spRequirementHeaderPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spRequirementHeaderPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spRequirementHeaderNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spRequirementHeaderNom: TIntegerField
      FieldName = 'Nom'
    end
    object spRequirementHeaderDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spRequirementHeaderSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object spRequirementHeaderNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object spRequirementHeaderAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 250
    end
  end
  object spRequirementTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.RequirementTovar'
    Left = 328
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@PointAndNakl'
        ParamType = ptInput
      end>
    object spRequirementTovarPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spRequirementTovarPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spRequirementTovarSkladNo: TSmallintField
      FieldName = 'SkladNo'
    end
    object spRequirementTovarSkladName: TStringField
      FieldName = 'SkladName'
      FixedChar = True
    end
    object spRequirementTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spRequirementTovarKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 2
    end
    object spRequirementTovarPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 2
    end
    object spRequirementTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spRequirementTovarNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spRequirementTovarVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object spRequirementTovarEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object spRequirementTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spRequirementTovarKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object spRequirementTovarBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object spRequirementTovarWeight: TBCDField
      FieldName = 'Weight'
      Precision = 18
      Size = 3
    end
    object spRequirementTovarExpDate: TDateTimeField
      FieldName = 'ExpDate'
    end
  end
  object spRequirementTara: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.RequirementTara'
    Left = 448
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@PointAndNakl1'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@PointAndNakl2'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@PointAndNakl3'
        ParamType = ptInput
      end>
    object spRequirementTaraKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 2
    end
    object spRequirementTaraPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 2
    end
    object spRequirementTaraNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spRequirementTaraGR: TIntegerField
      FieldName = 'GR'
    end
  end
  object frxDBDSRequirementTara: TfrxDBDataset
    UserName = 'frDBdsRequirementTara'
    CloseDataSource = False
    DataSet = spRequirementTara
    Left = 440
    Top = 264
  end
  object frxDBDSRequirementTovar: TfrxDBDataset
    UserName = 'frDBdsRequirementTovar'
    CloseDataSource = False
    DataSet = spRequirementTovar
    Left = 360
    Top = 160
  end
  object frxDBDSRequirementHeader: TfrxDBDataset
    UserName = 'frDBdsRequirementHeader'
    CloseDataSource = False
    DataSet = spRequirementHeader
    Left = 224
    Top = 160
  end
  object frxReportRequirement: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    EngineOptions.PrintIfEmpty = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38579.507701053200000000
    ReportOptions.LastChange = 39343.471080509300000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportRequirementGetValue
    Left = 656
    Top = 160
    Datasets = <
      item
        DataSet = frxDBDSRequirementTovar
        DataSetName = 'frDBdsRequirementTovar'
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
      PrintOnPreviousPage = True
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        DataSet = frxDBDSRequirementTovar
        DataSetName = 'frDBdsRequirementTovar'
        RowCount = 0
        Stretched = True
        object Memo25: TfrxMemoView
          Width = 68.031540000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'TovarNo'
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRequirementTovar."TovarNo"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 86.929190000000000000
          Width = 291.023810000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[TovarTara]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 377.953000000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          DataField = 'CompanyName'
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8 = (
            '[frDBdsRequirementTovar."CompanyName"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo29: TfrxMemoView
          Left = 487.559370000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'Kol'
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBdsRequirementTovar."Kol"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 608.504330000000000000
          Width = 94.488250000000000000
          Height = 11.338590000000000000
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
        end
        object Memo32: TfrxMemoView
          Left = 548.031850000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            '[KolPak]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 49.133890000000000000
        Top = 154.960730000000000000
        Width = 718.110700000000000000
        Condition = 
          '<frDBdsRequirementTovar."PointNo">* 100 +<frDBdsRequirementTovar' +
          '."SkladNo">'
        Stretched = True
        object Memo33: TfrxMemoView
          Left = 3.779530000000000000
          Top = 11.338590000000010000
          Width = 702.992580000000000000
          Height = 18.897650000000000000
          DataSet = frDBdsRashod
          DataSetName = 'frDBdsRashodCheck'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            
              '[frDBdsRequirementTovar."SkladName"] ---[frDBdsRequirementTovar.' +
              '"PointName"]')
          ParentFont = False
        end
        object Line1: TfrxLineView
          Top = 18.897650000000000000
          Width = 287.244280000000000000
          Frame.Style = fsDashDotDot
          Frame.Typ = [ftTop]
        end
        object Line2: TfrxLineView
          Left = 427.086890000000000000
          Top = 18.897650000000000000
          Width = 294.803340000000000000
          Frame.Style = fsDashDotDot
          Frame.Typ = [ftTop]
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 26.456709999999990000
          Width = 706.772110000000000000
          Height = 18.897650000000000000
          StretchMode = smActualHeight
          Memo.UTF8 = (
            '[NaklNoms]')
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 148.504020000000000000
        Top = 306.141930000000000000
        Width = 718.110700000000000000
        object Memo51: TfrxMemoView
          Left = 548.031850000000000000
          Top = 3.779530000000022000
          Width = 60.472480000000000000
          Height = 41.574830000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0F'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[AllKolPak]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Top = 71.811069999999970000
          Width = 374.173470000000000000
          Height = 71.811070000000000000
          Memo.UTF8 = (
            #1056#1038#1056#1109#1056#177#1057#1026#1056#176#1056#187' _____________ _________________________'
            '            _____________ _________________________'
            '            _____________ _________________________')
        end
        object Memo3: TfrxMemoView
          Left = 385.512060000000000000
          Top = 68.031540000000010000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1057#8218#1057#1026#1056#1109#1056#187#1056#187#1056#181#1057#1026'  __________  ____________________')
        end
      end
      object ReportTitle1: TfrxReportTitle
        Height = 75.590600000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo11: TfrxMemoView
          Left = 540.472790000000000000
          Top = 3.779530000000001000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[CurrentDateTime]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Top = 52.913420000000000000
          Width = 86.929190000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 90.708720000000000000
          Top = 52.913420000000000000
          Width = 287.244280000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 377.953000000000000000
          Top = 52.913420000000000000
          Width = 113.385900000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 491.338900000000000000
          Top = 52.913420000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 612.283860000000000000
          Top = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 551.811380000000000000
          Top = 52.913420000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1032#1056#1111#1056#176#1056#1108#1056#1109#1056#1030#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Top = 18.897650000000000000
          Width = 729.449290000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1118#1057#1026#1056#181#1056#177#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1056#1029#1056#176' '#1056#1111#1056#1109#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1057#1107' ([PointName])')
          ParentFont = False
        end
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
    Options.Scissors = False
    PageWidth = 140
    PageHeight = 60
    OnAddReports = ZRComposite1AddReports
    Left = 128
    Top = 168
  end
  object spRequirementTovar2: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.RequirementTovar2'
    Left = 560
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@PointAndNakl1'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@PointAndNakl2'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@PointAndNakl3'
        ParamType = ptInput
      end>
    object spRequirementTovar2PointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object spRequirementTovar2PointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
    object spRequirementTovar2TovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spRequirementTovar2Kol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object spRequirementTovar2PriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 2
    end
    object spRequirementTovar2NameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spRequirementTovar2NameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spRequirementTovar2VidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object spRequirementTovar2EdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object spRequirementTovar2CompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spRequirementTovar2KolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object spRequirementTovar2BarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object spRequirementTovar2Weight: TBCDField
      FieldName = 'Weight'
      Precision = 18
      Size = 3
    end
    object spRequirementTovar2ExpDate: TDateTimeField
      FieldName = 'ExpDate'
    end
    object spRequirementTovar2PlaceDisl: TStringField
      FieldName = 'PlaceDisl'
      FixedChar = True
      Size = 30
    end
    object spRequirementTovar2Volume: TFloatField
      FieldName = 'Volume'
    end
  end
  object frxDBDSRequirementTovar2: TfrxDBDataset
    UserName = 'frDBdsRequirementTovar2'
    CloseDataSource = False
    DataSet = spRequirementTovar2
    Left = 504
    Top = 152
  end
  object frxReportRequirement2: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    EngineOptions.PrintIfEmpty = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38579.507701053200000000
    ReportOptions.LastChange = 41667.526118310200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReportRequirement2GetValue
    Left = 656
    Top = 224
    Datasets = <
      item
        DataSet = frxDBDSRequirementTovar2
        DataSetName = 'frDBdsRequirementTovar2'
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
      PrintOnPreviousPage = True
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 170.078850000000000000
        Width = 755.906000000000000000
        DataSet = frxDBDSRequirementTovar2
        DataSetName = 'frDBdsRequirementTovar2'
        RowCount = 0
        Stretched = True
        object Memo25: TfrxMemoView
          Width = 37.795300000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRequirementTovar2."TovarNo"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 109.606370000000000000
          Width = 302.362400000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[TovarTara]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 411.968770000000000000
          Width = 109.606370000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frDBdsRequirementTovar2."CompanyName"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo29: TfrxMemoView
          Left = 521.575140000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frDBdsRequirementTovar2."Kol"]  ')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 593.386210000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[KolPak]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          Left = 37.795300000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBdsRequirementTovar2."PlaceDisl"]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 665.197280000000000000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataSet = frxDBDSRequirementTovar
          DataSetName = 'frDBdsRequirementTovar'
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%g'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frDBdsRequirementTovar2."BarCode"]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 148.504020000000000000
        Top = 249.448980000000000000
        Width = 755.906000000000000000
        object Memo51: TfrxMemoView
          Left = 548.031850000000000000
          Top = 11.338590000000010000
          Width = 75.590600000000000000
          Height = 41.574830000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -17
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[AllKolPak]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Top = 71.811070000000090000
          Width = 374.173470000000000000
          Height = 71.811070000000000000
          Memo.UTF8 = (
            #1056#1038#1056#1109#1056#177#1057#1026#1056#176#1056#187' _____________ _________________________'
            '            _____________ _________________________'
            '            _____________ _________________________')
        end
        object Memo3: TfrxMemoView
          Left = 385.512060000000000000
          Top = 68.031539999999900000
          Width = 374.173470000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1029#1057#8218#1057#1026#1056#1109#1056#187#1056#187#1056#181#1057#1026'  __________  ____________________')
        end
        object Memo6: TfrxMemoView
          Left = 393.071120000000000000
          Top = 11.338590000000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.0f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllWeight]')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 483.779840000000000000
          Top = 11.338590000000010000
          Width = 22.677180000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1108#1056#1110)
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 393.071120000000000000
          Top = 30.236240000000010000
          Width = 90.708720000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2f'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[AllVolume]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 483.779840000000000000
          Top = 30.236240000000010000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            #1056#1112' '#1056#1108#1057#1107#1056#177'.')
          ParentFont = False
        end
      end
      object ReportTitle1: TfrxReportTitle
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Height = 90.708720000000000000
        ParentFont = False
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo11: TfrxMemoView
          Left = 551.811380000000000000
          Width = 177.637910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8 = (
            '[CurrentDateTime]')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Top = 71.811070000000000000
          Width = 37.795275590000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 113.385900000000000000
          Top = 71.811070000000000000
          Width = 298.582684490000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#183#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 411.968770000000000000
          Top = 71.811070000000000000
          Width = 109.606291890000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1105#1056#183#1056#1030#1056#1109#1056#1169#1056#1105#1057#8218#1056#181#1056#187#1057#1034)
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 521.575140000000000000
          Top = 71.811070000000000000
          Width = 71.811023620000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1113#1056#1109#1056#187'-'#1056#1030#1056#1109)
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 665.197280000000000000
          Top = 71.811070000000000000
          Width = 90.708661420000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1025#1057#8218#1057#1026#1056#1105#1057#8230'-'#1056#1108#1056#1109#1056#1169)
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 593.386210000000000000
          Top = 71.811070000000000000
          Width = 71.811023620000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1032#1056#1111#1056#176#1056#1108#1056#1109#1056#1030#1056#1109#1056#1108)
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Top = 37.795300000000000000
          Width = 755.906000000000000000
          Height = 34.015770000000010000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            
              #1056#1118#1057#1026#1056#181#1056#177#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181' '#1056#1029#1056#176' '#1056#1111#1056#1109#1056#1110#1057#1026#1057#1107#1056#183#1056#1108#1057#1107' ( [KolNaklInLoad] '#1056#1029#1056 +
              #176#1056#1108#1056#187'.)')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 37.795300000000000000
          Top = 71.811070000000000000
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1114#1056#181#1057#1027#1057#8218#1056#1109)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Width = 491.338900000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1074#8222#8211' [NomHodka]  <[CarName]> '#1056#1109#1057#8218' [DateHodka]')
        end
        object Memo9: TfrxMemoView
          Top = 18.897650000000000000
          Width = 487.559370000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#8217#1057#1027#1056#181#1056#1110#1056#1109' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#8249#1057#8230' '#1056#1030' '#1057#8230#1056#1109#1056#1169#1056#1108#1056#181': [KolNaklHodka]')
        end
      end
    end
  end
end
