object fmEditAvansItem: TfmEditAvansItem
  Left = 422
  Top = 214
  BorderStyle = bsDialog
  Caption = #1054#1090#1095#1077#1090' '#1086' '#1076#1086#1093#1086#1076#1072#1093'/'#1088#1072#1089#1093#1086#1076#1072#1093
  ClientHeight = 167
  ClientWidth = 437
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
  object Label1: TLabel
    Left = 16
    Top = 8
    Width = 11
    Height = 13
    Caption = #8470
  end
  object Label2: TLabel
    Left = 88
    Top = 8
    Width = 34
    Height = 13
    Caption = #1057#1091#1084#1084#1072
  end
  object Label3: TLabel
    Left = 192
    Top = 8
    Width = 19
    Height = 13
    Caption = #1058#1080#1087
  end
  object Label6: TLabel
    Left = 14
    Top = 56
    Width = 72
    Height = 13
    Caption = #1057#1090#1072#1090#1100#1103' '#1079#1072#1090#1088#1072#1090
  end
  object Label4: TLabel
    Left = 14
    Top = 104
    Width = 63
    Height = 13
    Caption = #1055#1088#1080#1084#1077#1095#1072#1085#1080#1077
  end
  object deDetailNo: TDBEdit
    Left = 14
    Top = 24
    Width = 43
    Height = 21
    DataField = 'DetailNo'
    DataSource = fmAvans.dsAvansD
    TabOrder = 0
  end
  object RxDBCalcEdit1: TRxDBCalcEdit
    Left = 88
    Top = 24
    Width = 89
    Height = 21
    DataField = 'Summa'
    DataSource = fmAvans.dsAvansD
    NumGlyphs = 2
    TabOrder = 1
  end
  object RxDBComboBox1: TRxDBComboBox
    Left = 192
    Top = 24
    Width = 113
    Height = 21
    Style = csDropDownList
    DataField = 'TipPlat'
    DataSource = fmAvans.dsAvansD
    EnableValues = True
    ItemHeight = 13
    Items.Strings = (
      #1087#1088#1080#1093#1086#1076
      #1088#1072#1089#1093#1086#1076)
    TabOrder = 2
    Values.Strings = (
      '1'
      '2')
  end
  object ceArticle: TComboEdit
    Left = 13
    Top = 72
    Width = 292
    Height = 21
    NumGlyphs = 1
    TabOrder = 3
    OnButtonClick = ceArticleButtonClick
  end
  object DBEdit1: TDBEdit
    Left = 14
    Top = 121
    Width = 289
    Height = 21
    DataField = 'Spravka'
    DataSource = fmAvans.dsAvansD
    TabOrder = 4
  end
  object BitBtn1: TBitBtn
    Left = 344
    Top = 24
    Width = 75
    Height = 25
    TabOrder = 5
    Kind = bkOK
  end
  object BitBtn2: TBitBtn
    Left = 344
    Top = 72
    Width = 75
    Height = 25
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 6
    Kind = bkCancel
  end
end
