object fmEditDelayGroup: TfmEditDelayGroup
  Left = 102
  Top = 68
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1043#1088#1091#1087#1087#1072' '#1086#1090#1089#1088#1086#1095#1082#1080
  ClientHeight = 140
  ClientWidth = 363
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
    Width = 363
    Height = 99
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label2: TLabel
      Left = 16
      Top = 8
      Width = 35
      Height = 13
      Caption = #1043#1088#1091#1087#1087#1072
    end
    object Label3: TLabel
      Left = 72
      Top = 8
      Width = 89
      Height = 13
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1075#1088#1091#1087#1087#1099
    end
    object Label4: TLabel
      Left = 16
      Top = 48
      Width = 149
      Height = 13
      Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1087#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102' '#1073#1072#1085#1082
      WordWrap = True
    end
    object Label1: TLabel
      Left = 176
      Top = 48
      Width = 160
      Height = 13
      Caption = #1054#1090#1089#1088#1086#1095#1082#1072' '#1087#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102' '#1050#1040#1057#1057#1040
    end
    object deDelayNo: TDBEdit
      Left = 16
      Top = 24
      Width = 41
      Height = 21
      AutoSelect = False
      DataField = 'DelayNo'
      DataSource = dmDataModule.dsDelayGroup
      TabOrder = 0
    end
    object deDelayName: TDBEdit
      Left = 72
      Top = 24
      Width = 265
      Height = 21
      AutoSelect = False
      DataField = 'DelayName'
      DataSource = dmDataModule.dsDelayGroup
      TabOrder = 1
    end
    object deDefaultDayDelayBank: TDBEdit
      Left = 16
      Top = 64
      Width = 73
      Height = 21
      AutoSelect = False
      DataField = 'DefaultDayDelayBank'
      DataSource = dmDataModule.dsDelayGroup
      TabOrder = 2
    end
    object deDefaultDayDelayKASSA: TDBEdit
      Left = 176
      Top = 64
      Width = 73
      Height = 21
      AutoSelect = False
      DataField = 'DefaultDayDelayKASSA'
      DataSource = dmDataModule.dsDelayGroup
      TabOrder = 3
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 99
    Width = 363
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 176
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 256
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
