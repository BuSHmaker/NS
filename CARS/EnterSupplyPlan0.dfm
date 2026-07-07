object fmEnterSupplyPlan: TfmEnterSupplyPlan
  Left = 401
  Top = 238
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1053#1086#1074#1086#1077' '#1088#1072#1089#1087#1080#1089#1072#1085#1080#1077
  ClientHeight = 188
  ClientWidth = 394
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
  end
  object Label4: TLabel
    Left = 24
    Top = 48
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
  object Label1: TLabel
    Left = 24
    Top = 86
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
  object RxDBCalcEdit1: TRxDBCalcEdit
    Left = 112
    Top = 45
    Width = 97
    Height = 24
    DataField = 'YearNo'
    DataSource = fmSupplyPlan.dsSupplyPlan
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
    TabOrder = 0
    ZeroEmpty = False
  end
  object RxDBLookupCombo2: TRxDBLookupCombo
    Left = 112
    Top = 84
    Width = 145
    Height = 24
    DropDownCount = 8
    DataField = 'MonthLC'
    DataSource = fmSupplyPlan.dsSupplyPlan
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 188
    Top = 127
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 3
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 84
    Top = 127
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
end
