object fmGetSpravkaNaklR: TfmGetSpravkaNaklR
  Left = 192
  Top = 107
  BorderStyle = bsDialog
  Caption = 'Справка'
  ClientHeight = 132
  ClientWidth = 393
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
  object Bevel1: TBevel
    Left = 16
    Top = 80
    Width = 361
    Height = 9
    Shape = bsBottomLine
  end
  object Label1: TLabel
    Left = 16
    Top = 0
    Width = 56
    Height = 13
    Caption = 'Основание'
  end
  object Label2: TLabel
    Left = 16
    Top = 40
    Width = 54
    Height = 13
    Caption = 'Транспорт'
  end
  object Edit2: TEdit
    Left = 16
    Top = 56
    Width = 361
    Height = 21
    TabOrder = 1
    Text = 'Edit2'
  end
  object bbOK: TBitBtn
    Left = 168
    Top = 96
    Width = 75
    Height = 25
    TabOrder = 2
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 264
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Отмена'
    TabOrder = 3
    Kind = bkCancel
  end
  object ComboBox1: TComboBox
    Left = 16
    Top = 16
    Width = 361
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    Text = 'ComboBox1'
  end
end
