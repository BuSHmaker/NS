object fmSupplyPlanDetail: TfmSupplyPlanDetail
  Left = 134
  Top = 105
  Width = 696
  Height = 480
  Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077' '#1087#1086#1089#1090#1072#1074#1086#1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 680
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 87
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Action = aRefresh
    end
    object ToolButton5: TToolButton
      Left = 87
      Top = 0
      Action = aReculc
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton1: TToolButton
      Left = 174
      Top = 0
      Caption = #1052#1072#1088#1096#1088#1091#1090#1099
      DropdownMenu = PopupMenu1
      ImageIndex = 18
      PopupMenu = PopupMenu1
      Style = tbsDropDown
    end
    object ToolButton3: TToolButton
      Left = 276
      Top = 0
      Action = aCalcWeight
    end
    object ToolButton6: TToolButton
      Left = 363
      Top = 0
      Action = aExcel
    end
    object ToolButton4: TToolButton
      Left = 450
      Top = 0
      Action = aExit
    end
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 38
    Width = 680
    Height = 41
    Bands = <>
    object DBText2: TDBText
      Left = 136
      Top = 8
      Width = 57
      Height = 17
      Alignment = taRightJustify
      DataField = 'YearNo'
      DataSource = fmSupplyPlan.dsSupplyPlan
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBText3: TDBText
      Left = 16
      Top = 8
      Width = 113
      Height = 17
      Align = alRight
      Alignment = taRightJustify
      DataField = 'TPMonthName'
      DataSource = fmSupplyPlan.dsSupplyPlan
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 200
      Top = 8
      Width = 21
      Height = 13
      Caption = #1075#1086#1076
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 79
    Width = 680
    Height = 362
    Align = alClient
    AllowedOperations = [alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsSupplyPlanDetail
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FrozenCols = 1
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghEnterAsTab, dghDialogFind]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnEditButtonClick = DBGridEh1EditButtonClick
    Columns = <
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'RouteName'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1052#1072#1088#1096#1088#1091#1090
        Width = 287
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd1'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '1'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd2'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '2'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd3'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '3'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd4'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '4'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd5'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '5'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd6'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '6'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd7'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '7'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd8'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '8'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd9'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '9'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd10'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '10'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd11'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '11'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd12'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '12'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd13'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '13'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd14'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '14'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd15'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '15'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd16'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '16'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd17'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '17'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd18'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '18'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd19'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '19'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd20'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '20'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd21'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '21'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd22'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '22'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd23'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '23'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd24'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '24'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd25'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '25'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd26'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '26'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd27'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '27'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd28'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '28'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd29'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '29'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd30'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '30'
        Width = 50
      end
      item
        ButtonStyle = cbsEllipsis
        EditButtons = <>
        FieldName = 'd31'
        Footer.DisplayFormat = '00:00'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = '31'
        Width = 50
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 80
    Top = 136
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aAddRoute: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1084#1072#1088#1096#1088#1091#1090
      ImageIndex = 3
      ShortCut = 45
      OnExecute = aAddRouteExecute
      OnUpdate = aDelUpdate
    end
    object aRefresh: TAction
      Caption = #1054#1073#1085#1086#1074#1080#1090#1100
      ImageIndex = 21
      OnExecute = aRefreshExecute
    end
    object aDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1084#1072#1088#1096#1088#1091#1090' '#1087#1086' '#1074#1089#1077#1084' '#1076#1085#1103#1084
      ImageIndex = 4
      ShortCut = 16430
      OnExecute = aDelExecute
      OnUpdate = aDelUpdate
    end
    object aFullRefreshRoute: TAction
      Caption = #1055#1086#1083#1085#1086#1077' '#1086#1073#1085#1086#1074#1083#1077#1085#1080#1077' '#1084#1072#1088#1096#1088#1091#1090#1072
      OnExecute = aFullRefreshRouteExecute
      OnUpdate = aDelUpdate
    end
    object aDelDay: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1084#1072#1088#1096#1088#1091#1090' '#1074' '#1090#1077#1082#1091#1097#1077#1084' '#1076#1085#1077
      ImageIndex = 7
      ShortCut = 46
      OnExecute = aDelDayExecute
      OnUpdate = aDelUpdate
    end
    object alRefreshRoute: TAction
      Caption = #1044#1086#1073#1072#1074#1083#1077#1085#1080#1077' '#1080#1085#1092'-'#1080#1080' '#1074' '#1090#1077#1082#1091#1097#1080#1081' '#1084#1072#1088#1096#1088#1091#1090' '#1080#1079' '#1073#1072#1079#1086#1074#1086#1075#1086
      OnExecute = alRefreshRouteExecute
      OnUpdate = aDelUpdate
    end
    object aReculc: TAction
      Caption = #1055#1077#1088#1077#1079#1072#1087#1086#1083#1085#1080#1090#1100
      ImageIndex = 22
      OnExecute = aReculcExecute
      OnUpdate = aDelUpdate
    end
    object aExcel: TAction
      Caption = #1069#1082#1089#1087#1086#1088#1090' '#1074' Excel'
      ImageIndex = 19
      OnExecute = aExcelExecute
    end
    object aCalcWeight: TAction
      Caption = #1056#1072#1089#1089#1095#1080#1090#1072#1090#1100' '#1074#1077#1089
      ImageIndex = 23
      OnExecute = aCalcWeightExecute
    end
  end
  object spSupplyPlanDetail: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.EditSupplyPlanDetail'
    Left = 256
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftInteger
        Name = '@SupplyPlanNo'
        ParamType = ptInput
      end>
    object spSupplyPlanDetailRouteID: TIntegerField
      FieldName = 'RouteID'
    end
    object spSupplyPlanDetailRouteName: TStringField
      FieldName = 'RouteName'
      FixedChar = True
      Size = 100
    end
    object spSupplyPlanDetaild1: TStringField
      FieldName = 'd1'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild2: TStringField
      FieldName = 'd2'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild3: TStringField
      FieldName = 'd3'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild4: TStringField
      FieldName = 'd4'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild5: TStringField
      FieldName = 'd5'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild6: TStringField
      FieldName = 'd6'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild7: TStringField
      FieldName = 'd7'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild8: TStringField
      FieldName = 'd8'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild9: TStringField
      FieldName = 'd9'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild10: TStringField
      FieldName = 'd10'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild11: TStringField
      FieldName = 'd11'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild12: TStringField
      FieldName = 'd12'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild13: TStringField
      FieldName = 'd13'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild14: TStringField
      FieldName = 'd14'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild15: TStringField
      FieldName = 'd15'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild16: TStringField
      FieldName = 'd16'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild17: TStringField
      FieldName = 'd17'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild18: TStringField
      FieldName = 'd18'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild19: TStringField
      FieldName = 'd19'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild20: TStringField
      FieldName = 'd20'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild21: TStringField
      FieldName = 'd21'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild22: TStringField
      FieldName = 'd22'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild23: TStringField
      FieldName = 'd23'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild24: TStringField
      FieldName = 'd24'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild25: TStringField
      FieldName = 'd25'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild26: TStringField
      FieldName = 'd26'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild27: TStringField
      FieldName = 'd27'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild28: TStringField
      FieldName = 'd28'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild29: TStringField
      FieldName = 'd29'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild30: TStringField
      FieldName = 'd30'
      FixedChar = True
      Size = 21
    end
    object spSupplyPlanDetaild31: TStringField
      FieldName = 'd31'
      FixedChar = True
      Size = 21
    end
  end
  object dsSupplyPlanDetail: TDataSource
    DataSet = spSupplyPlanDetail
    Left = 256
    Top = 200
  end
  object uSupplyPlanDetail: TUpdateSQL
    Left = 256
    Top = 256
  end
  object spFillSupplyPlanDetail: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.FillSupplyPlanDetail'
    Left = 368
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@SupplyPlanNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = '@RouteId'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Mode'
        ParamType = ptInput
      end>
    object IntegerField1: TIntegerField
      FieldName = 'RouteID'
    end
    object StringField1: TStringField
      FieldName = 'RouteName'
      FixedChar = True
      Size = 100
    end
    object StringField2: TStringField
      FieldName = 'd1'
      FixedChar = True
      Size = 21
    end
    object StringField3: TStringField
      FieldName = 'd2'
      FixedChar = True
      Size = 21
    end
    object StringField4: TStringField
      FieldName = 'd3'
      FixedChar = True
      Size = 21
    end
    object StringField5: TStringField
      FieldName = 'd4'
      FixedChar = True
      Size = 21
    end
    object StringField6: TStringField
      FieldName = 'd5'
      FixedChar = True
      Size = 21
    end
    object StringField7: TStringField
      FieldName = 'd6'
      FixedChar = True
      Size = 21
    end
    object StringField8: TStringField
      FieldName = 'd7'
      FixedChar = True
      Size = 21
    end
    object StringField9: TStringField
      FieldName = 'd8'
      FixedChar = True
      Size = 21
    end
    object StringField10: TStringField
      FieldName = 'd9'
      FixedChar = True
      Size = 21
    end
    object StringField11: TStringField
      FieldName = 'd10'
      FixedChar = True
      Size = 21
    end
    object StringField12: TStringField
      FieldName = 'd11'
      FixedChar = True
      Size = 21
    end
    object StringField13: TStringField
      FieldName = 'd12'
      FixedChar = True
      Size = 21
    end
    object StringField14: TStringField
      FieldName = 'd13'
      FixedChar = True
      Size = 21
    end
    object StringField15: TStringField
      FieldName = 'd14'
      FixedChar = True
      Size = 21
    end
    object StringField16: TStringField
      FieldName = 'd15'
      FixedChar = True
      Size = 21
    end
    object StringField17: TStringField
      FieldName = 'd16'
      FixedChar = True
      Size = 21
    end
    object StringField18: TStringField
      FieldName = 'd17'
      FixedChar = True
      Size = 21
    end
    object StringField19: TStringField
      FieldName = 'd18'
      FixedChar = True
      Size = 21
    end
    object StringField20: TStringField
      FieldName = 'd19'
      FixedChar = True
      Size = 21
    end
    object StringField21: TStringField
      FieldName = 'd20'
      FixedChar = True
      Size = 21
    end
    object StringField22: TStringField
      FieldName = 'd21'
      FixedChar = True
      Size = 21
    end
    object StringField23: TStringField
      FieldName = 'd22'
      FixedChar = True
      Size = 21
    end
    object StringField24: TStringField
      FieldName = 'd23'
      FixedChar = True
      Size = 21
    end
    object StringField25: TStringField
      FieldName = 'd24'
      FixedChar = True
      Size = 21
    end
    object StringField26: TStringField
      FieldName = 'd25'
      FixedChar = True
      Size = 21
    end
    object StringField27: TStringField
      FieldName = 'd26'
      FixedChar = True
      Size = 21
    end
    object StringField28: TStringField
      FieldName = 'd27'
      FixedChar = True
      Size = 21
    end
    object StringField29: TStringField
      FieldName = 'd28'
      FixedChar = True
      Size = 21
    end
    object StringField30: TStringField
      FieldName = 'd29'
      FixedChar = True
      Size = 21
    end
    object StringField31: TStringField
      FieldName = 'd30'
      FixedChar = True
      Size = 21
    end
    object StringField32: TStringField
      FieldName = 'd31'
      FixedChar = True
      Size = 21
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 80
    Top = 192
    object N1: TMenuItem
      Action = aAddRoute
    end
    object N2: TMenuItem
      Action = aDel
    end
    object N4: TMenuItem
      Action = aDelDay
    end
    object N3: TMenuItem
      Action = aFullRefreshRoute
    end
    object N5: TMenuItem
      Action = alRefreshRoute
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 616
    Top = 152
  end
  object spCalcWeight: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CalcWeightForRoutes'
    Left = 464
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@SupplyPlanNo'
        ParamType = ptInput
      end>
    object IntegerField2: TIntegerField
      FieldName = 'RouteID'
    end
    object StringField33: TStringField
      FieldName = 'RouteName'
      FixedChar = True
      Size = 100
    end
    object StringField34: TStringField
      FieldName = 'd1'
      FixedChar = True
      Size = 21
    end
    object StringField35: TStringField
      FieldName = 'd2'
      FixedChar = True
      Size = 21
    end
    object StringField36: TStringField
      FieldName = 'd3'
      FixedChar = True
      Size = 21
    end
    object StringField37: TStringField
      FieldName = 'd4'
      FixedChar = True
      Size = 21
    end
    object StringField38: TStringField
      FieldName = 'd5'
      FixedChar = True
      Size = 21
    end
    object StringField39: TStringField
      FieldName = 'd6'
      FixedChar = True
      Size = 21
    end
    object StringField40: TStringField
      FieldName = 'd7'
      FixedChar = True
      Size = 21
    end
    object StringField41: TStringField
      FieldName = 'd8'
      FixedChar = True
      Size = 21
    end
    object StringField42: TStringField
      FieldName = 'd9'
      FixedChar = True
      Size = 21
    end
    object StringField43: TStringField
      FieldName = 'd10'
      FixedChar = True
      Size = 21
    end
    object StringField44: TStringField
      FieldName = 'd11'
      FixedChar = True
      Size = 21
    end
    object StringField45: TStringField
      FieldName = 'd12'
      FixedChar = True
      Size = 21
    end
    object StringField46: TStringField
      FieldName = 'd13'
      FixedChar = True
      Size = 21
    end
    object StringField47: TStringField
      FieldName = 'd14'
      FixedChar = True
      Size = 21
    end
    object StringField48: TStringField
      FieldName = 'd15'
      FixedChar = True
      Size = 21
    end
    object StringField49: TStringField
      FieldName = 'd16'
      FixedChar = True
      Size = 21
    end
    object StringField50: TStringField
      FieldName = 'd17'
      FixedChar = True
      Size = 21
    end
    object StringField51: TStringField
      FieldName = 'd18'
      FixedChar = True
      Size = 21
    end
    object StringField52: TStringField
      FieldName = 'd19'
      FixedChar = True
      Size = 21
    end
    object StringField53: TStringField
      FieldName = 'd20'
      FixedChar = True
      Size = 21
    end
    object StringField54: TStringField
      FieldName = 'd21'
      FixedChar = True
      Size = 21
    end
    object StringField55: TStringField
      FieldName = 'd22'
      FixedChar = True
      Size = 21
    end
    object StringField56: TStringField
      FieldName = 'd23'
      FixedChar = True
      Size = 21
    end
    object StringField57: TStringField
      FieldName = 'd24'
      FixedChar = True
      Size = 21
    end
    object StringField58: TStringField
      FieldName = 'd25'
      FixedChar = True
      Size = 21
    end
    object StringField59: TStringField
      FieldName = 'd26'
      FixedChar = True
      Size = 21
    end
    object StringField60: TStringField
      FieldName = 'd27'
      FixedChar = True
      Size = 21
    end
    object StringField61: TStringField
      FieldName = 'd28'
      FixedChar = True
      Size = 21
    end
    object StringField62: TStringField
      FieldName = 'd29'
      FixedChar = True
      Size = 21
    end
    object StringField63: TStringField
      FieldName = 'd30'
      FixedChar = True
      Size = 21
    end
    object StringField64: TStringField
      FieldName = 'd31'
      FixedChar = True
      Size = 21
    end
  end
end
