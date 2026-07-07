object fmSelectPrinter: TfmSelectPrinter
  Left = 784
  Top = 556
  Width = 240
  Height = 182
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1087#1088#1080#1085#1090#1077#1088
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
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 8
    Width = 217
    Height = 81
    Caption = #1058#1080#1087#1099' '#1087#1088#1080#1085#1090#1077#1088#1086#1074
    Items.Strings = (
      #1052#1072#1090#1088#1080#1095#1085#1099#1081
      #1051#1072#1079#1077#1088#1085#1099#1081)
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 32
    Top = 112
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 136
    Top = 112
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
end
