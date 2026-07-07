object fmGetKoreshokNo: TfmGetKoreshokNo
  Left = 529
  Top = 394
  Width = 271
  Height = 176
  Caption = #1047#1072#1082#1088#1099#1090#1100' '#1073#1083#1072#1085#1082'-'#1082#1086#1088#1077#1096#1086#1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxLabel1: TRxLabel
    Left = 11
    Top = 13
    Width = 79
    Height = 13
    Caption = #1042#1074#1077#1076#1080#1090#1077' '#1085#1086#1084#1077#1088
  end
  object DBText1: TDBText
    Left = 16
    Top = 40
    Width = 241
    Height = 17
    DataField = 'NameNote'
    DataSource = dsSelKoreshok
  end
  object DBText2: TDBText
    Left = 56
    Top = 72
    Width = 201
    Height = 17
    DataField = 'DateKoreshok'
    DataSource = dsSelKoreshok
  end
  object RxSpinEdit1: TRxSpinEdit
    Left = 103
    Top = 10
    Width = 114
    Height = 21
    TabOrder = 0
    OnExit = RxSpinEdit1Exit
  end
  object BitBtn1: TBitBtn
    Left = 75
    Top = 109
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 171
    Top = 109
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
  object StaticTextDate: TStaticText
    Left = 16
    Top = 72
    Width = 30
    Height = 17
    Caption = #1044#1072#1090#1072
    TabOrder = 3
    Visible = False
  end
  object quSelKoreshok: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Sotrud.SotrudName,  Koreshok.DateKoreshok,'
      'case '
      
        '    when Koreshok.SotrudTip=1 then '#39#1052#1077#1085#1077#1076#1078#1077#1088':  '#39'+Sotrud.SotrudNa' +
        'me'
      '    when Koreshok.SotrudTip=2 then '#39#1069#1082#1089#1087#1077#1076#1080#1094#1080#1103#39
      
        'end NameNote, Koreshok.KoreshokNo, Koreshok.SotrudTip,Koreshok.S' +
        'otrudNo,'
      'case '
      '    when Koreshok.SotrudTip=1 then '#39#1052#1077#1085#1077#1076#1078#1077#1088#39
      '    when Koreshok.SotrudTip=2 then '#39#1069#1082#1089#1087#1077#1076#1080#1090#1086#1088#39
      'end TipName'
      'FROM Koreshok, Sotrud '
      'WHERE Koreshok.SotrudNo = Sotrud.SotrudNo and'
      '               Koreshok.KoreshokNo = :KoreshokNo and'
      '               Koreshok.Condition = 1')
    Left = 184
    Top = 64
    ParamData = <
      item
        DataType = ftInteger
        Name = 'KoreshokNo'
        ParamType = ptInput
        Value = '1'
      end>
    object quSelKoreshokSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quSelKoreshokDateKoreshok: TDateTimeField
      FieldName = 'DateKoreshok'
    end
    object quSelKoreshokNameNote: TStringField
      FieldName = 'NameNote'
      FixedChar = True
      Size = 40
    end
    object quSelKoreshokKoreshokNo: TIntegerField
      FieldName = 'KoreshokNo'
    end
    object quSelKoreshokSotrudTip: TSmallintField
      FieldName = 'SotrudTip'
    end
    object quSelKoreshokSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
    end
    object quSelKoreshokTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 10
    end
  end
  object dsSelKoreshok: TDataSource
    DataSet = quSelKoreshok
    Left = 176
    Top = 32
  end
end
