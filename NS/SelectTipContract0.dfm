object fmSelectTipContract: TfmSelectTipContract
  Left = 195
  Top = 217
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1058#1080#1087#1099' '#1082#1086#1085#1090#1088#1072#1082#1090#1086#1074
  ClientHeight = 224
  ClientWidth = 300
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 17
  object CheckListBox1: TCheckListBox
    Left = 10
    Top = 10
    Width = 279
    Height = 159
    Color = clBtnFace
    Ctl3D = False
    Flat = False
    ItemHeight = 20
    ParentCtl3D = False
    Style = lbOwnerDrawFixed
    TabOrder = 0
  end
  object bbOk: TBitBtn
    Left = 41
    Top = 177
    Width = 93
    Height = 31
    TabOrder = 1
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 169
    Top = 177
    Width = 93
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
  object quTipContract: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipContract,NameTipContract'
      'from TipContracts'
      'order by TipContract')
    Left = 160
    Top = 16
    object quTipContractTipContract: TSmallintField
      FieldName = 'TipContract'
      Origin = 'BASE.TipContracts.TipContract'
    end
    object quTipContractNameTipContract: TStringField
      FieldName = 'NameTipContract'
      Origin = 'BASE.TipContracts.NameTipContract'
      FixedChar = True
      Size = 50
    end
  end
end
