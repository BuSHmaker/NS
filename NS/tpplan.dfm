object fmTPPlan: TfmTPPlan
  Left = 617
  Top = 230
  BorderStyle = bsDialog
  Caption = #1055#1086#1084#1077#1089#1103#1095#1085#1099#1081' '#1087#1083#1072#1085' '#1087#1086' '#1090#1086#1088#1075#1086#1074#1099#1084' '#1090#1086#1095#1082#1072#1084
  ClientHeight = 423
  ClientWidth = 583
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 583
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 67
    Caption = 'ToolBar1'
    Flat = True
    Images = DataProject.ImageListForForms
    ShowCaptions = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = aAdd
    end
    object ToolButton2: TToolButton
      Left = 67
      Top = 0
      Action = aEdit
    end
    object ToolButton3: TToolButton
      Left = 134
      Top = 0
      Action = aDel
    end
    object ToolButton5: TToolButton
      Left = 201
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton7: TToolButton
      Left = 209
      Top = 0
      Action = aCopy
    end
    object ToolButton6: TToolButton
      Left = 276
      Top = 0
      Width = 8
      Caption = 'ToolButton6'
      ImageIndex = 4
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 284
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 38
    Width = 583
    Height = 385
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = DataProject_ptp.dsTPPlan
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleLines = 2
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TPMonthName'
        Footers = <>
        Title.Caption = #1055#1077#1088#1080#1086#1076' '#1076#1077#1081#1089#1090#1074#1080#1103'|'#1084#1077#1089#1103#1094
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'YearNo'
        Footers = <>
        Title.Caption = #1055#1077#1088#1080#1086#1076' '#1076#1077#1081#1089#1090#1074#1080#1103'|'#1075#1086#1076
        Width = 74
      end
      item
        EditButtons = <>
        FieldName = 'PrevBeginData'
        Footers = <>
        Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076'|'#1089
        Title.EndEllipsis = True
        Width = 63
      end
      item
        EditButtons = <>
        FieldName = 'PrevEndData'
        Footers = <>
        Title.Caption = #1055#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1087#1077#1088#1080#1086#1076'|'#1087#1086
        Title.EndEllipsis = True
        Width = 65
      end
      item
        EditButtons = <>
        FieldName = 'VidRashNaklList'
        Footers = <>
        Title.Caption = #1042#1080#1076#1099' '#1088#1072#1089#1093#1086#1076#1085#1099#1093' '#1085#1072#1082#1083#1072#1076#1085#1099#1093
        Width = 216
      end>
  end
  object ActionList1: TActionList
    Images = DataProject.ImageListForForms
    Left = 96
    Top = 136
    object aAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 0
      ShortCut = 45
      OnExecute = aAddExecute
    end
    object aEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 13
      OnExecute = aEditExecute
    end
    object aDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 2
      ShortCut = 46
      OnExecute = aDelExecute
    end
    object aCopy: TAction
      Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1090#1100
      ImageIndex = 6
      ShortCut = 116
      OnExecute = aCopyExecute
    end
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N1: TMenuItem
      Action = aAdd
    end
    object N2: TMenuItem
      Action = aDel
    end
    object N3: TMenuItem
      Action = aEdit
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N6: TMenuItem
      Action = aCopy
    end
    object N9: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
end
