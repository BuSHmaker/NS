object fmEditGroupEmployee: TfmEditGroupEmployee
  Left = 303
  Top = 198
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1043#1088#1091#1087#1087#1072' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1086#1074
  ClientHeight = 241
  ClientWidth = 476
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poMainFormCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Label1: TLabel
    Left = 20
    Top = 69
    Width = 130
    Height = 20
    Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1075#1088#1091#1087#1087#1099
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 20
    Top = 118
    Width = 98
    Height = 20
    Caption = #1057#1091#1087#1077#1088#1074#1072#1081#1079#1077#1088
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 20
    Top = 20
    Width = 30
    Height = 20
    Caption = #1050#1086#1076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText1: TDBText
    Left = 177
    Top = 20
    Width = 80
    Height = 21
    DataField = 'GroupEmployeeNo'
    DataSource = DataProject.dsGroupEmployee
  end
  object DBEdit1: TDBEdit
    Left = 177
    Top = 65
    Width = 283
    Height = 28
    DataField = 'GroupEmployeeName'
    DataSource = DataProject.dsGroupEmployee
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -17
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 113
    Top = 183
    Width = 93
    Height = 31
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 3
    Kind = bkCancel
  end
  object BitBtn2: TBitBtn
    Left = 261
    Top = 183
    Width = 92
    Height = 31
    TabOrder = 2
    Kind = bkOK
  end
  object RxDBLookupCombo1: TRxDBLookupCombo
    Left = 177
    Top = 116
    Width = 283
    Height = 29
    DropDownCount = 8
    DataField = 'SupervisoryLC'
    DataSource = DataProject.dsGroupEmployee
    TabOrder = 1
    OnKeyDown = RxDBLookupCombo1KeyDown
  end
  object PopupMenu1: TPopupMenu
    Left = 88
    Top = 160
    object N1: TMenuItem
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1089#1091#1087#1077#1088#1074#1072#1081#1079#1077#1088#1072
      ShortCut = 16452
      OnClick = N1Click
    end
  end
end
