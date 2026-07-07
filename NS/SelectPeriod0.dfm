object fmSelectPeriod: TfmSelectPeriod
  Left = 206
  Top = 143
  ActiveControl = deDateBegin
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Выбор периода'
  ClientHeight = 127
  ClientWidth = 254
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
  object Label1: TLabel
    Left = 8
    Top = 16
    Width = 82
    Height = 13
    Caption = 'Начало периода'
  end
  object Label2: TLabel
    Left = 8
    Top = 48
    Width = 100
    Height = 13
    Caption = 'Окончание периода'
  end
  object Bevel1: TBevel
    Left = 8
    Top = 80
    Width = 241
    Height = 9
    Shape = bsBottomLine
  end
  object deDateBegin: TDateEdit
    Left = 112
    Top = 16
    Width = 121
    Height = 21
    NumGlyphs = 2
    TabOrder = 0
  end
  object deDateEnd: TDateEdit
    Left = 112
    Top = 48
    Width = 121
    Height = 21
    NumGlyphs = 2
    TabOrder = 1
  end
  object bbOk: TBitBtn
    Left = 56
    Top = 96
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 144
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Отмена'
    TabOrder = 3
    Kind = bkCancel
  end
end
