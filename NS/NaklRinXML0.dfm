object fmNaklRinXML: TfmNaklRinXML
  Left = 339
  Top = 208
  Width = 348
  Height = 317
  Caption = 'fmNaklRinXML'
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
    Width = 313
    Height = 105
    Caption = 'NaklRinXML'
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 16
    Top = 136
    Width = 313
    Height = 129
    Caption = 'XMLToDemandD'
    TabOrder = 1
  end
  object quRashod: TADOQuery
    Connection = dmDataModule.ADOConnection
    Parameters = <
      item
        Name = 'NaklNo'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 0
      end>
    SQL.Strings = (
      
        'SELECT Post.OKPO, Rashod.RasNo, Tovar.NameTovar, Rashod.TovarNo,' +
        ' Rashod.Kol, Rashod.PriceOut'
      'FROM Rashod, NaklR, Post, Tovar'
      'WHERE Rashod.NaklNo =  NaklR.NaklNo AND'
      '             NaklR.PostNo = Post.PostNo      AND'
      '             Tovar.TovarNo = Rashod.TovarNo AND'
      '             NaklR.NaklNo = :NaklNo          ')
    Left = 48
    Top = 48
    object quRashodOKPO: TStringField
      FieldName = 'OKPO'
      Size = 10
    end
    object quRashodRasNo: TSmallintField
      FieldName = 'RasNo'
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
    object quRashodNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
  end
  object quNaklR: TADOQuery
    Connection = dmDataModule.ADOConnection
    Parameters = <
      item
        Name = 'NaklNo'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 0
      end>
    SQL.Strings = (
      
        'SELECT Post.OKPO, Post.Name, NaklR.Summa, NaklR.DateNakl, NaklR.' +
        'Nom'
      'FROM  NaklR, Post'
      'WHERE     NaklR.PostNo = Post.PostNo      AND'
      '                   NaklR.NaklNo = :NaklNo          ')
    Left = 120
    Top = 48
    object quNaklROKPO: TStringField
      FieldName = 'OKPO'
      Size = 10
    end
    object quNaklRName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = 'xml'
    Left = 208
    Top = 56
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'xml'
    Filter = '(*.xml) XML-'#1092#1072#1081#1083#1099'|*.xml'
    Left = 48
    Top = 176
  end
  object tbXML: TADOTable
    Left = 112
    Top = 176
  end
  object RxQuery1: TRxQuery
    Macros = <>
    Left = 216
    Top = 192
  end
end
