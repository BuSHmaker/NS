object fmEditPlanScheduleOfVisits: TfmEditPlanScheduleOfVisits
  Left = 180
  Top = 234
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1052#1077#1089#1103#1094' '#1088#1072#1089#1087#1080#1089#1072#1085#1080#1103' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1072
  ClientHeight = 237
  ClientWidth = 399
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
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 24
    Top = 16
    Width = 24
    Height = 16
    Caption = #1050#1086#1076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 112
    Top = 16
    Width = 65
    Height = 17
    DataField = 'PlanScheduleOfVisitsNo'
    DataSource = DataProject.dsPlanScheduleOfVisits
  end
  object Label1: TLabel
    Left = 24
    Top = 134
    Width = 41
    Height = 16
    Caption = #1052#1077#1089#1103#1094
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 24
    Top = 96
    Width = 23
    Height = 16
    Caption = #1043#1086#1076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object BitBtn1: TBitBtn
    Left = 108
    Top = 183
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 4
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 228
    Top = 183
    Width = 75
    Height = 25
    TabOrder = 3
    Kind = bkOK
  end
  object RxDBLookupCombo1: TRxDBLookupCombo
    Left = 112
    Top = 54
    Width = 266
    Height = 24
    DropDownCount = 8
    DataField = 'EmployeeLC'
    DataSource = DataProject.dsPlanScheduleOfVisits
    TabOrder = 0
  end
  object RxDBLookupCombo2: TRxDBLookupCombo
    Left = 112
    Top = 132
    Width = 145
    Height = 24
    DropDownCount = 8
    DataField = 'MonthLC'
    DataSource = DataProject.dsPlanScheduleOfVisits
    TabOrder = 2
  end
  object RxDBCalcEdit1: TRxDBCalcEdit
    Left = 112
    Top = 93
    Width = 97
    Height = 24
    DataField = 'YearNo'
    DataSource = DataProject.dsPlanScheduleOfVisits
    DecimalPlaces = 0
    DisplayFormat = '0'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ButtonWidth = 0
    MaxValue = 2035.000000000000000000
    MinValue = 2015.000000000000000000
    NumGlyphs = 2
    ParentFont = False
    TabOrder = 1
    ZeroEmpty = False
  end
end
