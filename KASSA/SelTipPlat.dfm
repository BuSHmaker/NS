object fmTipPlat1: TfmTipPlat1
  Left = 562
  Top = 348
  Width = 238
  Height = 222
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1090#1080#1087#1099' '#1087#1083#1072#1090#1077#1078#1077#1081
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 230
    Height = 137
    Align = alClient
    TabOrder = 0
    object CheckListBox1: TCheckListBox
      Left = 1
      Top = 1
      Width = 228
      Height = 135
      Align = alClient
      Color = clMenu
      ItemHeight = 13
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 137
    Width = 230
    Height = 51
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 34
      Top = 13
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 128
      Top = 13
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quTipPlatP: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT TipNo, TipName'
      'FROM TipPlatKassa')
    Macros = <>
    Left = 80
    Top = 40
    object quTipPlatPTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.TipPlat.TipNo'
    end
    object quTipPlatPTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.TipPlat.TipName'
      FixedChar = True
    end
  end
end
