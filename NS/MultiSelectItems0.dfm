object fmMultiSelectItems: TfmMultiSelectItems
  Left = 292
  Top = 153
  Width = 263
  Height = 261
  Caption = 'fmMultiSelectItems'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 255
    Height = 182
    Align = alClient
    BevelWidth = 3
    TabOrder = 0
    object Panel3: TPanel
      Left = 3
      Top = 3
      Width = 249
      Height = 176
      Align = alClient
      BevelInner = bvLowered
      BevelOuter = bvLowered
      BevelWidth = 3
      TabOrder = 0
      object CheckListBox: TCheckListBox
        Left = 6
        Top = 6
        Width = 237
        Height = 164
        Align = alClient
        BorderStyle = bsNone
        Color = clScrollBar
        ItemHeight = 16
        Style = lbOwnerDrawVariable
        TabOrder = 0
        OnKeyDown = CheckListBoxKeyDown
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 182
    Width = 255
    Height = 52
    Align = alBottom
    BevelWidth = 3
    TabOrder = 1
    DesignSize = (
      255
      52)
    object BitBtn1: TBitBtn
      Left = 137
      Top = 16
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 0
      Kind = bkCancel
    end
    object BitBtn2: TBitBtn
      Left = 56
      Top = 16
      Width = 75
      Height = 25
      TabOrder = 1
      Kind = bkOK
    end
  end
end
