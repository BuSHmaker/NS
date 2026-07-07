object fmPeriodDay: TfmPeriodDay
  Left = 501
  Top = 227
  BorderIcons = [biMinimize]
  BorderStyle = bsDialog
  Caption = #1055#1086#1080#1089#1082' '
  ClientHeight = 117
  ClientWidth = 304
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
  object Label1: TLabel
    Left = 16
    Top = 24
    Width = 7
    Height = 16
    Caption = 'c'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 141
    Top = 24
    Width = 16
    Height = 16
    Caption = #1087#1086
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object BitBtn1: TBitBtn
    Left = 168
    Top = 60
    Width = 80
    Height = 25
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 40
    Top = 60
    Width = 80
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Kind = bkCancel
  end
  object RxCalcEdit1: TRxCalcEdit
    Left = 32
    Top = 24
    Width = 81
    Height = 21
    AutoSize = False
    DisplayFormat = '0'
    GlyphKind = gkEllipsis
    MaxValue = 31.000000000000000000
    MinValue = 1.000000000000000000
    NumGlyphs = 1
    TabOrder = 0
    Value = 1.000000000000000000
  end
  object RxCalcEdit2: TRxCalcEdit
    Left = 176
    Top = 24
    Width = 81
    Height = 21
    AutoSize = False
    DisplayFormat = '0'
    GlyphKind = gkEllipsis
    MaxValue = 31.000000000000000000
    MinValue = 1.000000000000000000
    NumGlyphs = 1
    TabOrder = 1
    Value = 1.000000000000000000
  end
end
