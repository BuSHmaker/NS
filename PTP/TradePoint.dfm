object fmTradePoint: TfmTradePoint
  Left = 132
  Top = 191
  Width = 862
  Height = 529
  Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1090#1086#1095#1082#1080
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
    Width = 854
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
      Caption = #1060#1080#1083#1100#1090#1088
      DropdownMenu = PopupMenu2
      ImageIndex = 5
      Style = tbsDropDown
    end
    object ToolButton4: TToolButton
      Left = 187
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 38
    Width = 854
    Height = 444
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = DataProject.dsTradePoint
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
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
        FieldName = 'TradePointName'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Width = 284
      end
      item
        EditButtons = <>
        FieldName = 'StateName'
        Footers = <>
        Title.Caption = #1054#1073#1083#1072#1089#1090#1100
        Width = 110
      end
      item
        EditButtons = <>
        FieldName = 'RegionName'
        Footers = <>
        Title.Caption = #1056#1072#1081#1086#1085
        Width = 122
      end
      item
        EditButtons = <>
        FieldName = 'PopulatedPointName'
        Footers = <>
        Title.Caption = #1053#1072#1089#1077#1083#1077#1085#1085#1099#1081' '#1087#1091#1085#1082#1090
        Width = 122
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 138
      end
      item
        EditButtons = <>
        FieldName = 'MainOrganization'
        Footers = <>
        Title.Caption = #1054#1089#1085#1086#1074#1085#1086#1077' '#1102#1088'. '#1083#1080#1094#1086
        Width = 141
      end
      item
        EditButtons = <>
        FieldName = 'TradeRegionName'
        Footers = <>
        Title.Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1088#1077#1075#1080#1086#1085
        Width = 114
      end
      item
        EditButtons = <>
        FieldName = 'TypeTradePointName'
        Footers = <>
        Title.Caption = #1058#1080#1087' '#1090#1086#1088#1075#1086#1074#1086#1081' '#1090#1086#1095#1082#1080
        Width = 108
      end
      item
        EditButtons = <>
        FieldName = 'Sektor'
        Footers = <>
        Title.Caption = #1057#1077#1082#1090#1086#1088
        Width = 75
      end
      item
        EditButtons = <>
        FieldName = 'Note'
        Footers = <>
        Title.Caption = #1048#1085#1092#1086
        Width = 254
      end
      item
        EditButtons = <>
        FieldName = 'TradePointNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 46
      end
      item
        EditButtons = <>
        FieldName = 'NotWork'
        Footers = <>
        Title.Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
        Width = 66
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 482
    Width = 854
    Height = 19
    Panels = <
      item
        Alignment = taRightJustify
        Text = #1060#1080#1083#1100#1090#1088
        Width = 60
      end
      item
        Text = #1041#1077#1079' '#1092#1080#1083#1100#1090#1088#1072
        Width = 600
      end
      item
        Width = 50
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
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aWithOutFilter: TAction
      Category = 'Filter'
      Caption = #1041#1077#1079' '#1092#1080#1083#1100#1090#1088#1072
      ShortCut = 16449
      OnExecute = aWithOutFilterExecute
    end
    object aFilterNotWork: TAction
      Category = 'Filter'
      Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1102#1097#1080#1077
      ShortCut = 16462
      OnExecute = aFilterNotWorkExecute
    end
    object aFilterWork: TAction
      Category = 'Filter'
      Caption = #1056#1072#1073#1086#1090#1072#1102#1097#1080#1077
      ShortCut = 16471
      OnExecute = aFilterWorkExecute
    end
    object aFilter: TAction
      Category = 'Filter'
      Caption = #1055#1086#1080#1089#1082' '#1087#1086' '#1074#1093#1086#1078#1076#1077#1085#1080#1102
      ShortCut = 16454
      OnExecute = aFilterExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N1: TMenuItem
      Action = aAdd
    end
    object N3: TMenuItem
      Action = aEdit
    end
    object N9: TMenuItem
      Caption = '-'
    end
    object N8: TMenuItem
      Caption = #1060#1080#1083#1100#1090#1088
      object N10: TMenuItem
        Action = aWithOutFilter
      end
      object N11: TMenuItem
        Action = aFilterNotWork
      end
      object N12: TMenuItem
        Action = aFilterWork
      end
      object N13: TMenuItem
        Action = aFilter
      end
    end
    object N14: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = aExit
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 272
    Top = 144
    object N2: TMenuItem
      Action = aWithOutFilter
    end
    object N4: TMenuItem
      Action = aFilterNotWork
    end
    object N6: TMenuItem
      Action = aFilterWork
    end
    object N7: TMenuItem
      Action = aFilter
    end
  end
end
