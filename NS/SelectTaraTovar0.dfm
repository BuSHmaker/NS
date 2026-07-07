object fmSelectTaraTovar: TfmSelectTaraTovar
  Left = 395
  Top = 178
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Тара и товар'
  ClientHeight = 197
  ClientWidth = 210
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
  object RadioGroup1: TRadioGroup
    Left = 8
    Top = 8
    Width = 193
    Height = 137
    Caption = 'Накладные'
    ItemIndex = 0
    Items.Strings = (
      'с товаром'
      'с тарой'
      'товар и тара '
      'только тара'
      'только товар')
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 24
    Top = 160
    Width = 75
    Height = 25
    TabOrder = 1
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 112
    Top = 160
    Width = 75
    Height = 25
    Caption = 'Отмена'
    TabOrder = 2
    Kind = bkCancel
  end
end
