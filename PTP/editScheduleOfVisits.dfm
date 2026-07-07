object fmEditScheduleOfVisits: TfmEditScheduleOfVisits
  Left = 156
  Top = 187
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1072
  ClientHeight = 196
  ClientWidth = 387
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 24
    Top = 56
    Width = 71
    Height = 16
    Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 16
    Top = 16
    Width = 24
    Height = 16
    Caption = #1050#1086#1076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 144
    Top = 16
    Width = 65
    Height = 17
    DataField = 'ScheduleOfVisitsNo'
    DataSource = DataProject.dsScheduleOfVisits
  end
  object Label1: TLabel
    Left = 26
    Top = 96
    Width = 83
    Height = 16
    Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object BitBtn1: TBitBtn
    Left = 92
    Top = 149
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 212
    Top = 149
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object RxDBLookupCombo1: TRxDBLookupCombo
    Left = 151
    Top = 54
    Width = 230
    Height = 24
    DropDownCount = 8
    DataField = 'EmployeeLC'
    DataSource = DataProject.dsScheduleOfVisits
    TabOrder = 0
  end
  object RxDBLookupCombo2: TRxDBLookupCombo
    Left = 151
    Top = 94
    Width = 230
    Height = 24
    DropDownCount = 8
    DataField = 'WeekDayLC'
    DataSource = DataProject.dsScheduleOfVisits
    TabOrder = 3
  end
end
