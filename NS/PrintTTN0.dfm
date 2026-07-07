object fmPrintTTN: TfmPrintTTN
  Left = 639
  Top = 38
  Width = 696
  Height = 480
  Caption = 'fmPrintTTN'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quSetup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from %DataBasename.dbo.Setup '
      'order by SetupNo'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBasename'
        ParamType = ptInput
        Value = 'b2_kh'
      end>
    Left = 360
    Top = 64
    object quSetupSetupNo: TSmallintField
      FieldName = 'SetupNo'
    end
    object quSetupSetupName: TStringField
      FieldName = 'SetupName'
      FixedChar = True
      Size = 50
    end
    object quSetupValueInt: TSmallintField
      FieldName = 'ValueInt'
    end
    object quSetupValueStr: TStringField
      FieldName = 'ValueStr'
      FixedChar = True
      Size = 50
    end
    object quSetupComment: TStringField
      FieldName = 'Comment'
      FixedChar = True
      Size = 255
    end
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateNakl, Nom, Summa, SummaTara, Buh, NameLong,'
      
        '          Post.RS, Post.Address, Post.MFO, Post.OKPO, Post.NameB' +
        'ank, Post.TipNDS,'
      '       AddressPost.Address AddressFact,AddressPost.LicenseNo,'
      
        '       AddressPost.LicenseDate, NaklR.Locked, Post.DopNo, Post.D' +
        'ateDop,'
      '       ISNULL(Summa,0)+ISNULL(SummaTara,0) SummaTotal'
      
        'from %DataBasename.dbo.NaklR NaklR left outer join %DataBasename' +
        '.dbo.Post Post on (Post.PostNo=NaklR.PostNo)'
      
        '           left outer join %DataBasename.dbo.AddressPost  Addres' +
        'sPost  on (NaklR.PostNo=AddressPost.PostNo and NaklR.AddressNo=A' +
        'ddressPost.AddressNo)'
      'where NaklNo=:NaklNo'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBasename'
        ParamType = ptInput
        Value = 'b2_kh'
      end>
    Left = 56
    Top = 64
    ParamData = <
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
    object quNaklRBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklRNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
    object quNaklRRS: TStringField
      FieldName = 'RS'
      FixedChar = True
      Size = 14
    end
    object quNaklRAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 250
    end
    object quNaklRMFO: TStringField
      FieldName = 'MFO'
      FixedChar = True
      Size = 10
    end
    object quNaklROKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklRNameBank: TStringField
      FieldName = 'NameBank'
      FixedChar = True
      Size = 40
    end
    object quNaklRAddressFact: TStringField
      FieldName = 'AddressFact'
      FixedChar = True
      Size = 50
    end
    object quNaklRLicenseNo: TStringField
      FieldName = 'LicenseNo'
      FixedChar = True
      Size = 15
    end
    object quNaklRLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
    end
    object quNaklRLocked: TBooleanField
      FieldName = 'Locked'
    end
    object quNaklRDopNo: TStringField
      FieldName = 'DopNo'
      FixedChar = True
      Size = 10
    end
    object quNaklRDateDop: TDateTimeField
      FieldName = 'DateDop'
    end
    object quNaklRSummaTotal: TBCDField
      FieldName = 'SummaTotal'
      Precision = 19
      Size = 2
    end
    object quNaklRTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object quHodka: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Drivers.DriverName, Cars.CarName, Expeditors.ExpeditorNam' +
        'e ,'
      
        '          TipCars.CarWeight, TipCars.CarLength, TipCars.CarWidth' +
        ', TipCars.CarHeight '
      
        '          ,%DataBasename.[dbo].[GetHodkaWeight](HodkaM.HodkaNo) ' +
        ' WeightOfAllGoodsInCar,'
      
        '          Cars.Tonnage LoadCapacity, Cars.ParkingAddress, Carrie' +
        'rs.CarrierName, Carriers.OKPO CarrierOKPO'
      ''
      'from %DataBasename.dbo.HodkaD HodkaD,'
      '        %DataBasename.dbo.HodkaM HodkaM left outer join'
      
        '        %DataBasename.dbo.Drivers Drivers on HodkaM.DriverNo=Dri' +
        'vers.DriverNo'
      
        '                   left outer join %DataBasename.dbo.Cars Cars o' +
        'n HodkaM.CarNo=Cars.CarNo'
      
        '                   left outer join %DataBasename.dbo.Expeditors ' +
        'Expeditors on HodkaM.ExpeditorNo=Expeditors.ExpeditorNo'
      
        '                   left outer join %DataBasename.dbo.Carriers Ca' +
        'rriers on HodkaM.CarrierNo=Carriers.CarrierNo'
      
        '                   left outer join %DataBasename.dbo.TipCars Tip' +
        'Cars on TipCars.TipNo=Cars.TipNo'
      ''
      'where HodkaD.NaklNo=:NaklNo and'
      '      HodkaM.HodkaNo=HodkaD.HodkaNo'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBasename'
        ParamType = ptInput
        Value = 'b2_kh'
      end>
    Left = 136
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quHodkaDriverName: TStringField
      FieldName = 'DriverName'
      FixedChar = True
      Size = 50
    end
    object quHodkaCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object quHodkaExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quHodkaCarWeight: TIntegerField
      FieldName = 'CarWeight'
    end
    object quHodkaCarLength: TBCDField
      FieldName = 'CarLength'
      Precision = 10
      Size = 2
    end
    object quHodkaCarWidth: TBCDField
      FieldName = 'CarWidth'
      Precision = 10
      Size = 2
    end
    object quHodkaCarHeight: TBCDField
      FieldName = 'CarHeight'
      Precision = 10
      Size = 2
    end
    object quHodkaWeightOfAllGoodsInCar: TBCDField
      FieldName = 'WeightOfAllGoodsInCar'
      Precision = 10
    end
    object quHodkaLoadCapacity: TBCDField
      FieldName = 'LoadCapacity'
      Precision = 10
      Size = 3
    end
    object quHodkaParkingAddress: TStringField
      FieldName = 'ParkingAddress'
      FixedChar = True
      Size = 100
    end
    object quHodkaCarrierName: TStringField
      FieldName = 'CarrierName'
      Size = 50
    end
    object quHodkaCarrierOKPO: TStringField
      FieldName = 'CarrierOKPO'
      Size = 10
    end
  end
  object quGetPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from %DataBasename.dbo.Post'
      'where PostNo=:PostNo'
      ''
      ''
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBasename'
        ParamType = ptInput
        Value = 'b2_kh'
      end>
    Left = 432
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
  end
  object quSelf: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Post.NameLong,Post.OKPO,Post.Address,AddressPost.Address ' +
        'AddressFact, RS, NameBank, MFO,Post.TipNDS'
      'from %DataBasename.dbo.Post Post left outer join '
      '        %DataBasename.dbo.AddressPost AddressPost '
      
        '          on Post.PostNo=AddressPost.PostNo and AddressPost.Addr' +
        'essNo=(select Min(AddressNo) from AddressPost where PostNo=Post.' +
        'PostNo )'
      'where Post.PostNo=:PostNo'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBasename'
        ParamType = ptInput
        Value = 'b2_kh'
      end>
    Left = 216
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end>
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    Filter = 'Kol > 0'
    Filtered = True
    SQL.Strings = (
      'select CONVERT(SmallInt,1) TipOrd,'
      '       Rashod.TovarNo,'
      '       CASE WHEN NaklR.DateNakl >= dbo.[DayChangeCalcSumNaklR]()'
      '            THEN CONVERT(Decimal(18,3),SUM(KolFull))'
      '            ELSE CONVERT(Decimal(18,3),SUM(Kol))'
      '       END  Kol,'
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
      '       NameTovarFull NameTovar,'
      '       EdIzm,'
      '       Liters,'
      '       KolPerPak,'
      '       VidName,'
      '       Sertificat,'
      '       MIN(RasNo),'
      '       SUM(Kol*Weight) Weight,'
      '       DateSertificat,'
      '       NaklR.Nom,'
      '       NaklR.DateNakl'
      
        'from %DataBasename.dbo.Rashod Rashod,%DataBasename.dbo.NaklR Nak' +
        'lR,'
      
        '        %DataBasename.dbo.Tovar Tovar left outer join %DataBasen' +
        'ame.dbo.VidTov  VidTov on (VidTov.VidNo=Tovar.VidNo),'
      '        %DataBasename.dbo.TipNDS TipNDS'
      'where (Rashod.NaklNo=:NaklNo) and'
      '      (Rashod.NaklNo=NaklR.NaklNo) and'
      '      (Tovar.TovarNo=Rashod.TovarNo) and'
      '      (Rashod.TipNDS = TipNDS.TipNDS)'
      
        'group by NaklR.Buh,NaklR.DateNakl,Rashod.TovarNo,Rashod.TovarTip' +
        ',PriceOut,Rashod.BasePrice,NameTovarFull,EdIzm,VidName,KolPerPak' +
        ',Liters,'
      
        '          Sertificat, TipNDSValue,Weight, DateSertificat, NaklR.' +
        'Nom, NaklR.DateNakl'
      ''
      'union all    -- '#1087#1088#1086#1076#1072#1078#1085#1072#1103' '#1090#1072#1088#1072
      'select CONVERT(SmallInt,2) TipOrd,'
      '       RashodTara.TaraNo,'
      '       CASE WHEN NaklR.DateNakl >= dbo.[DayChangeCalcSumNaklR]()'
      '            THEN CONVERT(Decimal(18,3),SUM(KolFull))'
      '            ELSE CONVERT(Decimal(18,3),SUM(Kol))'
      '       END  Kol,'
      '       RashodTara.Price PriceOut,'
      
        '       cast(RashodTara.Price/(100+TipNDS.TipNDSValue)*100 as flo' +
        'at) PriceWithOutNDS,'
      '       Tara.NameTara,'
      '       NULL EdIzm,'
      '       NULL Liters,'
      '       NULL KolPerPak,'
      '       NULL VidName,'
      '       CONVERT(VarChar(60),NULL) Sertificat,'
      '       MIN(RasNo),'
      '       0 Weight, null,'
      '       NaklR.Nom,'
      '       NaklR.DateNakl'
      
        'from %DataBasename.dbo.NaklR NaklR,%DataBasename.dbo.RashodTara ' +
        'Rashodtara,'
      
        '        %DataBasename.dbo.Tara Tara, %DataBasename.dbo.TipNDS Ti' +
        'pNDS'
      'where RashodTara.NaklNo=:NaklNo and'
      '      NaklR.NaklNo=RashodTara.NaklNo and'
      '      RashodTara.TaraNo=Tara.TaraNo  and'
      '      RashodTara.TipNDS = TipNDS.TipNDS and'
      '      RashodTara.TipTara=3'
      
        'group by NaklR.DateNakl,RashodTara.TaraNo,RashodTara.Price,Tara.' +
        'NameTara, RashodTara.TipTara, TipNDSValue, NaklR.Nom, NaklR.Date' +
        'Nakl'
      ''
      'union all    --  '#1074#1086#1079#1074#1088#1072#1090#1085#1072#1103' '#1090#1072#1088#1072
      'select CONVERT(SmallInt,3) TipOrd,'
      '       RashodTara.TaraNo,'
      '       CONVERT(Decimal(18,3),SUM(KolFull)) Kol,'
      '       RashodTara.Price PriceOut,'
      '       cast(RashodTara.Price as Float) PriceWithOutNDS,'
      '       Tara.NameTara,'
      '       NULL EdIzm,'
      '       NULL Liters,'
      '       NULL KolPerPak,'
      '       NULL VidName,'
      '       CONVERT(VarChar(60),NULL) Sertificat,'
      '       MIN(RasNo),'
      '       0 Weight, null,'
      '       NaklR.Nom,'
      '       NaklR.DateNakl'
      
        'from %DataBasename.dbo.NaklR NaklR,%DataBasename.dbo.RashodTara ' +
        'Rashodtara,'
      
        '        %DataBasename.dbo.Tara Tara, %DataBasename.dbo.TipNDS Ti' +
        'pNDS'
      'where RashodTara.NaklNo=:NaklNo and'
      '      NaklR.NaklNo=RashodTara.NaklNo and'
      '      RashodTara.TaraNo=Tara.TaraNo  and'
      '      RashodTara.TipNDS = TipNDS.TipNDS and'
      '      RashodTara.TipTara=1'
      
        'group by NaklR.DateNakl,RashodTara.TaraNo,RashodTara.Price,Tara.' +
        'NameTara, RashodTara.TipTara, TipNDSValue, NaklR.Nom, NaklR.Date' +
        'Nakl'
      ''
      'order by TipOrd,MIN(RasNo)'
      ''
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'DataBasename'
        ParamType = ptInput
        Value = 'b2_kh'
      end>
    Left = 288
    Top = 64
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
    object quRashodTipOrd: TSmallintField
      FieldName = 'TipOrd'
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
      Size = 70
    end
    object quRashodEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quRashodLiters: TBCDField
      FieldName = 'Liters'
      Precision = 18
      Size = 3
    end
    object quRashodKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quRashodVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quRashodSertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quRashodCOLUMN12: TSmallintField
      FieldName = 'COLUMN12'
    end
    object quRashodWeight: TBCDField
      FieldName = 'Weight'
      Precision = 32
      Size = 6
    end
    object quRashodDateSertificat: TDateTimeField
      FieldName = 'DateSertificat'
    end
    object quRashodNom: TIntegerField
      FieldName = 'Nom'
    end
    object quRashodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
  end
end
