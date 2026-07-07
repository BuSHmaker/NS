object fmEditEmployee: TfmEditEmployee
  Left = 303
  Top = 198
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
  ClientHeight = 430
  ClientWidth = 438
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
    Left = 18
    Top = 69
    Width = 72
    Height = 20
    Caption = #1060#1072#1084#1080#1083#1080#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 18
    Top = 216
    Width = 86
    Height = 20
    Caption = #1044#1086#1083#1078#1085#1086#1089#1090#1100
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 18
    Top = 20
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
    Left = 18
    Top = 118
    Width = 31
    Height = 20
    Caption = #1048#1084#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 18
    Top = 167
    Width = 74
    Height = 20
    Caption = #1054#1090#1095#1077#1089#1090#1074#1086
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label6: TLabel
    Left = 18
    Top = 266
    Width = 52
    Height = 20
    Caption = #1043#1088#1091#1087#1087#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 123
    Top = 20
    Width = 80
    Height = 21
    DataField = 'EmployeeNo'
    DataSource = DataProject.dsEmployee
  end
  object DBEdit1: TDBEdit
    Left = 123
    Top = 64
    Width = 283
    Height = 28
    DataField = 'LastName'
    DataSource = DataProject.dsEmployee
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 108
    Top = 364
    Width = 93
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 7
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 256
    Top = 364
    Width = 92
    Height = 31
    TabOrder = 6
    Kind = bkOK
  end
  object RxDBLookupCombo1: TRxDBLookupCombo
    Left = 123
    Top = 260
    Width = 283
    Height = 29
    DropDownCount = 8
    DataField = 'GroupEmployeeLC'
    DataSource = DataProject.dsEmployee
    TabOrder = 4
  end
  object DBEdit3: TDBEdit
    Left = 123
    Top = 113
    Width = 283
    Height = 28
    DataField = 'FirstName'
    DataSource = DataProject.dsEmployee
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
  end
  object DBEdit4: TDBEdit
    Left = 123
    Top = 162
    Width = 283
    Height = 28
    DataField = 'PatronymicName'
    DataSource = DataProject.dsEmployee
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
  end
  object RxDBLookupCombo2: TRxDBLookupCombo
    Left = 123
    Top = 211
    Width = 283
    Height = 29
    DropDownCount = 8
    DataField = 'JobTitleLC'
    DataSource = DataProject.dsEmployee
    TabOrder = 3
  end
  object DBCheckBox1: TDBCheckBox
    Left = 128
    Top = 315
    Width = 119
    Height = 21
    Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
    DataField = 'NotWork'
    DataSource = DataProject.dsEmployee
    TabOrder = 5
    ValueChecked = 'True'
    ValueUnchecked = 'False'
  end
end
