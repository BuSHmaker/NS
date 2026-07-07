object fmSelectTipReason: TfmSelectTipReason
  Left = 392
  Top = 199
  Width = 233
  Height = 170
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = #1058#1080#1087
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 104
    Width = 225
    Height = 39
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 25
      Top = 6
      Width = 76
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 123
      Top = 6
      Width = 76
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 225
    Height = 104
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 2
    Caption = 'Panel2'
    TabOrder = 1
    object ScrollBox1: TScrollBox
      Left = 4
      Top = 4
      Width = 217
      Height = 96
      Align = alClient
      BorderStyle = bsNone
      TabOrder = 0
    end
  end
  object quReason: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select CONVERT(SmallInt, 0)  TipNo, CONVERT(VarChar(30), '#39#1058#1080#1087' '#1085#1077 +
        ' '#1087#1088#1086#1089#1090#1072#1074#1083#1077#1085#39') ReasonName'
      'UNION ALL'
      'select TipNo, TipName'
      'from TipReason'
      'order by TipNo'
      '')
    Left = 68
    Top = 52
    object quReasonTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object quReasonReasonName: TStringField
      FieldName = 'ReasonName'
      FixedChar = True
      Size = 30
    end
  end
end
