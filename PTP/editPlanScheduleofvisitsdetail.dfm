object fmEditPlanScheduleofvisitsdetail: TfmEditPlanScheduleofvisitsdetail
  Left = 163
  Top = 197
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1055#1086#1089#1077#1097#1077#1085#1080#1077
  ClientHeight = 194
  ClientWidth = 634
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
    Left = 16
    Top = 56
    Width = 103
    Height = 16
    Caption = #1058#1086#1088#1075#1086#1074#1072#1103' '#1090#1086#1095#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 80
    Top = 24
    Width = 65
    Height = 17
    DataField = 'PlanScheduleOfVisitsDetailNo'
    DataSource = DataProject.dsPlanScheduleOfVisitsDetail
  end
  object Label3: TLabel
    Left = 16
    Top = 24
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
  object Label11: TLabel
    Left = 20
    Top = 94
    Width = 115
    Height = 16
    Caption = #1042#1088#1077#1084#1103' '#1087#1086#1089#1077#1097#1077#1085#1080#1103
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText2: TDBText
    Left = 128
    Top = 56
    Width = 489
    Height = 25
    DataField = 'TradePointName'
    DataSource = DataProject.dsPlanScheduleOfVisitsDetail
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object DBText3: TDBText
    Left = 560
    Top = 8
    Width = 65
    Height = 17
    DataField = 'PlanDayNo'
    DataSource = DataProject.dsPlanScheduleOfVisitsDetail
  end
  object DBText4: TDBText
    Left = 480
    Top = 8
    Width = 65
    Height = 17
    DataField = 'TPMonthName'
    DataSource = DataProject.dsPlanScheduleOfVisits
  end
  object DBText5: TDBText
    Left = 408
    Top = 8
    Width = 65
    Height = 17
    DataField = 'YearNo'
    DataSource = DataProject.dsPlanScheduleOfVisits
  end
  object BitBtn1: TBitBtn
    Left = 224
    Top = 136
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 3
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 344
    Top = 136
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
  object cxDBTimeEdit1: TcxDBTimeEdit
    Left = 151
    Top = 92
    AutoSize = False
    DataBinding.DataField = 'PlanTimeSchedule'
    DataBinding.DataSource = DataProject.dsPlanScheduleOfVisitsDetail
    ParentFont = False
    Style.BorderColor = clScrollBar
    Style.BorderStyle = ebs3D
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -13
    Style.Font.Name = 'MS Sans Serif'
    Style.Font.Style = [fsBold]
    Style.TextColor = clBlack
    Style.IsFontAssigned = True
    TabOrder = 1
    Height = 24
    Width = 115
  end
  object RxDBComboEdit1: TRxDBComboEdit
    Left = 128
    Top = 56
    Width = 489
    Height = 25
    DataField = 'TradePointName'
    DataSource = DataProject.dsPlanScheduleOfVisitsDetail
    NumGlyphs = 1
    ReadOnly = True
    TabOrder = 0
    Visible = False
    OnButtonClick = RxDBComboEdit1ButtonClick
  end
end
