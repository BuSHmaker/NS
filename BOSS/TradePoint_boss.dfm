object fmTradePoint_boss: TfmTradePoint_boss
  Left = 95
  Top = 212
  Width = 862
  Height = 529
  Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1090#1086#1095#1082#1080
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 854
    Height = 27
    AutoSize = True
    ButtonHeight = 25
    ButtonWidth = 58
    Caption = 'ToolBar1'
    Flat = True
    ShowCaptions = True
    TabOrder = 0
    object ToolButton3: TToolButton
      Left = 0
      Top = 0
      Caption = #1060#1080#1083#1100#1090#1088
      DropdownMenu = PopupMenu2
      ImageIndex = 5
      Style = tbsDropDown
    end
    object ToolButton4: TToolButton
      Left = 75
      Top = 0
      Action = aSelect
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 27
    Width = 854
    Height = 450
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsTradePoint
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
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
        Width = 340
      end
      item
        EditButtons = <>
        FieldName = 'StateName'
        Footers = <>
        Title.Caption = #1054#1073#1083#1072#1089#1090#1100
        Width = 146
      end
      item
        EditButtons = <>
        FieldName = 'RegionName'
        Footers = <>
        Title.Caption = #1056#1072#1081#1086#1085
        Width = 160
      end
      item
        EditButtons = <>
        FieldName = 'PopulatedPointName'
        Footers = <>
        Title.Caption = #1053#1072#1089#1077#1083#1077#1085#1085#1099#1081' '#1087#1091#1085#1082#1090
        Width = 180
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 170
      end
      item
        EditButtons = <>
        FieldName = 'MainOrganization'
        Footers = <>
        Title.Caption = #1054#1089#1085#1086#1074#1085#1086#1077' '#1102#1088'. '#1083#1080#1094#1086
        Width = 174
      end
      item
        EditButtons = <>
        FieldName = 'TradeRegionName'
        Footers = <>
        Title.Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1088#1077#1075#1080#1086#1085
        Width = 173
      end
      item
        EditButtons = <>
        FieldName = 'TypeTradePointName'
        Footers = <>
        Title.Caption = #1058#1080#1087' '#1090#1086#1088#1075#1086#1074#1086#1081' '#1090#1086#1095#1082#1080
        Width = 133
      end
      item
        EditButtons = <>
        FieldName = 'Note'
        Footers = <>
        Title.Caption = #1048#1085#1092#1086
        Width = 250
      end
      item
        EditButtons = <>
        FieldName = 'TradePointNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 56
      end
      item
        EditButtons = <>
        FieldName = 'NotWork'
        Footers = <>
        Title.Caption = #1053#1077' '#1088#1072#1073#1086#1090#1072#1077#1090
        Width = 82
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 477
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
    Left = 160
    Top = 72
    object aSelect: TAction
      Caption = #1042#1099#1073#1086#1088
      ImageIndex = 3
      ShortCut = 13
      OnExecute = aSelectExecute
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
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ShortCut = 27
      OnExecute = aExitExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N1: TMenuItem
      Action = aSelect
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
  object quTradePoint: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      
        'SELECT tp.TradePointNo, Address, Note, MainOrganization, Populat' +
        'edPointNo, TradePointName, TypeTradePointNo, '
      
        'TradeRegionNo, tp.PlanCategoryNo, StartTimeOfWork, EndTimeOfWork' +
        ', NotWork, StartTimeOfBreak, EndTimeOfBreak, '
      
        'GEOlongitude, GEOwidth, PopulatedPointName, TypeTradePointName, ' +
        'TradeRegionName, tp.PlanCategoryName, RegionName, '
      'StateName, tp.GroupDistributionNo, GroupDistributionName '
      'FROM TradePoint tp'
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
        Value = 'TradePointNo'
      end>
    Left = 464
    Top = 160
    object quTradePointTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
      Origin = 'TradePointNo'
    end
    object quTradePointAddress: TStringField
      FieldName = 'Address'
      Origin = 'Address'
      FixedChar = True
      Size = 250
    end
    object quTradePointNote: TStringField
      FieldName = 'Note'
      Origin = 'Note'
      FixedChar = True
      Size = 255
    end
    object quTradePointMainOrganization: TStringField
      FieldName = 'MainOrganization'
      Origin = 'MainOrganization'
      FixedChar = True
      Size = 250
    end
    object quTradePointPopulatedPointNo: TSmallintField
      FieldName = 'PopulatedPointNo'
      Origin = 'PopulatedPointNo'
    end
    object quTradePointTradePointName: TStringField
      FieldName = 'TradePointName'
      Origin = 'TradePointName'
      FixedChar = True
      Size = 100
    end
    object quTradePointTypeTradePointNo: TSmallintField
      FieldName = 'TypeTradePointNo'
      Origin = 'TypeTradePointNo'
    end
    object quTradePointTradeRegionNo: TSmallintField
      FieldName = 'TradeRegionNo'
      Origin = 'TradeRegionNo'
    end
    object quTradePointPlanCategoryNo: TSmallintField
      FieldName = 'PlanCategoryNo'
      Origin = 'PlanCategoryNo'
    end
    object quTradePointStartTimeOfWork: TDateTimeField
      FieldName = 'StartTimeOfWork'
      Origin = 'StartTimeOfWork'
    end
    object quTradePointEndTimeOfWork: TDateTimeField
      FieldName = 'EndTimeOfWork'
      Origin = 'EndTimeOfWork'
    end
    object quTradePointNotWork: TBooleanField
      FieldName = 'NotWork'
      Origin = 'NotWork'
    end
    object quTradePointStartTimeOfBreak: TDateTimeField
      FieldName = 'StartTimeOfBreak'
      Origin = 'StartTimeOfBreak'
    end
    object quTradePointEndTimeOfBreak: TDateTimeField
      FieldName = 'EndTimeOfBreak'
      Origin = 'EndTimeOfBreak'
    end
    object quTradePointGEOlongitude: TStringField
      FieldName = 'GEOlongitude'
      Origin = 'GEOlongitude'
      FixedChar = True
      Size = 30
    end
    object quTradePointGEOwidth: TStringField
      FieldName = 'GEOwidth'
      Origin = 'GEOwidth'
      FixedChar = True
      Size = 30
    end
    object quTradePointPopulatedPointName: TStringField
      FieldName = 'PopulatedPointName'
      Origin = 'PopulatedPointName'
      FixedChar = True
      Size = 250
    end
    object quTradePointTypeTradePointName: TStringField
      FieldName = 'TypeTradePointName'
      Origin = 'TypeTradePointName'
      FixedChar = True
      Size = 250
    end
    object quTradePointTradeRegionName: TStringField
      FieldName = 'TradeRegionName'
      Origin = 'TradeRegionName'
      FixedChar = True
      Size = 100
    end
    object quTradePointPlanCategoryName: TStringField
      FieldName = 'PlanCategoryName'
      Origin = 'PlanCategoryName'
      FixedChar = True
      Size = 100
    end
    object quTradePointRegionName: TStringField
      FieldName = 'RegionName'
      Origin = 'RegionName'
      FixedChar = True
      Size = 250
    end
    object quTradePointStateName: TStringField
      FieldName = 'StateName'
      Origin = 'StateName'
      FixedChar = True
      Size = 250
    end
    object quTradePointGroupDistributionNo: TSmallintField
      FieldName = 'GroupDistributionNo'
      Origin = 'GroupDistributionNo'
    end
    object quTradePointGroupDistributionName: TStringField
      FieldName = 'GroupDistributionName'
      Origin = 'GroupDistributionName'
      FixedChar = True
      Size = 250
    end
  end
  object dsTradePoint: TDataSource
    DataSet = quTradePoint
    Left = 464
    Top = 216
  end
end
