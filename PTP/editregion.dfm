object fmEditRegion: TfmEditRegion
  Left = 303
  Top = 198
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1056#1072#1081#1086#1085
  ClientHeight = 260
  ClientWidth = 411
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
  object Label2: TLabel
    Left = 20
    Top = 128
    Width = 66
    Height = 20
    Caption = #1054#1073#1083#1072#1089#1090#1100
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 98
    Top = 30
    Width = 80
    Height = 20
    DataField = 'RegionNo'
    DataSource = DataProject.dsRegion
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
  object DBEdit1: TDBEdit
    Left = 98
    Top = 74
    Width = 284
    Height = 24
    DataField = 'RegionName'
    DataSource = DataProject.dsRegion
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 89
    Top = 187
    Width = 92
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 3
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 236
    Top = 187
    Width = 93
    Height = 31
    TabOrder = 2
    Kind = bkOK
  end
  object RxDBLookupCombo1: TRxDBLookupCombo
    Left = 98
    Top = 124
    Width = 284
    Height = 30
    DropDownCount = 8
    DataField = 'StateNameLC'
    DataSource = DataProject.dsRegion
    TabOrder = 1
  end
end
