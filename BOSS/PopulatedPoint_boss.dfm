object fmPopulatedPoint: TfmPopulatedPoint
  Left = 535
  Top = 356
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
    Height = 26
    AutoSize = True
    ButtonHeight = 24
    ButtonWidth = 56
    Caption = 'ToolBar1'
    Flat = True
    ShowCaptions = True
    TabOrder = 0
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Caption = #1060#1080#1083#1100#1090#1088
      DropdownMenu = PopupMenu2
      ImageIndex = 5
      Style = tbsDropDown
      OnClick = aFilterRegionExecute
    end
    object ToolButton4: TToolButton
      Left = 75
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      OnClick = aExitExecute
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 26
    Width = 833
    Height = 424
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsPopulatedPoint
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
    Left = 160
    Top = 72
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
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnClick = aExitExecute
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
  object quPopulatedPoint: TRxQuery
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      
        'SELECT PopulatedPointNo, PopulatedPointName, TypePopulatedPointN' +
        'o, RegionNo, TypePopulatedPointName, RegionName, '
      'StateName, LookupName '
      'FROM PopulatedPoint'
      'where %_Where'
      'ORDER BY %_OrderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_Where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'PopulatedPointName, StateName, RegionName'
      end>
    Left = 528
    Top = 104
    object quPopulatedPointPopulatedPointNo: TSmallintField
      FieldName = 'PopulatedPointNo'
      Origin = 'PopulatedPointNo'
    end
    object quPopulatedPointPopulatedPointName: TStringField
      FieldName = 'PopulatedPointName'
      Origin = 'PopulatedPointName'
      FixedChar = True
      Size = 250
    end
    object quPopulatedPointTypePopulatedPointNo: TSmallintField
      FieldName = 'TypePopulatedPointNo'
      Origin = 'TypePopulatedPointNo'
    end
    object quPopulatedPointRegionNo: TSmallintField
      FieldName = 'RegionNo'
      Origin = 'RegionNo'
    end
    object quPopulatedPointTypePopulatedPointName: TStringField
      FieldName = 'TypePopulatedPointName'
      Origin = 'TypePopulatedPointName'
      FixedChar = True
      Size = 250
    end
    object quPopulatedPointRegionName: TStringField
      FieldName = 'RegionName'
      Origin = 'RegionName,PopulatedPointName'
      FixedChar = True
      Size = 250
    end
    object quPopulatedPointStateName: TStringField
      FieldName = 'StateName'
      Origin = 'StateName,RegionName,PopulatedPointName'
      FixedChar = True
      Size = 250
    end
    object quPopulatedPointLookupName: TStringField
      FieldName = 'LookupName'
      Origin = 'LookupName'
      FixedChar = True
      Size = 255
    end
  end
  object dsPopulatedPoint: TDataSource
    DataSet = quPopulatedPoint
    Left = 528
    Top = 168
  end
end
