object fmListCreatedNakl: TfmListCreatedNakl
  Left = 328
  Top = 199
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsDialog
  Caption = #1057#1087#1080#1089#1086#1082' '#1089#1086#1079#1076#1072#1085#1085#1099#1093' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
  ClientHeight = 357
  ClientWidth = 462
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
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 462
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 458
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 445
      Height = 38
      AutoSize = True
      ButtonHeight = 36
      ButtonWidth = 40
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acSelect
      end
      object ToolButton2: TToolButton
        Left = 40
        Top = 0
        Action = acExit
      end
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 42
    Width = 462
    Height = 315
    Align = alClient
    TabOrder = 1
    object DBGridEh1: TDBGridEh
      Left = 1
      Top = 1
      Width = 460
      Height = 313
      Align = alClient
      DataSource = dsDolgTaraToMoney
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      PopupMenu = PopupMenu1
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnDblClick = acSelectExecute
      Columns = <
        item
          EditButtons = <>
          FieldName = 'NaklNo'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1050#1086#1076
        end
        item
          EditButtons = <>
          FieldName = 'Nom'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #8470
        end
        item
          EditButtons = <>
          FieldName = 'DateNakl'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1044#1072#1090#1072
        end
        item
          EditButtons = <>
          FieldName = 'TipName'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1058#1080#1087' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
          Width = 181
        end>
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 376
    Top = 109
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acSelect: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acSelectExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 256
    Top = 101
    object N1: TMenuItem
      Action = acSelect
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object dsDolgTaraToMoney: TDataSource
    DataSet = fmEditDolgTara.spDolgTaraToMoney
    Left = 136
    Top = 66
  end
end
