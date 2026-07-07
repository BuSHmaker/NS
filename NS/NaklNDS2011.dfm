object fmNaklNDS2011: TfmNaklNDS2011
  Left = 159
  Top = 176
  Width = 840
  Height = 664
  Caption = 'fmNaklNDS2011'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object GroupBox1: TGroupBox
    Left = 10
    Top = 30
    Width = 789
    Height = 109
    Caption = #1055#1077#1095#1072#1090#1100' '#1085#1072#1083#1086#1075#1086#1074#1086#1081' '#1085#1072#1082#1083#1072#1076#1085#1086#1081
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 10
    Top = 158
    Width = 434
    Height = 129
    Caption = #1055#1077#1095#1072#1090#1100' '#1089#1074#1086#1076#1085#1086#1081' '#1085#1072#1083#1086#1075#1086#1074#1086#1081' '#1085#1072#1082#1083#1072#1076#1085#1086#1081
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 10
    Top = 305
    Width = 434
    Height = 129
    Caption = #1055#1077#1095#1072#1090#1100' '#1089#1074#1086#1076#1085#1086#1081' '#1082#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080' '#1082' '#1085#1072#1083#1086#1075#1086#1074#1086#1081
    TabOrder = 2
  end
  object GroupBox4: TGroupBox
    Left = 463
    Top = 158
    Width = 336
    Height = 129
    Caption = #1055#1077#1095#1072#1090#1100' '#1082#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080' '#1082' '#1074#1086#1079#1074#1088#1072#1090#1085#1086#1081' '#1087#1088#1080#1093#1086#1076#1085#1086#1081
    TabOrder = 3
  end
  object GroupBox5: TGroupBox
    Left = 463
    Top = 305
    Width = 336
    Height = 129
    Caption = #1055#1077#1095#1072#1090#1100' '#1089#1095#1077#1090'-'#1092#1072#1082#1090#1091#1088#1099' '#1080#1079' '#1079#1072#1082#1072#1079#1072
    TabOrder = 4
  end
  object GroupBox6: TGroupBox
    Left = 10
    Top = 453
    Width = 257
    Height = 129
    Caption = #1055#1077#1095#1072#1090#1100' '#1088#1077#1077#1089#1090#1088#1072' '#1085#1072#1083#1086#1075#1086#1074#1099#1093
    TabOrder = 5
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 594
    Top = 50
  end
  object quNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateNakl, Nom, NameLong,  Post.CodeNDS, Post.NoSvidNDS,'
      '       Post.Address, Post.Phone'
      'from NaklR left outer join Post on (Post.PostNo=NaklR.PostNo)'
      'where NaklNo=:NaklNo'
      ' '
      ' '
      ' ')
    Left = 66
    Top = 58
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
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
      Size = 9
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quNaklRPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
  end
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.DateNakl, '
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovarFull + CASE WHEN VidTov.PrintAkzi' +
        'z=1 and RTRIM(LTRIM(ISNULL(Tovar.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+Tovar.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovarFull'
      '           END     NameTovar, '
      '          Tovar.CodeUKT,'
      '          Tovar.EdIzm, SUM(Rashod.Kol) Kol, Rashod.PriceOut,'
      
        '       cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) Pric' +
        'eWithOutNDS, Rashod.TipNDS'
      
        'from Rashod, NaklR, TipNDS, Tovar left outer join VidTov on (Tov' +
        'ar.VidNo = VidTov.VidNo)'
      'where (Rashod.NaklNo=:NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo)    and'
      '      (NaklR.NaklNo = Rashod.NaklNo)     and'
      '      (Rashod.TipNDS = TipNDS.TipNDS) '
      
        'group by NaklR.DateNakl,Tovar.NameTovarFull,Tovar.EdIzm,Rashod.P' +
        'riceOut, TipNDSValue, Rashod.TipNDS, VidTov.PrintAkziz, VidTov.I' +
        'sImport,Tovar.CodeUKT'
      'union all'
      
        'select NaklR.DateNakl, CONVERT(VarChar(50),Tara.NameTara) NameTo' +
        'var, '#39#39' CodeUKT, Tara.EdIzm,'
      
        '       RashodTara.Kol,RashodTara.Price PriceOut,cast(RashodTara.' +
        'Price/(100+TipNDS.TipNDSValue)*100 as float) PriceWithOutNDS,'
      '       RashodTara.TipNDS'
      'from RashodTara,Tara,NaklR, TipNDS'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (NaklR.NaklNo = RashodTara.NaklNo) and'
      '      (RashodTara.TipTara =3)  and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)'
      'order by NameTovar'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 162
    Top = 58
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
        Value = 2011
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
    object quRashodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quRashodTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quRashodCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
  end
  object quRashodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select sum(RashodTara.Kol*RashodTara.Price) s'
      'from RashodTara,Tara'
      'where (RashodTara.NaklNo=:NaklNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (RashodTara.TipTara <> 3 )'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 256
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaras: TBCDField
      FieldName = 's'
      Precision = 32
      Size = 9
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
    Left = 522
    Top = 50
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quSelfPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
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
      Size = 9
    end
    object quSelfPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quSelfPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
  end
  object quPostContracts: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract,'
      
        '           (NameContract+'#39' '#8470' '#39'+ NomContract + '#39' '#1086#1090' '#39'+Convert(var' +
        'char(10), DateContract,104)) FullNameContract'
      'from Contracts, NaklR'
      'where  Contracts.PostNo=NaklR.PostNo and'
      '            NaklR.NaklNo=:NaklNo and'
      '            Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 424
    Top = 50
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
    object quPostContractsFullNameContract: TStringField
      FieldName = 'FullNameContract'
      FixedChar = True
      Size = 79
    end
  end
  object quReestrNalog: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select R.DateReestr, R.NalogNom, Post.NameLong, Post.Phone, Post' +
        '.Address, Post.NoSvidNDS,  Post.CodeNDS,'
      '          R.TipDocNo'
      'from ReestrNalogNaklM R,Post'
      'where (R.ReestrNo=:ReestrNo) and'
      '          (R.PostNo=Post.PostNo)'
      '')
    Left = 64
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end>
    object quReestrNalogDateReestr: TDateTimeField
      FieldName = 'DateReestr'
      Origin = 'BASE.ReestrNalogNaklM.DateReestr'
    end
    object quReestrNalogNalogNom: TStringField
      FieldName = 'NalogNom'
      Origin = 'BASE.ReestrNalogNaklM.NalogNom'
      FixedChar = True
      Size = 10
    end
    object quReestrNalogNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quReestrNalogPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quReestrNalogAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quReestrNalogNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 9
    end
    object quReestrNalogCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quReestrNalogTipDocNo: TSmallintField
      FieldName = 'TipDocNo'
      Origin = 'BASE.ReestrNalogNaklM.TipDocNo'
    end
  end
  object quRashodSvod: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ReestrNalogNaklM.DateReestr DateNakl, '
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovarFull + CASE WHEN VidTov.PrintAkzi' +
        'z=1 and RTRIM(LTRIM(ISNULL(Tovar.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+Tovar.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovarFull'
      '           END     NameTovar, '
      '          Tovar.CodeUKT,'
      '          EdIzm, '
      '          CASE WHEN ReestrNalogNaklM.IsSvod = 1'
      '               THEN SUM(Rashod.KolFull- ISNULL(q.Kol,0))'
      
        '               ELSE CASE WHEN ReestrNalogNaklM.DateReestr >= dbo' +
        '.[DayChangeCalcSumNaklR]()'
      '                         THEN SUM(Rashod.KolFull)'
      '                         ELSE Sum(Rashod.Kol)'
      '                    END'
      '          END Kol,'
      '          Rashod.PriceOut ,'
      
        '          cast(Rashod.PriceOut/(100+TipNDS.TipNDSValue)*100 as f' +
        'loat) PriceWithOutNDS,'
      
        '          cast(Round(cast(Rashod.PriceOut/(100+TipNDS.TipNDSValu' +
        'e)*100 as float)*  CASE WHEN ReestrNalogNaklM.IsSvod = 1'
      
        '                                                                ' +
        '                        THEN SUM(Rashod.KolFull- ISNULL(q.Kol,0)' +
        ')'
      
        '                                                                ' +
        '                        ELSE CASE WHEN ReestrNalogNaklM.DateRees' +
        'tr >= dbo.[DayChangeCalcSumNaklR]()'
      
        '                                                                ' +
        '                                  THEN SUM(Rashod.KolFull)'
      
        '                                                                ' +
        '                                  ELSE Sum(Rashod.Kol)'
      
        '                                                                ' +
        '                             END'
      
        '                                                                ' +
        '                   END,2)  as decimal(18,2)) SumWithOutNDS,'
      '          Rashod.TipNDS'
      'from   ReestrNalogNaklM, ReestrNalogNaklD, TipNDS,'
      
        '       Tovar  left outer join VidTov    on (Tovar.VidNo = VidTov' +
        '.VidNo),'
      '       Rashod left outer join'
      
        '              (select RashodRet.Rashod_NaklNo, RashodRet.Rashod_' +
        'RasNo, SUM(Kol) Kol'
      '               from RashodRet, NaklRRet, ReestrNalogNaklM'
      '               where NaklRRet.NaklNo = RashodRet.NaklNo'
      
        '                 and NaklRRet.DateNakl between DateSvodBegin and' +
        ' DateSvodEnd'
      '                 and NaklRRet.PostNo = ReestrNalogNaklM.PostNo'
      '                 and ReestrNalogNaklM.ReestrNo=:ReestrNo'
      
        '               group by RashodRet.Rashod_NaklNo, RashodRet.Rasho' +
        'd_RasNo'
      '              ) as q'
      
        '             on (q.Rashod_NaklNo = Rashod.NaklNo and q.Rashod_Ra' +
        'sNo = Rashod.RasNo)'
      'where (ReestrNalogNaklD.DocNo=Rashod.NaklNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (ReestrNalogNaklM.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=2) and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by ReestrNalogNaklM.DateReestr, NameTovarFull, EdIzm, Rash' +
        'od.PriceOut, TipNDSValue, Rashod.TipNDS, VidTov.PrintAkziz, VidT' +
        'ov.IsImport,Tovar.CodeUKT, ReestrNalogNaklM.IsSvod'
      ''
      'UNION ALL'
      ''
      
        'select ReestrNalogNaklM.DateReestr DateNakl, NameTara NameTovar,' +
        ' '#39#39' CodeUKT,EdIzm,'
      '          CASE WHEN ReestrNalogNaklM.IsSvod = 1'
      '               THEN SUM(RashodTara.KolFull- ISNULL(w.Kol,0))'
      
        '               ELSE CASE WHEN ReestrNalogNaklM.DateReestr >= dbo' +
        '.[DayChangeCalcSumNaklR]()'
      '                         THEN SUM(RashodTara.KolFull)'
      '                         ELSE Sum(RashodTara.Kol)'
      '                    END'
      '          END Kol,'
      '          RashodTara.Price PriceOut,'
      
        '          cast(RashodTara.Price/(100+TipNDS.TipNDSValue)*100 as ' +
        'float) PriceWithOutNDS,'
      
        '          cast(Round(cast(RashodTara.Price/(100+TipNDS.TipNDSVal' +
        'ue)*100 as float)  * CASE WHEN ReestrNalogNaklM.IsSvod = 1'
      
        '                                                                ' +
        '                          THEN SUM(RashodTara.KolFull- ISNULL(w.' +
        'Kol,0))'
      
        '                                                                ' +
        '                          ELSE CASE WHEN ReestrNalogNaklM.DateRe' +
        'estr >= dbo.[DayChangeCalcSumNaklR]()'
      
        '                                                                ' +
        '                                    THEN SUM(RashodTara.KolFull)'
      
        '                                                                ' +
        '                                    ELSE Sum(RashodTara.Kol)'
      
        '                                                                ' +
        '                               END'
      
        '                                                                ' +
        '                     END,2) as decimal(18,2))  SumWithOutNDS,'
      '          RashodTara.TipNDS'
      'from  Tara,ReestrNalogNaklM,ReestrNalogNaklD, TipNDS,'
      '       RashodTara left outer join'
      
        '              (select RashodTaraRet.RashodTara_NaklNo, RashodTar' +
        'aRet.RashodTara_RasNo, SUM(Kol) Kol'
      '               from RashodTaraRet, NaklRRet, ReestrNalogNaklM'
      '               where NaklRRet.NaklNo = RashodTaraRet.NaklNo'
      
        '                 and NaklRRet.DateNakl between DateSvodBegin and' +
        ' DateSvodEnd'
      '                 and NaklRRet.PostNo = ReestrNalogNaklM.PostNo'
      '                 and ReestrNalogNaklM.ReestrNo=:ReestrNo'
      
        '               group by RashodTaraRet.RashodTara_NaklNo, RashodT' +
        'araRet.RashodTara_RasNo'
      '              ) as w'
      
        '             on (w.RashodTara_NaklNo = RashodTara.NaklNo and w.R' +
        'ashodTara_RasNo = RashodTara.RasNo)'
      ''
      'where (ReestrNalogNaklD.DocNo=RashodTara.NaklNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (Tara.TaraNo=RashodTara.TaraNo) and'
      '      (ReestrNalogNaklM.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=2) and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS) and'
      '      (RashodTara.TipTara > 2)'
      
        'group by ReestrNalogNaklM.DateReestr, NameTara, Tara.EdIzm, Rash' +
        'odTara.Price, TipNDSValue, RashodTara.TipNDS,ReestrNalogNaklM.Is' +
        'Svod'
      ''
      'union'
      
        'select ReestrNalogNaklM.DateReestr DateNakl, cast('#39#1055#1088#1077#1076#1086#1087#1083#1072#1090#1072#39' a' +
        's VarChar(30)) NameTovar,  '#39#39' CodeUKT,'
      
        '          cast('#39#1075#1088#1085'.'#39' as VarChar(5)) EdIzm,1 Kol,PlatP.Summa Pri' +
        'ce,'
      '          cast(PlatP.Summa/1.2 as float) PriceWithOutNDS, '
      
        '          cast(cast(PlatP.Summa/1.2 as float) as decimal(18,2)) ' +
        'SumWithOutNDS, '
      '          cast(1 as int) TipNDS'
      'from PlatP,ReestrNalogNaklM,ReestrNalogNaklD'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklD.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=5)         and'
      '      (PlatP.Buh=2)                         and'
      '      (ReestrNalogNaklD.DocNo=PlatP.PlatNo)'
      'order by ReestrNalogNaklM.DateReestr, NameTovar'
      '')
    UpdateObject = UpdateSQL1
    Left = 176
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
        Value = 2012
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end>
    object quRashodSvodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quRashodSvodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 100
    end
    object quRashodSvodCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
    object quRashodSvodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodSvodKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodSvodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 22
      Size = 6
    end
    object quRashodSvodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodSvodTipNDS: TIntegerField
      FieldName = 'TipNDS'
    end
    object quRashodSvodSumWithOutNDS: TBCDField
      FieldName = 'SumWithOutNDS'
      Precision = 18
      Size = 2
    end
  end
  object quPostContractsSvod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract,'
      
        '           (NameContract+'#39' '#8470' '#39'+ NomContract + '#39' '#1086#1090' '#39'+Convert(var' +
        'char(10), DateContract,104)) FullNameContract'
      'from ReestrNalogNaklM R,Contracts'
      'where (R.ReestrNo=:ReestrNo) and'
      '           (R.PostNo=Contracts.PostNo) and'
      '           Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 336
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end>
    object quPostContractsSvodNameContract: TStringField
      FieldName = 'NameContract'
      FixedChar = True
      Size = 50
    end
    object quPostContractsSvodNomContract: TStringField
      FieldName = 'NomContract'
      FixedChar = True
      Size = 10
    end
    object quPostContractsSvodDateContract: TDateTimeField
      FieldName = 'DateContract'
    end
    object quPostContractsSvodFullNameContract: TStringField
      FieldName = 'FullNameContract'
      FixedChar = True
      Size = 77
    end
  end
  object quRashodRet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklP.DateNakl,'
      '       -Sum(Kol) Kol,'
      '       Price,'
      
        '       cast(Price/(100+TipNDS.TipNDSValue)*100 as float) PriceWi' +
        'thOutNDS,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovarFull + CASE WHEN VidTov.PrintAkzi' +
        'z=1 and RTRIM(LTRIM(ISNULL(Tovar.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+Tovar.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovarFull'
      '           END     NameTovar, '
      '       Tovar.CodeUKT,'
      '       EdIzm,'
      
        '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason, Prihod.TipND' +
        'S'
      
        'from NaklP,Prihod,ReestrNalogNaklM,ReestrNalogNaklD, TipNDS, Tov' +
        'ar left outer join VidTov on (Tovar.VidNo = VidTov.VidNo)'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklD.DocNo=NaklP.NaklNo) and'
      '      (ReestrNalogNaklD.DocNo=Prihod.NaklNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (Tovar.TovarNo=Prihod.TovarNo) and'
      '      (ReestrNalogNaklM.TipDocNo=1) and'
      '      (Prihod.TipNDS = TipNDS.TipNDS)'
      
        'group by NaklP.DateNakl,NameTovarFull,EdIzm,Prihod.Price, Prihod' +
        '.TipNDS, TipNDS.TipNDSValue, VidTov.PrintAkziz, VidTov.IsImport,' +
        ' Tovar.CodeUKT'
      'union all'
      'select NaklP.DateNakl,'
      '       -Sum(Kol) Kol,'
      '       PrihodTara.Price,'
      
        '       cast(PrihodTara.Price/(100+TipNDS.TipNDSValue)*100 as flo' +
        'at) PriceWithOutNDS,'
      '       NameTara NameTovar, '#39#39' CodeUKT,'
      '       EdIzm,'
      
        '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason, PrihodTara.T' +
        'ipNDS'
      
        'from NaklP,PrihodTara,Tara,ReestrNalogNaklM,ReestrNalogNaklD, Ti' +
        'pNDS'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklD.DocNo=NaklP.NaklNo) and'
      '      (ReestrNalogNaklD.DocNo=PrihodTara.NaklNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (Tara.TaraNo=PrihodTara.TaraNo) and'
      '      (ReestrNalogNaklM.TipDocNo=1) and'
      '      (PrihodTara.TipNDS = TipNDS.TipNDS)'
      
        'group by NaklP.DateNakl,NameTara,EdIzm,PrihodTara.Price, PrihodT' +
        'ara.TipNDS, TipNDS.TipNDSValue'
      ''
      'union all'
      ''
      'select ReestrNalogNaklM.DateReestr,'
      
        '       -Sum(ISNULL(KolBreak,0)+ISNULL(KolSub,0)-ISNULL(KolAdd,0)' +
        ') Kol,'
      '       Rashod.PriceOut Price,'
      
        '       cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) Pric' +
        'eWithOutNDS,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovarFull + CASE WHEN VidTov.PrintAkzi' +
        'z=1 and RTRIM(LTRIM(ISNULL(Tovar.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+Tovar.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovarFull'
      '           END     NameTovar, '
      '       Tovar.CodeUKT,'
      '       EdIzm,'
      '       case'
      
        '        when ISNULL(KolBreak,0)<>0 then convert(VarChar(10),'#39#1041#1110#1081 +
        #39')'
      
        '        when ISNULL(KolSub,0)<>0 then convert(VarChar(10),'#39#1053#1077#1076#1086#1074 +
        #1086#1079#39')'
      
        '        when ISNULL(KolAdd,0)<>0 then convert(VarChar(10),'#39#1053#1072#1076#1083#1080 +
        #1096#1086#1082#39')'
      '       end as Reason, Rashod.TipNDS'
      
        'from Rashod,ReestrNalogNaklM,ReestrNalogNaklD, TipNDS, Tovar lef' +
        't outer join VidTov on (Tovar.VidNo = VidTov.VidNo)'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=2) and'
      '      (ReestrNalogNaklD.DocNo=Rashod.NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      
        '      (ISNULL(KolBreak,0)+ISNULL(KolSub,0)+ISNULL(KolAdd,0) <>0)' +
        ' and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by ReestrNalogNaklM.DateReestr,NameTovarFull,EdIzm,Rashod.' +
        'PriceOut,KolBreak,KolSub,KolAdd, Rashod.TipNDS, TipNDS.TipNDSVal' +
        'ue, VidTov.PrintAkziz,VidTov.IsImport, Tovar.CodeUKT '
      ''
      ''
      'union all'
      'select ReestrNalogNaklM.DateReestr,'
      
        '       -SUM(ISNULL(KolBreak,0)+ISNULL(KolSub,0)-ISNULL(KolAdd,0)' +
        ') Kol,'
      '       RashodTara.Price,'
      
        '       cast(RashodTara.Price/(100+TipNDS.TipNDSValue)*100 as flo' +
        'at) PriceWithOutNDS,'
      '       Tara.NameTara NameTovar, '#39#39' CodeUKT,'
      '       Tara.EdIzm,'
      '       case'
      
        '        when ISNULL(KolBreak,0)<>0 then convert(VarChar(10),'#39#1041#1110#1081 +
        #39')'
      
        '        when ISNULL(KolSub,0)<>0 then convert(VarChar(10),'#39#1053#1077#1076#1086#1074 +
        #1086#1079#39')'
      
        '        when ISNULL(KolAdd,0)<>0 then convert(VarChar(10),'#39#1053#1072#1076#1083#1080 +
        #1096#1086#1082#39')'
      '       end as Reason, RashodTara.TipNDS'
      'from RashodTara,Tara,ReestrNalogNaklM,ReestrNalogNaklD, TipNDS'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo) and'
      '      (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=2)    and'
      '      (RashodTara.TipTara=3) and'
      '      (ReestrNalogNaklD.DocNo=RashodTara.NaklNo) and'
      '      (RashodTara.TaraNo=Tara.TaraNo)  and'
      
        '      ((ISNULL(KolBreak,0)+ISNULL(KolSub,0)-ISNULL(KolAdd,0))<>0' +
        ') and'
      '      (RashodTara.TipNDS = TipNDS.TipNDS)'
      
        'group by ReestrNalogNaklM.DateReestr,NameTara,Tara.EdIzm,RashodT' +
        'ara.Price,KolBreak,KolSub,KolAdd, RashodTara.TipNDS, TipNDS.TipN' +
        'DSValue'
      ''
      ''
      'union all'
      '----'#1082#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080' '#1087#1086' '#1074#1086#1079#1074#1088#1072#1090#1072#1084' '#1085#1086#1074#1086#1075#1086' '#1090#1080#1087#1072' ('#1075#1076#1077' DocNo2 <> 0)'
      'select M.Datereestr,'
      '       -Sum(Kol) Kol,'
      '       RashodRet.PriceOut Price,'
      
        '       cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as Float) Pric' +
        'eWithOutNDS,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovarFull + CASE WHEN VidTov.PrintAkzi' +
        'z=1 and RTRIM(LTRIM(ISNULL(Tovar.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+Tovar.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovarFull'
      '           END     NameTovar, '
      '       Tovar.CodeUKT,'
      '       EdIzm,'
      
        '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason, RashodRet.Ti' +
        'pNDS'
      
        'from RashodRet,ReestrNalogNaklM M,ReestrNalogNaklD D, TipNDS, To' +
        'var left outer join VidTov on (Tovar.VidNo = VidTov.VidNo)'
      'where M.ReestrNo=:ReestrNo'
      ' and  D.ReestrNo=M.ReestrNo'
      ' and  M.TipDocNo=11'
      ' and  D.DocNo=RashodRet.NaklNo'
      ' and  D.DocNo2 = RashodRet.Rashod_NaklNo'
      ' and  Tovar.TovarNo=RashodRet.TovarNo'
      ' and  RashodRet.TipNDS = TipNDS.TipNDS'
      
        'group by M.DateReestr,NameTovarFull,EdIzm,RashodRet.PriceOut, Ra' +
        'shodRet.TipNDS, TipNDS.TipNDSValue, VidTov.PrintAkziz, VidTov.Is' +
        'Import,Tovar.CodeUKT '
      ''
      'union all'
      'select M.DateReestr,'
      '       -SUM(Kol) Kol,'
      '       RashodTaraRet.Price,'
      
        '       cast(RashodTaraRet.Price/(100+TipNDS.TipNDSValue)*100 as ' +
        'float) PriceWithOutNDS,'
      '       Tara.NameTara NameTovar, '#39#39' CodeUKT,'
      '       Tara.EdIzm,'
      
        '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason, RashodTaraRe' +
        't.TipNDS'
      
        'from RashodTaraRet,Tara,ReestrNalogNaklM M,ReestrNalogNaklD D, T' +
        'ipNDS'
      'where M.ReestrNo=:ReestrNo'
      ' and  D.ReestrNo=M.ReestrNo'
      ' and  M.TipDocNo=11'
      ' and  RashodTaraRet.TipTara=3'
      ' and  D.DocNo=RashodTaraRet.NaklNo'
      ' and  D.DocNo2 = RashodTaraRet.RashodTara_NaklNo'
      ' and  RashodTaraRet.TaraNo=Tara.TaraNo'
      ' and  RashodTaraRet.TipNDS = TipNDS.TipNDS'
      
        'group by M.DateReestr,NameTara,Tara.EdIzm,RashodTaraRet.Price, R' +
        'ashodTaraRet.TipNDS, TipNDS.TipNDSValue'
      ''
      'union all'
      ''
      '---- '#1076#1083#1103' '#1082#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1086#1082' '#1087#1086' '#1074#1086#1079#1074#1088#1072#1090#1072#1084' '#1089#1090#1072#1088#1086#1075#1086' '#1090#1080#1087#1072' ('#1075#1076#1077' DocNo2=0)'
      'select M.Datereestr,'
      '       -Sum(Kol) Kol,'
      '       RashodRet.PriceOut Price,'
      
        '       cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as Float) Pric' +
        'eWithOutNDS,'
      '           CASE :Tip '
      '              WHEN 2011 THEN '
      
        '                Tovar.NameTovarFull + CASE WHEN VidTov.PrintAkzi' +
        'z=1 and RTRIM(LTRIM(ISNULL(Tovar.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                           THEN ' +
        #39' ('#1059#1050#1058#1047#1045#1044' '#39'+Tovar.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                  END'
      '              WHEN 2012 THEN Tovar.NameTovarFull'
      '           END     NameTovar, '
      '       Tovar.CodeUKT,'
      '       EdIzm,'
      
        '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason, RashodRet.Ti' +
        'pNDS'
      
        'from RashodRet,ReestrNalogNaklM M,ReestrNalogNaklD D, TipNDS, To' +
        'var left outer join VidTov on (Tovar.VidNo = VidTov.VidNo)'
      'where M.ReestrNo=:ReestrNo'
      ' and  D.ReestrNo=M.ReestrNo'
      ' and  M.TipDocNo=11'
      ' and  D.DocNo=RashodRet.NaklNo'
      ' and  D.DocNo2 = 0'
      ' and  Tovar.TovarNo=RashodRet.TovarNo'
      ' and  RashodRet.TipNDS = TipNDS.TipNDS'
      
        'group by M.DateReestr,NameTovarFull,EdIzm,RashodRet.PriceOut, Ra' +
        'shodRet.TipNDS, TipNDS.TipNDSValue, VidTov.PrintAkziz, VidTov.Is' +
        'Import,Tovar.CodeUKT '
      ''
      'union all'
      'select M.DateReestr,'
      '       -SUM(Kol) Kol,'
      '       RashodTaraRet.Price,'
      
        '       cast(RashodTaraRet.Price/(100+TipNDS.TipNDSValue)*100 as ' +
        'float) PriceWithOutNDS,'
      '       Tara.NameTara NameTovar, '#39#39' CodeUKT,'
      '       Tara.EdIzm,'
      
        '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason, RashodTaraRe' +
        't.TipNDS'
      
        'from RashodTaraRet,Tara,ReestrNalogNaklM M,ReestrNalogNaklD D, T' +
        'ipNDS'
      'where M.ReestrNo=:ReestrNo'
      ' and  D.ReestrNo=M.ReestrNo'
      ' and  M.TipDocNo=11'
      ' and  RashodTaraRet.TipTara=3'
      ' and  D.DocNo=RashodTaraRet.NaklNo'
      ' and  D.DocNo2 = 0'
      ' and  RashodTaraRet.TaraNo=Tara.TaraNo'
      ' and  RashodTaraRet.TipNDS = TipNDS.TipNDS'
      
        'group by M.DateReestr,NameTara,Tara.EdIzm,RashodTaraRet.Price, R' +
        'ashodTaraRet.TipNDS, TipNDS.TipNDSValue'
      '')
    Left = 56
    Top = 344
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
        Value = 2012
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end>
    object quRashodRetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quRashodRetKol: TBCDField
      FieldName = 'Kol'
      Precision = 32
      Size = 3
    end
    object quRashodRetPrice: TBCDField
      FieldName = 'Price'
      Precision = 22
      Size = 6
    end
    object quRashodRetPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quRashodRetNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quRashodRetEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodRetReason: TStringField
      FieldName = 'Reason'
      FixedChar = True
      Size = 10
    end
    object quRashodRetTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quRashodRetCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
  end
  object quNaklList: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DocNo '
      'from ReestrNalogNaklD'
      'where ReestrNo =:ReestrNo '
      ' and  :TipDocNo = 2'
      'union all'
      'select DocNo2 '
      'from ReestrNalogNaklD'
      'where ReestrNo =:ReestrNo '
      ' and  :TipDocNo = 11'
      'order by DocNo')
    Left = 160
    Top = 344
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TipDocNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TipDocNo'
        ParamType = ptInput
      end>
    object quNaklListDocNo: TIntegerField
      FieldName = 'DocNo'
    end
  end
  object quNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateNakl, Nom, NameLong,  Post.CodeNDS, Post.NoSvidNDS,'
      '       Post.Address, Post.Phone'
      'from NaklP left outer join Post on (Post.PostNo=NaklP.PostNo)'
      'where NaklNo=:NaklNo'
      ' '
      ' '
      ' ')
    Left = 490
    Top = 194
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklP.DateNakl'
    end
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklP.Nom'
    end
    object quNaklPNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklPCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quNaklPNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 9
    end
    object quNaklPAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quNaklPPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
  end
  object quPrihod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklP.DateNakl, -Prihod.Kol Kol,'
      
        '          Price, cast(Price/(100+TipNDS.TipNDSValue)*100 as floa' +
        't) PriceWithOutNDS,'
      '          CASE :Tip '
      '             WHEN 2011 THEN '
      
        '               Tovar.NameTovarFull + CASE WHEN VidTov.PrintAkziz' +
        '=1 and RTRIM(LTRIM(ISNULL(Tovar.CodeUKT,'#39#39')))<> '#39#39' '
      
        '                                                          THEN '#39 +
        ' ('#1059#1050#1058#1047#1045#1044' '#39'+Tovar.CodeUKT+'#39')'#39' ELSE '#39#39' '
      '                                                 END'
      '             WHEN 2012 THEN Tovar.NameTovarFull'
      '          END     NameTovar, '
      ''
      '         Tovar.CodeUKT,'
      '         Tovar.EdIzm,'
      '         convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason,'
      '         CONVERT(SmallInt,1) Tip,PrihNo, Prihod.TipNDS'
      
        'from Prihod,NaklP,TipNDS, Tovar left outer join VidTov on (Tovar' +
        '.VidNo = VidTov.VidNo)'
      'where (Prihod.NaklNo= :NaklNo)         and'
      '      (NaklP.NaklNo=Prihod.NaklNo)    and'
      '      (Prihod.TovarNo=Tovar.TovarNo)  and'
      '      (Prihod.TipNDS = TipNDS.TipNDS) '
      'union all'
      'select NaklP.DateNakl,-PrihodTara.Kol Kol,'
      
        '       PrihodTara.Price Price, cast(PrihodTara.Price/(100+TipNDS' +
        '.TipNDSValue)*100 as float) PriceWithOutNDS,'
      '       Tara.NameTara NameTovar, '#39#39' CodeUKT, Tara.EdIzm,'
      '       convert(VarChar(10),'#39#1055#1086#1074#1077#1088#1085#1077#1085#1085#1103#39') as Reason,'
      '       CONVERT(SmallInt,2) Tip,PrihNo, PrihodTara.TipNDS'
      'from Prihodtara,Tara,NaklP,TipNDS'
      'where (NaklP.NaklNo= :NaklNo)    and'
      '      (NaklP.NaklNo=PrihodTara.NaklNo)     and'
      '      (PrihodTara.TaraNo=Tara.TaraNo)         and'
      '      (NaklP.TipTara=3)  and'
      '      (PrihodTara.TipNDS = TipNDS.TipNDS)'
      'order by Tip,PrihNo')
    Left = 570
    Top = 194
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Tip'
        ParamType = ptInput
        Value = 2012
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
    object quPrihodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quPrihodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quPrihodPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 6
    end
    object quPrihodPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quPrihodNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quPrihodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quPrihodReason: TStringField
      FieldName = 'Reason'
      FixedChar = True
      Size = 10
    end
    object quPrihodTip: TSmallintField
      FieldName = 'Tip'
    end
    object quPrihodPrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quPrihodTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quPrihodCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
  end
  object quPostContracts2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  Contracts.NameContract, Contracts.NomContract, Contracts' +
        '.DateContract,'
      
        '           (NameContract+'#39' '#8470' '#39'+ NomContract + '#39' '#1086#1090' '#39'+Convert(var' +
        'char(10), DateContract,104)) FullNameContract'
      'from Contracts, NaklP'
      'where  Contracts.PostNo=NaklP.PostNo and'
      '            NaklP.NaklNo=:NaklNo and'
      '            Contracts.TipContract = 2'
      'order by Contracts.TipContract, Contracts.DateContract DESC')
    Left = 672
    Top = 194
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quPostContracts2NameContract: TStringField
      FieldName = 'NameContract'
      FixedChar = True
      Size = 50
    end
    object quPostContracts2NomContract: TStringField
      FieldName = 'NomContract'
      FixedChar = True
      Size = 10
    end
    object quPostContracts2DateContract: TDateTimeField
      FieldName = 'DateContract'
    end
    object quPostContracts2FullNameContract: TStringField
      FieldName = 'FullNameContract'
      FixedChar = True
      Size = 77
    end
  end
  object quPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from Post'
      'where PostNo=:PostNo'
      '')
    Left = 496
    Top = 344
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object quPostNameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 9
    end
    object quPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quPostPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quPostRS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quPostMFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object quPostNameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object quPostAddressBank: TStringField
      FieldName = 'AddressBank'
      Origin = 'BASE.Post.AddressBank'
      FixedChar = True
      Size = 30
    end
    object quPostOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
  end
  object quPost2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from Post'
      'where PostNo=:PostNo')
    Left = 552
    Top = 344
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quPost2PostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object quPost2NameLong: TStringField
      FieldName = 'NameLong'
      Origin = 'BASE.Post.NameLong'
      FixedChar = True
      Size = 100
    end
    object quPost2NoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      Origin = 'BASE.Post.NoSvidNDS'
      FixedChar = True
      Size = 9
    end
    object quPost2CodeNDS: TStringField
      FieldName = 'CodeNDS'
      Origin = 'BASE.Post.CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quPost2Address: TStringField
      FieldName = 'Address'
      Origin = 'BASE.Post.Address'
      FixedChar = True
      Size = 250
    end
    object quPost2Phone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Post.Phone'
      FixedChar = True
      Size = 15
    end
    object quPost2RS: TStringField
      FieldName = 'RS'
      Origin = 'BASE.Post.RS'
      FixedChar = True
      Size = 14
    end
    object quPost2MFO: TStringField
      FieldName = 'MFO'
      Origin = 'BASE.Post.MFO'
      FixedChar = True
      Size = 10
    end
    object quPost2NameBank: TStringField
      FieldName = 'NameBank'
      Origin = 'BASE.Post.NameBank'
      FixedChar = True
      Size = 40
    end
    object quPost2AddressBank: TStringField
      FieldName = 'AddressBank'
      Origin = 'BASE.Post.AddressBank'
      FixedChar = True
      Size = 30
    end
    object quPost2OKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.Post.OKPO'
      FixedChar = True
      Size = 10
    end
  end
  object quSchet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt,1) Tip, OrderD.Kol, OrderD.PriceOut, cas' +
        't(PriceOut/(100+TipNDS.TipNDSValue)*100 as float) PriceWithOutND' +
        'S,'
      '         Tovar.NameTovar, Tovar.EdIzm'
      'from  OrderD, Tovar, TipNDS'
      'where (Tovar.TovarNo = OrderD.TovarNo) and'
      '           (OrderD.NaklNo=:NaklNo)  and'
      '           (Tovar.TipNDS = TipNDS.TipNDS)')
    Left = 624
    Top = 344
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quSchetTip: TSmallintField
      FieldName = 'Tip'
    end
    object quSchetKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quSchetPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quSchetPriceWithOutNDS: TFloatField
      FieldName = 'PriceWithOutNDS'
    end
    object quSchetNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quSchetEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
  end
  object quMSchet: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select OrderM.NaklNo, OrderM.Nom, OrderM.PostNo, OrderM.DateNakl' +
        ', OrderM.SummaOut SummaAll'
      'from OrderM left outer join  Post on (Post.PostNo=OrderM.PostNo)'
      'where OrderM.NaklNo=:NaklNo')
    Left = 680
    Top = 344
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quMSchetNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.OrderM.NaklNo'
    end
    object quMSchetNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.OrderM.Nom'
      FixedChar = True
      Size = 10
    end
    object quMSchetPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.OrderM.PostNo'
    end
    object quMSchetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.OrderM.DateNakl'
    end
    object quMSchetSummaAll: TBCDField
      FieldName = 'SummaAll'
      Origin = 'BASE.OrderM.SummaOut'
      Precision = 18
      Size = 2
    end
  end
  object quRashodSvodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CASE WHEN ReestrNalogNaklM.IsSvod = 0'
      
        '            THEN SUM((Kol-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+IS' +
        'NULL(KolAdd,0))*Price)'
      '            ELSE 0'
      '       END   as   s'
      'from RashodTara, ReestrNalogNaklM, ReestrNalogNaklD'
      'where (ReestrNalogNaklD.DocNo=RashodTara.NaklNo) and'
      
        '          (ReestrNalogNaklD.ReestrNo=ReestrNalogNaklM.ReestrNo) ' +
        'and'
      '          (ReestrNalogNaklM.ReestrNo= :ReestrNo) and'
      '          (ReestrNalogNaklM.TipDocNo=2) and'
      '          (RashodTara.TipTara <> 3)'
      'group by ReestrNalogNaklM.IsSvod'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 336
    Top = 232
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end>
    object quRashodSvodTaras: TBCDField
      FieldName = 's'
      Precision = 32
      Size = 7
    end
  end
  object quPrintReestr: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateReestr, NalogNom, Name, Summa, SummaNDS,'
      '         CASE TipReestr WHEN 1 THEN '#39#1053#39
      '                                   WHEN 2 THEN '#39#1050#39
      '         END Tip'
      'from ReestrNalogNaklM , Post'
      'where  Post.PostNo = ReestrNalogNaklM.PostNo'
      '   and  (%_where)'
      ''
      'order by DateReestr, NalogNom, Name'
      '')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 56
    Top = 488
    object quPrintReestrDateReestr: TDateTimeField
      FieldName = 'DateReestr'
    end
    object quPrintReestrNalogNom: TStringField
      FieldName = 'NalogNom'
      FixedChar = True
      Size = 10
    end
    object quPrintReestrName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPrintReestrSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quPrintReestrSummaNDS: TBCDField
      FieldName = 'SummaNDS'
      Precision = 18
      Size = 2
    end
    object quPrintReestrTip: TStringField
      FieldName = 'Tip'
      FixedChar = True
      Size = 1
    end
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklR'
      'set'
      '  Nom = :Nom,'
      '  PostNo = :PostNo,'
      '  DateNakl = :DateNakl,'
      '  Buh = :Buh,'
      '  UserNo = :UserNo,'
      '  Locked = :Locked,'
      '  PostNoFirst = :PostNoFirst,'
      '  UserNoLocked = :UserNoLocked,'
      '  ServiceNo = :ServiceNo,'
      '  TaraOtdelNo = :TaraOtdelNo,'
      '  SkladNo = :SkladNo,'
      '  SotrudNo = :SotrudNo,'
      '  Ask = :Ask,'
      '  AskSpravka = :AskSpravka,'
      '  ToArh = :ToArh,'
      '  DateToArh = :DateToArh,'
      '  UserToArh = :UserToArh,'
      '  DateOpl = :DateOpl,'
      '  AddressNo = :AddressNo,'
      '  VidNaklNo = :VidNaklNo,'
      '  DiscountCardNo = :DiscountCardNo,'
      '  ContractNo = :ContractNo'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklR'
      
        '  (Nom, PostNo, DateNakl, Buh, UserNo, Locked, PostNoFirst, User' +
        'NoLocked, '
      
        '   ServiceNo, TaraOtdelNo, SkladNo, SotrudNo, Ask, AskSpravka, T' +
        'oArh, DateToArh, '
      
        '   UserToArh, DateOpl, AddressNo, VidNaklNo, DiscountCardNo, Con' +
        'tractNo)'
      'values'
      
        '  (:Nom, :PostNo, :DateNakl, :Buh, :UserNo, :Locked, :PostNoFirs' +
        't, :UserNoLocked, '
      
        '   :ServiceNo, :TaraOtdelNo, :SkladNo, :SotrudNo, :Ask, :AskSpra' +
        'vka, :ToArh, '
      
        '   :DateToArh, :UserToArh, :DateOpl, :AddressNo, :VidNaklNo, :Di' +
        'scountCardNo, '
      '   :ContractNo)')
    DeleteSQL.Strings = (
      'delete from NaklR'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 176
    Top = 240
  end
end
