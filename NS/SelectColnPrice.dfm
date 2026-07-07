object fmSelectColnPrice: TfmSelectColnPrice
  Left = 332
  Top = 169
  BorderStyle = bsSingle
  Caption = #1050#1086#1083#1086#1085#1082#1080' '#1094#1077#1085
  ClientHeight = 500
  ClientWidth = 305
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 16
  object CheckListBox1: TCheckListBox
    Left = 10
    Top = 10
    Width = 287
    Height = 444
    Color = clBtnFace
    Ctl3D = False
    Flat = False
    ItemHeight = 20
    ParentCtl3D = False
    Style = lbOwnerDrawFixed
    TabOrder = 0
    OnKeyDown = CheckListBox1KeyDown
  end
  object bbOk: TBitBtn
    Left = 49
    Top = 463
    Width = 93
    Height = 31
    TabOrder = 1
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 177
    Top = 463
    Width = 93
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
end
