object fmEditTariff: TfmEditTariff
  Left = 187
  Top = 172
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1058#1072#1088#1080#1092
  ClientHeight = 157
  ClientWidth = 440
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
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 62
    Height = 13
    Caption = #1040#1074#1090#1086#1084#1086#1073#1080#1083#1100
  end
  object Label2: TLabel
    Left = 218
    Top = 8
    Width = 48
    Height = 13
    Caption = #1042#1086#1076#1080#1090#1077#1083#1100
  end
  object Label3: TLabel
    Left = 16
    Top = 56
    Width = 53
    Height = 13
    Caption = '1-'#1072#1103' '#1093#1086#1076#1082#1072
  end
  object Label4: TLabel
    Left = 120
    Top = 56
    Width = 47
    Height = 13
    Caption = '2-'#1103' '#1093#1086#1076#1082#1072
  end
  object Label5: TLabel
    Left = 218
    Top = 56
    Width = 29
    Height = 13
    Caption = #1079#1072' '#1082#1084
  end
  object Label6: TLabel
    Left = 320
    Top = 56
    Width = 32
    Height = 13
    Caption = #1079#1072' '#1095#1072#1089
  end
  object BitBtn1: TBitBtn
    Left = 208
    Top = 112
    Width = 75
    Height = 25
    TabOrder = 5
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 320
    Top = 112
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 6
    Kind = bkCancel
  end
  object RxDBCalcEdit1: TRxDBCalcEdit
    Left = 16
    Top = 73
    Width = 81
    Height = 21
    DataField = 'FirstCity'
    DataSource = dmDataModule.dsTariffs
    NumGlyphs = 2
    TabOrder = 2
  end
  object RxDBCalcEdit2: TRxDBCalcEdit
    Left = 120
    Top = 73
    Width = 73
    Height = 21
    DataField = 'SecondCity'
    DataSource = dmDataModule.dsTariffs
    NumGlyphs = 2
    TabOrder = 3
  end
  object RxDBCalcEdit3: TRxDBCalcEdit
    Left = 218
    Top = 73
    Width = 81
    Height = 21
    DataField = 'CostOfkm'
    DataSource = dmDataModule.dsTariffs
    NumGlyphs = 2
    TabOrder = 4
  end
  object DBLookupComboBox1: TDBLookupComboBox
    Left = 16
    Top = 27
    Width = 185
    Height = 21
    DataField = 'CarNoLC'
    DataSource = dmDataModule.dsTariffs
    TabOrder = 0
  end
  object DBLookupComboBox2: TDBLookupComboBox
    Left = 218
    Top = 27
    Width = 219
    Height = 21
    DataField = 'DriverNoLC'
    DataSource = dmDataModule.dsTariffs
    TabOrder = 1
  end
  object RxDBCalcEdit4: TRxDBCalcEdit
    Left = 320
    Top = 73
    Width = 73
    Height = 21
    DataField = 'CostOfHour'
    DataSource = dmDataModule.dsTariffs
    NumGlyphs = 2
    TabOrder = 7
  end
end
