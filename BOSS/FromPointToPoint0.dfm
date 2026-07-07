object fmFromPointToPoint: TfmFromPointToPoint
  Left = 383
  Top = 201
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1042#1085#1091#1090#1088#1077#1085#1085#1077#1077' '#1087#1077#1088#1077#1084#1077#1097#1077#1085#1080#1077' '#1084#1077#1078#1076#1091' '#1092#1080#1083#1080#1072#1083#1072#1084#1080
  ClientHeight = 138
  ClientWidth = 390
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
  object Label1: TLabel
    Left = 32
    Top = 24
    Width = 66
    Height = 13
    Caption = #1054#1090#1087#1088#1072#1074#1080#1090#1077#1083#1100
  end
  object Label2: TLabel
    Left = 32
    Top = 58
    Width = 59
    Height = 13
    Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
  end
  object BitBtn1: TBitBtn
    Left = 96
    Top = 96
    Width = 75
    Height = 25
    TabOrder = 0
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 216
    Top = 96
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 1
    Kind = bkCancel
  end
  object cbFromPoints: TComboBox
    Left = 112
    Top = 24
    Width = 257
    Height = 21
    ItemHeight = 13
    TabOrder = 2
    Text = 'cbFromPoints'
  end
  object cbToPoints: TComboBox
    Left = 112
    Top = 56
    Width = 257
    Height = 21
    ItemHeight = 13
    TabOrder = 3
    Text = 'cbToPoints'
  end
  object quPoints: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from  points'
      'order by PointNo')
    Left = 248
    Top = 8
    object quPointsPointNo: TSmallintField
      FieldName = 'PointNo'
      Origin = 'BASE.points.PointNo'
    end
    object quPointsPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.points.PointName'
      FixedChar = True
      Size = 50
    end
  end
end
