object fmEditFinCentre: TfmEditFinCentre
  Left = 262
  Top = 110
  ActiveControl = deFinCentreName
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1060#1080#1085'. '#1094#1077#1085#1090#1088
  ClientHeight = 104
  ClientWidth = 544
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
    Width = 544
    Height = 63
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 19
      Height = 13
      Caption = #1050#1086#1076
    end
    object Label2: TLabel
      Left = 96
      Top = 8
      Width = 76
      Height = 13
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    end
    object deFinCentreNo: TDBEdit
      Left = 16
      Top = 24
      Width = 65
      Height = 21
      TabStop = False
      Color = clBtnFace
      DataField = 'FinCentreNo'
      DataSource = dmDataModule.dsFinCentre
      ReadOnly = True
      TabOrder = 0
    end
    object deFinCentreName: TDBEdit
      Left = 96
      Top = 24
      Width = 433
      Height = 21
      AutoSelect = False
      DataField = 'FinCentreName'
      DataSource = dmDataModule.dsFinCentre
      TabOrder = 1
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 63
    Width = 544
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      544
      41)
    object bbOk: TBitBtn
      Left = 352
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      TabOrder = 0
      Kind = bkOK
    end
    object bb: TBitBtn
      Left = 440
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
