object fmNaklRAllPrint: TfmNaklRAllPrint
  Left = 332
  Top = 170
  Width = 342
  Height = 431
  BorderIcons = [biMinimize]
  Caption = 'Сборная печать'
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 334
    Height = 352
    Align = alClient
    BevelWidth = 3
    TabOrder = 0
    object RadioGroup1: TRadioGroup
      Left = 3
      Top = 3
      Width = 328
      Height = 54
      Align = alTop
      Caption = ' Принтер по умолчанию '
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Матричный'
        'Лазерный')
      TabOrder = 0
    end
    object GroupBox1: TGroupBox
      Left = 3
      Top = 57
      Width = 328
      Height = 247
      Align = alClient
      Caption = ' Документы для печати '
      TabOrder = 1
    end
    object RadioGroup2: TRadioGroup
      Left = 3
      Top = 304
      Width = 328
      Height = 45
      Align = alBottom
      Caption = ' Настройки печати '
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        'Печать'
        'Просмотр')
      TabOrder = 2
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 352
    Width = 334
    Height = 52
    Align = alBottom
    BevelWidth = 3
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 48
      Top = 14
      Width = 75
      Height = 25
      Caption = 'ОК'
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 168
      Top = 13
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
