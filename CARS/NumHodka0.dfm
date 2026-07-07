object fmNumHodka: TfmNumHodka
  Left = 438
  Top = 206
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1042#1074#1077#1076#1080#1090#1077' '#1085#1086#1084#1077#1088' '#1093#1086#1076#1082#1080
  ClientHeight = 79
  ClientWidth = 248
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
  object BitBtn1: TBitBtn
    Left = 160
    Top = 8
    Width = 75
    Height = 25
    TabOrder = 0
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 160
    Top = 40
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 1
    Kind = bkCancel
  end
  object RxCalcEdit1: TRxCalcEdit
    Left = 24
    Top = 24
    Width = 105
    Height = 21
    AutoSize = False
    DecimalPlaces = 0
    DisplayFormat = ',0'
    MaxValue = 9.000000000000000000
    MinValue = 1.000000000000000000
    NumGlyphs = 2
    TabOrder = 2
    Value = 1.000000000000000000
  end
end
