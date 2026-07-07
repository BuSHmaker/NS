object fmForLogistic: TfmForLogistic
  Left = 237
  Top = 114
  Width = 651
  Height = 455
  Caption = 'fmForLogistic'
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
    Width = 249
    Height = 161
    Caption = #1047#1072#1075#1088#1091#1079#1082#1072' '#1076#1086#1082#1091#1084#1077#1085#1090#1086#1074' '#1074' '#1082#1072#1088#1090#1091
    TabOrder = 0
  end
  object GroupBox2: TGroupBox
    Left = 272
    Top = 16
    Width = 193
    Height = 161
    Caption = #1042#1099#1075#1088#1091#1079#1082#1072' '#1076#1086#1082#1091#1084#1077#1085#1090#1086#1074' '#1080#1079' '#1082#1072#1088#1090#1099
    TabOrder = 1
  end
  object GroupBox3: TGroupBox
    Left = 24
    Top = 192
    Width = 193
    Height = 161
    Caption = #1059#1076#1072#1083#1077#1085#1080#1077' '#1093#1086#1076#1086#1082' '#1079#1072' '#1076#1077#1085#1100
    TabOrder = 2
  end
  object spSelectNaklToHodkaForLogistic: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.SelectNaklToHodkaForLogistic'
    Left = 96
    Top = 40
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@RegionNames'
        ParamType = ptInput
      end>
  end
  object spLoadFromLogistic: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.LoadFromLogistic'
    Left = 352
    Top = 32
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DateHodka'
        ParamType = ptInput
      end>
  end
  object spDeleteHodkaM: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DeleteHodkaM'
    Left = 96
    Top = 224
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftDateTime
        Name = '@DateHodka'
        ParamType = ptInput
      end>
  end
end
