object fmEditScheduleofvisitsdetail: TfmEditScheduleofvisitsdetail
  Left = 70
  Top = 211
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
    Left = 160
    Top = 24
    Width = 97
    Height = 17
    DataField = 'TradePointNo'
    DataSource = DataProject.dsScheduleOfVisitsDetail
  end
  object Label3: TLabel
    Left = 16
    Top = 24
    Width = 129
    Height = 16
    Caption = #1050#1086#1076' '#1090#1086#1088#1075#1086#1074#1086#1081' '#1090#1086#1095#1082#1080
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
    Left = 140
    Top = 92
    AutoSize = False
    DataBinding.DataField = 'TimeSchedule'
    DataBinding.DataSource = DataProject.dsScheduleOfVisitsDetail
    Style.BorderColor = clScrollBar
    Style.BorderStyle = ebs3D
    Style.TextColor = clBlack
    TabOrder = 1
    Height = 22
    Width = 120
  end
  object RxDBComboEdit1: TRxDBComboEdit
    Left = 160
    Top = 48
    Width = 457
    Height = 25
    DataField = 'TradePointName'
    DataSource = DataProject.dsScheduleOfVisitsDetail
    NumGlyphs = 1
    TabOrder = 0
    OnButtonClick = RxDBComboEdit1ButtonClick
  end
end
