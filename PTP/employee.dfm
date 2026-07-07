object fmEmployee: TfmEmployee
  Left = 827
  Top = 186
  Width = 745
  Height = 575
  Caption = #1057#1086#1090#1088#1091#1076#1085#1080#1082#1080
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
    Width = 729
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 58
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
      Left = 58
      Top = 0
      Action = aEdit
    end
    object ToolButton3: TToolButton
      Left = 116
      Top = 0
      Action = aDel
    end
    object ToolButton5: TToolButton
      Left = 174
      Top = 0
      Caption = #1060#1080#1083#1100#1090#1088
      DropdownMenu = PopupMenu2
      ImageIndex = 5
      Style = tbsDropDown
    end
    object ToolButton4: TToolButton
      Left = 247
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 38
    Width = 729
    Height = 482
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = DataProject.dsEmployee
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
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'EmployeeNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 45
      end
      item
        EditButtons = <>
        FieldName = 'FIO'
        Footers = <>
        Title.Caption = #1060#1072#1084#1080#1083#1080#1103' '#1080' '#1080#1085#1080#1094#1080#1072#1083#1099' '
        Width = 152
      end
      item
        EditButtons = <>
        FieldName = 'JobTitleName'
        Footers = <>
        Title.Caption = #1044#1086#1083#1078#1085#1086#1089#1090#1100
        Width = 141
      end
      item
        EditButtons = <>
        FieldName = 'GroupEmployeeName'
        Footers = <>
        Title.Caption = #1043#1088#1091#1087#1087#1072
        Width = 143
      end
      item
        EditButtons = <>
        FieldName = 'NotWork'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
        Width = 67
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 520
    Width = 729
    Height = 19
    Panels = <
      item
        Alignment = taRightJustify
        Text = #1060#1080#1083#1100#1090#1088
        Width = 70
      end
      item
        Width = 100
      end>
  end
  object ActionList1: TActionList
    Images = DataProject.ImageListForForms
    Left = 160
    Top = 72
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
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aFilterNotWork: TAction
      Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1102#1097#1080#1077
      OnExecute = aFilterNotWorkExecute
    end
    object aFilterWork: TAction
      Caption = #1056#1072#1073#1086#1090#1072#1102#1097#1080#1077
      OnExecute = aFilterWorkExecute
    end
    object aFilterAllEmployee: TAction
      Caption = #1042#1089#1077' '#1089#1086#1090#1088#1091#1076#1085#1080#1082#1080
      Checked = True
      OnExecute = aFilterAllEmployeeExecute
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
    object N9: TMenuItem
      Caption = '-'
    end
    object N10: TMenuItem
      Caption = #1060#1080#1083#1100#1090#1088
      object N11: TMenuItem
        Action = aFilterNotWork
      end
      object N12: TMenuItem
        Action = aFilterWork
      end
      object N13: TMenuItem
        Action = aFilterAllEmployee
      end
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 296
    Top = 144
    object N6: TMenuItem
      Action = aFilterNotWork
    end
    object N7: TMenuItem
      Action = aFilterWork
    end
    object N8: TMenuItem
      Action = aFilterAllEmployee
    end
  end
end
