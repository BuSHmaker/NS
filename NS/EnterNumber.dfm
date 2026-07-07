object fmEnterNumber: TfmEnterNumber
  Left = 433
  Top = 284
  BorderStyle = bsDialog
  Caption = #1042#1074#1077#1076#1080#1090#1077' '#1095#1080#1089#1083#1086
  ClientHeight = 145
  ClientWidth = 315
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -10
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxCalcEdit1: TRxCalcEdit
    Left = 13
    Top = 26
    Width = 287
    Height = 20
    AutoSize = False
    DecimalPlaces = 3
    DisplayFormat = ',0.###'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ButtonWidth = 16
    NumGlyphs = 2
    ParentFont = False
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 59
    Top = 81
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 1
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 179
    Top = 81
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
end
