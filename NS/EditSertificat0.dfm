object fmEditSertificat: TfmEditSertificat
  Left = 283
  Top = 153
  Width = 436
  Height = 130
  Caption = 'Введите данные по сертификатам'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 69
    Height = 13
    Caption = 'Сертификаты'
  end
  object Label2: TLabel
    Left = 16
    Top = 50
    Width = 26
    Height = 13
    Caption = 'Дата'
  end
  object edSertificat: TEdit
    Left = 16
    Top = 26
    Width = 273
    Height = 21
    TabOrder = 0
  end
  object deSertificat: TDateEdit
    Left = 16
    Top = 66
    Width = 121
    Height = 21
    NumGlyphs = 2
    TabOrder = 1
  end
  object BitBtn1: TBitBtn
    Left = 336
    Top = 16
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 336
    Top = 56
    Width = 75
    Height = 25
    Caption = 'Отмена'
    TabOrder = 3
    Kind = bkCancel
  end
end
