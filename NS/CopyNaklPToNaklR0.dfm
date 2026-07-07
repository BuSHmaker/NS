object fmCopyNaklPToNaklR: TfmCopyNaklPToNaklR
  Left = 480
  Top = 363
  Width = 544
  Height = 375
  Caption = 'fmCopyNaklPToNaklR'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object quNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklNo,Nom,PostNo,DateNakl,SkladNo,Buh,ServiceNo,VidNaklN' +
        'o,TipTara,OtdelNoTara'
      'from NaklP'
      'where NaklNo=:NaklNo')
    Left = 48
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quNaklPNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklP.NaklNo'
    end
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklP.Nom'
    end
    object quNaklPPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklP.PostNo'
    end
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklP.DateNakl'
    end
    object quNaklPSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.NaklP.SkladNo'
    end
    object quNaklPBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.NaklP.Buh'
    end
    object quNaklPServiceNo: TSmallintField
      FieldName = 'ServiceNo'
      Origin = 'BASE.NaklP.ServiceNo'
    end
    object quNaklPVidNaklNo: TSmallintField
      FieldName = 'VidNaklNo'
      Origin = 'BASE.NaklP.VidNaklNo'
    end
    object quNaklPTipTara: TSmallintField
      FieldName = 'TipTara'
      Origin = 'BASE.NaklP.TipTara'
    end
    object quNaklPOtdelNoTara: TSmallintField
      FieldName = 'OtdelNoTara'
      Origin = 'BASE.NaklP.OtdelNoTara'
    end
  end
  object quPrihod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into Rashod'
      
        ' (NaklNo,RasNo,TovarNo,Kol,PriceOut,PriceIn,BasePrice,PriceOutFi' +
        'rst,SurPrice,SkladNo,TovarTip,ColnPrice,PartyNo,TipNDS)'
      ' select :NaklR_NaklNo,'
      '        Prihod.PrihNo,'
      '        Prihod.TovarNo,'
      '        Prihod.Kol,'
      '        Prihod.Price,'
      '        Prihod.Price,'
      '        Tovar.Price1,'
      '        Prihod.Price,'
      '        Tovar.SurPrice1,'
      '        :SkladNo,'
      '        Tovar.Tip,'
      '        -1,'
      '        Prihod.PartyNo,'
      '        Prihod.TipNDS'
      'from Prihod,Tovar'
      'where Prihod.NaklNo=:NaklP_NaklNo and'
      '      Prihod.TovarNo=Tovar.TovarNo'
      ''
      ''
      ''
      ' '
      ' ')
    Left = 48
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklR_NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'SkladNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'NaklP_NaklNo'
        ParamType = ptInput
      end>
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 136
    Top = 72
  end
  object quPrihodTara: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into RashodTara'
      ' (NaklNo,RasNo,TaraNo,Kol,Price,TipTara,TipNDS)'
      'select :NaklR_NaklNo,'
      '        PrihodTara.PrihNo,'
      '        PrihodTara.TaraNo,'
      '        PrihodTara.Kol,'
      '        PrihodTara.Price,'
      '        NaklP.TipTara,'
      '        PrihodTara.TipNDS'
      'from PrihodTara,NaklP'
      'where NaklP.NaklNo=:NaklP_NaklNo and'
      '      NaklP.NaklNo=PrihodTara.NaklNo'
      ' '
      ' ')
    Left = 48
    Top = 184
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'NaklR_NaklNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'NaklP_NaklNo'
        ParamType = ptUnknown
      end>
  end
  object quSelectRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Rashod.NaklNo, Rashod.RasNo, Rashod.TovarNo, Rashod.Kol,'
      'Rashod.KolBreak, Rashod.KolOpl, Rashod.PriceOut, Rashod.PriceIn,'
      
        'Rashod.BasePrice, Rashod.PriceOutFirst, ISNULL(InfoParty.SurPric' +
        'eIn,0) SurPrice,'
      'Rashod.SkladNo, Rashod.TovarTip, Rashod.KolAdd, Rashod.KolSub,'
      
        'Rashod.ColnPrice, Rashod.ExpireDate, Rashod.PartyNo, Rashod.TipN' +
        'DS'
      
        'FROM %NameDataBase.dbo.Rashod Rashod, %NameDataBase.dbo.InfoPart' +
        'y InfoParty'
      'WHERE Rashod.NaklNo  = :NaklNo             AND'
      '      Rashod.TovarNo = InfoParty.TovarNo   AND'
      '      Rashod.PartyNo = InfoParty.PartyNo'
      '')
    Macros = <
      item
        DataType = ftString
        Name = 'NameDataBase'
        ParamType = ptInput
        Value = 'Bir_KH'
      end>
    Left = 360
    Top = 128
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quSelectRashodNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quSelectRashodRasNo: TSmallintField
      FieldName = 'RasNo'
    end
    object quSelectRashodTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quSelectRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quSelectRashodKolBreak: TBCDField
      FieldName = 'KolBreak'
      Precision = 18
      Size = 3
    end
    object quSelectRashodKolOpl: TBCDField
      FieldName = 'KolOpl'
      Precision = 18
      Size = 3
    end
    object quSelectRashodPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quSelectRashodPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 18
      Size = 6
    end
    object quSelectRashodBasePrice: TBCDField
      FieldName = 'BasePrice'
      Precision = 18
      Size = 6
    end
    object quSelectRashodPriceOutFirst: TBCDField
      FieldName = 'PriceOutFirst'
      Precision = 18
      Size = 6
    end
    object quSelectRashodSurPrice: TBCDField
      FieldName = 'SurPrice'
      Precision = 18
    end
    object quSelectRashodSkladNo: TSmallintField
      FieldName = 'SkladNo'
    end
    object quSelectRashodTovarTip: TSmallintField
      FieldName = 'TovarTip'
    end
    object quSelectRashodKolAdd: TBCDField
      FieldName = 'KolAdd'
      Precision = 18
      Size = 3
    end
    object quSelectRashodKolSub: TBCDField
      FieldName = 'KolSub'
      Precision = 18
      Size = 3
    end
    object quSelectRashodColnPrice: TSmallintField
      FieldName = 'ColnPrice'
    end
    object quSelectRashodExpireDate: TDateTimeField
      FieldName = 'ExpireDate'
    end
    object quSelectRashodPartyNo: TStringField
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object quSelectRashodTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
  end
  object quInsertPrihod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'INSERT INTO [Prihod]([NaklNo], [PrihNo], [TovarNo], [Kol],'
      '[KolBreak], [Price], [NDS], [PriceOut], [PriceOut3],'
      '[ExpDate], [SurPriceIn], [PartyNo], [TaraNo], [TipNDS])'
      
        'VALUES(:NaklNo, :PrihNo, :TovarNo, :Kol, :KolBreak, :Price, :NDS' +
        ', :PriceOut, :PriceOut3, '
      'null, :SurPriceIn, :PartyNo,null, :TipNDS)'
      ' ')
    Left = 272
    Top = 112
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'PrihNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Kol'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'KolBreak'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Price'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'NDS'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PriceOut'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PriceOut3'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'SurPriceIn'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = 'PartyNo'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'TipNDS'
        ParamType = ptUnknown
      end>
  end
end
