object fmEditPopulatedPoint: TfmEditPopulatedPoint
  Left = 567
  Top = 199
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1053#1072#1089#1077#1083#1077#1085#1085#1099#1081' '#1087#1091#1085#1082#1090
  ClientHeight = 293
  ClientWidth = 418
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
    Top = 128
    Width = 27
    Height = 20
    Caption = #1058#1080#1087
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 20
    Top = 177
    Width = 74
    Height = 20
    Caption = #1053#1072#1079#1074#1072#1085#1080#1077
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 108
    Top = 30
    Width = 80
    Height = 20
    DataField = 'PopulatedPointNo'
    DataSource = DataProject.dsPopulatedPoint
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
  object Label4: TLabel
    Left = 20
    Top = 79
    Width = 46
    Height = 20
    Caption = #1056#1072#1081#1086#1085
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBEdit1: TDBEdit
    Left = 108
    Top = 172
    Width = 283
    Height = 28
    DataField = 'PopulatedPointName'
    DataSource = DataProject.dsPopulatedPoint
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
  end
  object BitBtn1: TBitBtn
    Left = 108
    Top = 226
    Width = 93
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 4
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 256
    Top = 226
    Width = 92
    Height = 31
    TabOrder = 3
    Kind = bkOK
  end
  object RxDBLookupCombo1: TRxDBLookupCombo
    Left = 108
    Top = 123
    Width = 283
    Height = 30
    DropDownCount = 8
    DataField = 'TypePopulatedPointLC'
    DataSource = DataProject.dsPopulatedPoint
    TabOrder = 1
  end
  object RxDBLookupCombo2: TRxDBLookupCombo
    Left = 108
    Top = 75
    Width = 283
    Height = 30
    DropDownCount = 8
    DataField = 'RegionLC'
    DataSource = DataProject.dsPopulatedPoint
    TabOrder = 0
  end
end
