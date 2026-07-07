object fmTest: TfmTest
  Left = 191
  Top = 107
  Width = 696
  Height = 480
  Caption = 'fmTest'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object DBEdit1: TDBEdit
    Left = 128
    Top = 80
    Width = 121
    Height = 21
    DataField = 'NamePost'
    DataSource = fmStoreCheckList.dsStoreCheck
    TabOrder = 0
  end
end
