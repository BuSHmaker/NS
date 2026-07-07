object fmAct: TfmAct
  Left = 327
  Top = 143
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = 'fmAct'
  ClientHeight = 159
  ClientWidth = 495
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBText1: TDBText
    Left = 168
    Top = 32
    Width = 217
    Height = 17
    DataField = 'DateInsert'
    DataSource = dsHodkaA
  end
  object Label1: TLabel
    Left = 168
    Top = 16
    Width = 43
    Height = 13
    Caption = #1047#1072#1087#1080#1089#1072#1085
  end
  object Label2: TLabel
    Left = 168
    Top = 56
    Width = 63
    Height = 13
    Caption = #1055#1088#1080#1084#1077#1095#1072#1085#1080#1077
  end
  object bbOk: TBitBtn
    Left = 88
    Top = 120
    Width = 75
    Height = 25
    TabOrder = 0
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 312
    Top = 120
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkCancel
  end
  object rgTipAct: TDBRadioGroup
    Left = 16
    Top = 8
    Width = 145
    Height = 89
    Caption = #1058#1080#1087' '#1072#1082#1090#1072
    DataField = 'TipAct'
    DataSource = dsHodkaA
    TabOrder = 2
  end
  object bbDelete: TBitBtn
    Left = 200
    Top = 120
    Width = 81
    Height = 25
    Caption = #1059#1076#1072#1083#1080#1090#1100
    TabOrder = 3
    OnClick = bbDeleteClick
    Kind = bkNo
  end
  object deSpravka: TDBEdit
    Left = 168
    Top = 72
    Width = 313
    Height = 21
    DataField = 'Spravka'
    DataSource = dsHodkaA
    TabOrder = 4
  end
  object quTipAct: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT TipActNo, TipAct FROM TipAct')
    Left = 288
    Top = 72
    object quTipActTipActNo: TIntegerField
      FieldName = 'TipActNo'
      Origin = 'BASE.TipAct.TipActNo'
    end
    object quTipActTipAct: TStringField
      FieldName = 'TipAct'
      Origin = 'BASE.TipAct.TipAct'
      FixedChar = True
      Size = 50
    end
  end
  object dsHodkaA: TDataSource
    DataSet = quHodkaA
    Left = 344
    Top = 48
  end
  object quHodkaA: TQuery
    CachedUpdates = True
    BeforePost = quHodkaABeforePost
    BeforeDelete = quHodkaABeforeDelete
    OnNewRecord = quHodkaANewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT HodkaNo, DetailNo, TipAct, DateInsert, Spravka '
      'FROM HodkaA'
      'WHERE HodkaNo = :HodkaNo AND'
      '             DetailNo =   :DetailNo')
    UpdateObject = upHodkaA
    Left = 424
    Top = 56
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'DetailNo'
        ParamType = ptInput
      end>
    object quHodkaAHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
      Origin = 'BASE.HodkaA.HodkaNo'
    end
    object quHodkaADetailNo: TSmallintField
      FieldName = 'DetailNo'
      Origin = 'BASE.HodkaA.DetailNo'
    end
    object quHodkaATipAct: TSmallintField
      FieldName = 'TipAct'
      Origin = 'BASE.HodkaA.TipAct'
    end
    object quHodkaADateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'BASE.HodkaA.DateInsert'
    end
    object quHodkaASpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.HodkaA.Spravka'
      FixedChar = True
      Size = 200
    end
  end
  object upHodkaA: TUpdateSQL
    ModifySQL.Strings = (
      'update HodkaA'
      'set'
      '  HodkaNo = :HodkaNo,'
      '  DetailNo = :DetailNo,'
      '  TipAct = :TipAct,'
      '  DateInsert = :DateInsert,'
      '  Spravka = :Spravka'
      'where'
      '  HodkaNo = :OLD_HodkaNo and'
      '  DetailNo = :OLD_DetailNo')
    InsertSQL.Strings = (
      'insert into HodkaA'
      '  (HodkaNo, DetailNo, TipAct, DateInsert, Spravka)'
      'values'
      '  (:HodkaNo, :DetailNo, :TipAct, :DateInsert, :Spravka)')
    DeleteSQL.Strings = (
      'delete from HodkaA'
      'where'
      '  HodkaNo = :OLD_HodkaNo and'
      '  DetailNo = :OLD_DetailNo')
    Left = 440
    Top = 8
  end
end
