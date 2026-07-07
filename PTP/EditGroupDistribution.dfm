object fmEditGroupDistribution: TfmEditGroupDistribution
  Left = 303
  Top = 198
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1043#1088#1091#1087#1087#1072' '#1076#1080#1089#1090#1088#1080#1073#1091#1094#1080#1080
  ClientHeight = 199
  ClientWidth = 466
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 20
    Top = 79
    Width = 113
    Height = 20
    Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 20
    Top = 30
    Width = 30
    Height = 20
    Caption = #1050#1086#1076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 167
    Top = 30
    Width = 80
    Height = 20
    DataField = 'GroupDistributionNo'
    DataSource = DataProject.dsGroupDistribution
  end
  object DBEdit1: TDBEdit
    Left = 167
    Top = 75
    Width = 274
    Height = 28
    DataField = 'GroupDistributionName'
    DataSource = DataProject.dsGroupDistribution
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 118
    Top = 138
    Width = 92
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 256
    Top = 138
    Width = 92
    Height = 31
    TabOrder = 1
    Kind = bkOK
  end
end
