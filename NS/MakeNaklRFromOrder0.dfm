object fmMakeNaklRFromOrder: TfmMakeNaklRFromOrder
  Left = 98
  Top = 119
  Width = 544
  Height = 375
  Caption = 'fmMakeNaklRFromOrder'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object quOrderM: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select PostNo,AddressNo,ServiceNo,Buh,SotrudNo,DateNakl,Discount' +
        'CardNo,TipTaraW,'
      '       SummaBonus, FromKPK, DateOpl1, DateOpl2,TipNo'
      'from OrderM'
      'where NaklNo=:NaklNo'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 64
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quOrderMPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.OrderM.PostNo'
    end
    object quOrderMAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.OrderM.AddressNo'
    end
    object quOrderMServiceNo: TSmallintField
      FieldName = 'ServiceNo'
      Origin = 'BASE.OrderM.ServiceNo'
    end
    object quOrderMBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.OrderM.Buh'
    end
    object quOrderMSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.OrderM.SotrudNo'
    end
    object quOrderMDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.OrderM.DateNakl'
    end
    object quOrderMDiscountCardNo: TStringField
      FieldName = 'DiscountCardNo'
      Origin = 'BASE.OrderM.DiscountCardNo'
      FixedChar = True
      Size = 14
    end
    object quOrderMTipTaraW: TSmallintField
      FieldName = 'TipTaraW'
      Origin = 'BASE.OrderM.TipTaraW'
    end
    object quOrderMSummaBonus: TBCDField
      FieldName = 'SummaBonus'
      Origin = 'BASE.OrderM.SummaBonus'
      Precision = 18
      Size = 2
    end
    object quOrderMFromKPK: TBooleanField
      FieldName = 'FromKPK'
      Origin = 'BASE.OrderM.FromKPK'
    end
    object quOrderMDateOpl1: TDateTimeField
      FieldName = 'DateOpl1'
      Origin = 'BASE.OrderM.DateOpl1'
    end
    object quOrderMDateOpl2: TDateTimeField
      FieldName = 'DateOpl2'
      Origin = 'BASE.OrderM.DateOpl2'
    end
    object quOrderMTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.OrderM.TipNo'
    end
  end
  object quOrderD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select RasNo,TovarNo,KolToNakl,KolToNaklB,ColnPrice,SurPrice,Tov' +
        'arTip,PriceOut'
      'from OrderD'
      'where NaklNo=:NaklNo'
      ' '
      ' '
      ' ')
    Left = 128
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quOrderDRasNo: TSmallintField
      FieldName = 'RasNo'
      Origin = 'BASE.OrderD.RasNo'
    end
    object quOrderDTovarNo: TSmallintField
      FieldName = 'TovarNo'
      Origin = 'BASE.OrderD.TovarNo'
    end
    object quOrderDColnPrice: TBCDField
      FieldName = 'ColnPrice'
      Origin = 'BASE.OrderD.ColnPrice'
      Precision = 18
      Size = 2
    end
    object quOrderDKolToNakl: TBCDField
      FieldName = 'KolToNakl'
      Origin = 'BASE.OrderD.KolToNakl'
      Precision = 18
      Size = 3
    end
    object quOrderDKolToNaklB: TBCDField
      FieldName = 'KolToNaklB'
      Origin = 'BASE.OrderD.KolToNaklB'
      Precision = 18
      Size = 3
    end
    object quOrderDSurPrice: TBCDField
      FieldName = 'SurPrice'
      Origin = 'BASE.OrderD.SurPrice'
      Precision = 18
      Size = 2
    end
    object quOrderDTovarTip: TSmallintField
      FieldName = 'TovarTip'
      Origin = 'BASE.OrderD.TovarTip'
    end
    object quOrderDPriceOut: TBCDField
      FieldName = 'PriceOut'
      Origin = 'BASE.OrderD.PriceOut'
      Precision = 18
      Size = 6
    end
  end
  object quRashod: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into Rashod'
      
        ' ( NaklNo, RasNo, TovarNo, Kol, PriceOut, BasePrice, PriceIn, Pr' +
        'iceOutFirst, SurPrice, SkladNo, ColnPrice, TovarTip, PartyNo, Ti' +
        'pNDS)'
      'values'
      
        ' (:NaklNo,:RasNo,:TovarNo,:Kol,:PriceOut,:BasePrice,:PriceIn,:Pr' +
        'iceOutFirst,:SurPrice,:SkladNo,:ColnPrice,:TovarTip,:PartyNo, :T' +
        'ipNDS)'
      ''
      ' '
      ' ')
    Left = 128
    Top = 112
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'NaklNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'RasNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Kol'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceOut'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'BasePrice'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceIn'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PriceOutFirst'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SurPrice'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'SkladNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'ColnPrice'
        ParamType = ptUnknown
      end
      item
        DataType = ftSmallint
        Name = 'TovarTip'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'PartyNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'TipNDS'
        ParamType = ptInput
      end>
  end
  object spGetOstatokForRashod: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetOstatokForRashod'
    Left = 240
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftSmallint
        Name = '@TovarNo'
        ParamType = ptInput
      end
      item
        DataType = ftBCD
        Name = '@Kol'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Buh'
        ParamType = ptInput
      end>
    object spGetOstatokForRashodSkladNo: TSmallintField
      FieldName = 'SkladNo'
    end
    object spGetOstatokForRashodKol: TBCDField
      FieldName = 'Kol'
      Precision = 10
      Size = 3
    end
    object spGetOstatokForRashodPartyNo: TStringField
      FieldName = 'PartyNo'
      FixedChar = True
    end
    object spGetOstatokForRashodPriceIn: TBCDField
      FieldName = 'PriceIn'
      Precision = 18
      Size = 6
    end
    object spGetOstatokForRashodSurPriceIn: TBCDField
      FieldName = 'SurPriceIn'
      Precision = 18
    end
  end
  object quTovar: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from Tovar'
      'where Tovar.TovarNo=:TovarNo '
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 240
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'TovarNo'
        ParamType = ptInput
      end>
  end
  object spSetDiscountColnPrice: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SetDiscountColnPrice'
    Left = 408
    Top = 22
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
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 64
    Top = 112
  end
  object spSelectNaklTaraFromOrder: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectNaklTaraFromOrder'
    Left = 408
    Top = 80
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@Nakl1No'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftInteger
        Name = '@Nakl2No'
        ParamType = ptInput
        Value = '0'
      end>
    object spSelectNaklTaraFromOrderTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object spSelectNaklTaraFromOrderKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object spSelectNaklTaraFromOrderNameTara: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object spSelectNaklTaraFromOrderCountKol: TBCDField
      FieldName = 'CountKol'
      Precision = 32
      Size = 3
    end
    object spSelectNaklTaraFromOrderKolPak: TBCDField
      FieldName = 'KolPak'
      Precision = 32
      Size = 0
    end
  end
  object spMakeNaklTaraFromOrder: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.MakeNaklTaraFromOrder'
    Left = 408
    Top = 136
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@Nakl1No'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftInteger
        Name = '@Nakl2No'
        ParamType = ptInput
        Value = '0'
      end
      item
        DataType = ftInteger
        Name = '@UserNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = '@TipDoc'
        ParamType = ptInput
      end>
    object SmallintField1: TSmallintField
      FieldName = 'TaraNo'
    end
    object BCDField1: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object StringField1: TStringField
      FieldName = 'NameTara'
      FixedChar = True
      Size = 30
    end
    object BCDField2: TBCDField
      FieldName = 'CountKol'
      Precision = 32
      Size = 3
    end
    object BCDField3: TBCDField
      FieldName = 'KolPak'
      Precision = 32
      Size = 0
    end
  end
  object quExistsPakTaraInNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Count(*) C'
      'FROM  Tara, RashodTara'
      'WHERE RashodTara.NaklNo = :NaklNo and'
      '               RashodTara.TaraNo = Tara.TaraNo and'
      '               Tara.TipNo = 2')
    Left = 408
    Top = 200
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '0'
      end>
    object quExistsPakTaraInNaklRC: TIntegerField
      FieldName = 'C'
    end
  end
  object quExistsPakTaraInOtherNaklR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Count(*) C'
      'FROM DocToDoc'
      'WHERE DocToDoc.TipDocMNo = 2  and'
      '      DocToDoc.TipDocDNo = 2  and'
      '      DocToDoc.DocMNo = :NaklNo')
    Left = 408
    Top = 256
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '0'
      end>
    object quExistsPakTaraInOtherNaklRC: TIntegerField
      FieldName = 'C'
    end
  end
  object quExistsOrder: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT CASE WHEN EXISTS(SELECT NaklNo FROM OrderD WHERE KolToNak' +
        'l > 0 and NaklNo = :NaklNo)'
      '            THEN 1'
      '            ELSE 0'
      '       END ExistsW,'
      
        '       CASE WHEN EXISTS(SELECT NaklNo FROM OrderD WHERE KolToNak' +
        'lB > 0 and NaklNo = :NaklNo)'
      '            THEN 1'
      '            ELSE 0'
      '       END ExistsB')
    Left = 168
    Top = 184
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
    object quExistsOrderExistsW: TIntegerField
      FieldName = 'ExistsW'
    end
    object quExistsOrderExistsB: TIntegerField
      FieldName = 'ExistsB'
    end
  end
end
