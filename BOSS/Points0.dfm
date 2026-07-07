object fmPoints: TfmPoints
  Left = 0
  Top = 20
  Width = 800
  Height = 546
  Caption = #1044#1072#1085#1085#1099#1077' '#1086' '#1092#1080#1083#1080#1072#1083#1072#1093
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 792
    Height = 24
    AutoSize = True
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton1: TToolButton
      Left = 8
      Top = 0
      Action = acExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 24
    Width = 792
    Height = 469
    Align = alClient
    DataSource = dmDataModule.dsPoints
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnKeyDown = DBGridEh1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PointNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 56
      end
      item
        EditButtons = <>
        FieldName = 'PointName'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Width = 137
      end
      item
        EditButtons = <>
        FieldName = 'DataBaseName'
        Footers = <>
        Title.Caption = #1041#1072#1079#1072' '#1076#1072#1085#1085#1099#1093
        Width = 101
      end
      item
        EditButtons = <>
        FieldName = 'ServerName'
        Footers = <>
        Title.Caption = #1057#1077#1088#1074#1077#1088
        Width = 74
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 139
      end
      item
        EditButtons = <>
        FieldName = 'EMail'
        Footers = <>
        Title.Caption = 'e-mail'
        Width = 152
      end
      item
        EditButtons = <>
        FieldName = 'ForDemand'
        Footers = <>
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072
        Width = 46
      end
      item
        EditButtons = <>
        FieldName = 'KASSADataBaseName'
        Footers = <>
        Title.Caption = #1041#1072#1079#1072' '#1076#1072#1085#1085#1099#1093' '#1082#1072#1089#1089#1072
        Width = 127
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 493
    Width = 792
    Height = 19
    Panels = <>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 600
    Top = 120
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 16452
      OnExecute = acDeleteExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Images = dmDataModule.ImageList1
    Left = 480
    Top = 160
    object N1: TMenuItem
      Action = acDelete
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
end
