object fmPopulatedPoint: TfmPopulatedPoint
  Left = 395
  Top = 274
  Width = 841
  Height = 523
  Caption = #1053#1072#1089#1077#1083#1077#1085#1085#1099#1077' '#1087#1091#1085#1082#1090#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 833
    Height = 41
    AutoSize = True
    ButtonHeight = 39
    ButtonWidth = 72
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
      Left = 72
      Top = 0
      Action = aEdit
    end
    object ToolButton3: TToolButton
      Left = 144
      Top = 0
      Action = aDel
    end
    object ToolButton5: TToolButton
      Left = 216
      Top = 0
      Caption = #1060#1080#1083#1100#1090#1088
      DropdownMenu = PopupMenu2
      ImageIndex = 5
      Style = tbsDropDown
      OnClick = aFilterRegionExecute
    end
    object ToolButton4: TToolButton
      Left = 307
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 41
    Width = 833
    Height = 409
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = DataProject.dsPopulatedPoint
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PopulatedPointName'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Width = 262
      end
      item
        EditButtons = <>
        FieldName = 'RegionName'
        Footers = <>
        Title.Caption = #1056#1072#1081#1086#1085
        Width = 170
      end
      item
        EditButtons = <>
        FieldName = 'StateName'
        Footers = <>
        Title.Caption = #1054#1073#1083#1072#1089#1090#1100
        Width = 196
      end
      item
        EditButtons = <>
        FieldName = 'TypePopulatedPointName'
        Footers = <>
        Title.Caption = #1058#1080#1087
        Width = 102
      end
      item
        EditButtons = <>
        FieldName = 'PopulatedPointNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 58
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 450
    Width = 833
    Height = 19
    Panels = <
      item
        Alignment = taRightJustify
        Text = #1060#1080#1083#1100#1090#1088
        Width = 60
      end
      item
        Text = #1042#1089#1077' '#1088#1072#1081#1086#1085#1099
        Width = 500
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
    object aFilterRegion: TAction
      Caption = #1055#1086' '#1088#1072#1081#1086#1085#1091
      ImageIndex = 5
      ShortCut = 16466
      OnExecute = aFilterRegionExecute
    end
    object aFilterAllRegion: TAction
      Caption = #1042#1089#1077' '#1088#1072#1081#1086#1085#1099
      ShortCut = 16449
      OnExecute = aFilterAllRegionExecute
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
    object aFilter1: TMenuItem
      Caption = #1060#1080#1083#1100#1090#1088
      ImageIndex = 5
      OnClick = aFilterRegionExecute
      object N9: TMenuItem
        Action = aFilterRegion
      end
      object N10: TMenuItem
        Action = aFilterAllRegion
      end
    end
    object N6: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 304
    Top = 128
    object N7: TMenuItem
      Action = aFilterRegion
    end
    object N8: TMenuItem
      Action = aFilterAllRegion
    end
  end
end
