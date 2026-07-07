object fmSelectDemand: TfmSelectDemand
  Left = 490
  Top = 218
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1042#1099#1073#1086#1088
  ClientHeight = 148
  ClientWidth = 267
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
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 145
    Height = 129
    TabOrder = 0
    object cbPeriod: TCheckBox
      Left = 16
      Top = 24
      Width = 97
      Height = 17
      Caption = #1087#1086' '#1076#1072#1090#1077
      TabOrder = 0
      OnClick = cbPeriodClick
    end
    object cbPoints: TCheckBox
      Left = 16
      Top = 56
      Width = 97
      Height = 17
      Caption = #1087#1086' '#1092#1080#1083#1080#1072#1083#1091
      TabOrder = 1
      OnClick = cbPointsClick
    end
    object cbPost: TCheckBox
      Left = 16
      Top = 88
      Width = 97
      Height = 17
      Caption = #1087#1086' '#1087#1072#1088#1090#1085#1077#1088#1091
      TabOrder = 2
      OnClick = cbPostClick
    end
  end
  object BitBtn1: TBitBtn
    Left = 168
    Top = 24
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 168
    Top = 72
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
end
