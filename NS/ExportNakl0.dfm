object fmExportNakl: TfmExportNakl
  Left = 109
  Top = 125
  Width = 544
  Height = 375
  Caption = 'fmExportNakl'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 16
    Top = 16
    Width = 153
    Height = 257
    Caption = #1069#1082#1089#1087#1086#1088#1090' NaklR '#1076#1083#1103' '#1057#1072#1083#1090#1086#1074' '#1061#1083#1077#1073
    TabOrder = 0
  end
  object quNaklRSaltov: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.OKPO,'
      '       NaklR.DateNakl,'
      '       NaklR.Nom,'
      '       NaklR.AddressNo,'
      '       AddressPost.Address,'
      '       Tovar.BarCode,'
      '       Tovar.NameTovar,'
      '       Tovar.EdIzm,'
      '       Tovar.KolPerPak,'
      '       Rashod.PriceOut,'
      '       Rashod.Kol'
      'from NaklR,Rashod,Tovar,Post,AddressPost'
      'where NaklR.NaklNo in %NaklS and'
      '      NaklR.NaklNo=Rashod.NaklNo and'
      '      NaklR.PostNo=AddressPost.PostNo and'
      '      NaklR.AddressNo=AddressPost.AddressNo and'
      '      Rashod.TovarNo=Tovar.TovarNo and'
      '      Post.PostNo=:FirmNo'
      'order by NaklR.NaklNo,Rashod.RasNo      ')
    Macros = <
      item
        DataType = ftString
        Name = 'NaklS'
        ParamType = ptInput
        Value = '(1,2)'
      end>
    Left = 40
    Top = 48
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'FirmNo'
        ParamType = ptInput
      end>
    object quNaklRSaltovOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quNaklRSaltovDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRSaltovNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRSaltovAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRSaltovBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quNaklRSaltovNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quNaklRSaltovEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quNaklRSaltovKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quNaklRSaltovPriceOut: TBCDField
      FieldName = 'PriceOut'
      Precision = 18
      Size = 6
    end
    object quNaklRSaltovKol: TBCDField
      FieldName = 'Kol'
      Precision = 18
      Size = 3
    end
    object quNaklRSaltovAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
  end
  object taSH: TTable
    TableName = 'SH.DBF'
    Left = 40
    Top = 112
    object taSHOKPO: TStringField
      FieldName = 'OKPO'
      Size = 12
    end
    object taSHDATE: TDateField
      FieldName = 'DATE'
    end
    object taSHNTTN: TStringField
      FieldName = 'NTTN'
    end
    object taSHTTID: TStringField
      FieldName = 'TTID'
    end
    object taSHTTNAME: TStringField
      FieldName = 'TTNAME'
      Size = 100
    end
    object taSHIZDID: TStringField
      FieldName = 'IZDID'
    end
    object taSHIZDNAME: TStringField
      FieldName = 'IZDNAME'
      Size = 100
    end
    object taSHEDIZM: TStringField
      FieldName = 'EDIZM'
      Size = 10
    end
    object taSHKVOINPAK: TFloatField
      FieldName = 'KVOINPAK'
    end
    object taSHPRICE: TFloatField
      FieldName = 'PRICE'
    end
    object taSHKVO: TFloatField
      FieldName = 'KVO'
    end
    object taSHSUMMA: TFloatField
      FieldName = 'SUMMA'
    end
    object taSHSUMMANDS: TFloatField
      FieldName = 'SUMMANDS'
    end
  end
  object SaveDialog1: TSaveDialog
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 40
    Top = 184
  end
end
