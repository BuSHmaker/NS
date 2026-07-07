object fmEditKolForRashod: TfmEditKolForRashod
  Left = 291
  Top = 110
  BorderStyle = bsDialog
  Caption = #1055#1088#1086#1076#1072#1078#1072
  ClientHeight = 154
  ClientWidth = 459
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
    Top = 0
    Width = 459
    Height = 113
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 16
      Width = 76
      Height = 13
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object Label2: TLabel
      Left = 24
      Top = 56
      Width = 59
      Height = 13
      Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
    end
    object ceKol: TCurrencyEdit
      Left = 24
      Top = 72
      Width = 121
      Height = 21
      AutoSize = False
      DecimalPlaces = 3
      DisplayFormat = '0.###'
      TabOrder = 0
    end
    object teNameTovar: TEdit
      Left = 24
      Top = 32
      Width = 409
      Height = 21
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 113
    Width = 459
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      459
      41)
    object bbOk: TBitBtn
      Left = 291
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 371
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
