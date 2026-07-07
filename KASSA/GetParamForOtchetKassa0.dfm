object fmGetParamForOtchetKassa: TfmGetParamForOtchetKassa
  Left = 262
  Top = 110
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1076#1072#1090#1091
  ClientHeight = 139
  ClientWidth = 255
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 255
    Height = 98
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 24
      Top = 8
      Width = 6
      Height = 13
      Caption = #1089
    end
    object Label2: TLabel
      Left = 128
      Top = 8
      Width = 12
      Height = 13
      Caption = #1087#1086
    end
    object Label3: TLabel
      Left = 24
      Top = 48
      Width = 58
      Height = 13
      Caption = #1060#1080#1085'. '#1094#1077#1085#1090#1088
    end
    object deDateBegin: TDateEdit
      Left = 24
      Top = 24
      Width = 97
      Height = 21
      AutoSelect = False
      NumGlyphs = 2
      TabOrder = 0
    end
    object deDateEnd: TDateEdit
      Left = 128
      Top = 24
      Width = 97
      Height = 21
      AutoSelect = False
      NumGlyphs = 2
      TabOrder = 1
    end
    object cbFinCentre: TComboBox
      Left = 24
      Top = 64
      Width = 201
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 2
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 98
    Width = 255
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      255
      41)
    object bbOk: TBitBtn
      Left = 79
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 167
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
end
