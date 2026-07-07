object fmEditRoute: TfmEditRoute
  Left = 134
  Top = 105
  Width = 696
  Height = 480
  Caption = #1052#1072#1088#1096#1088#1091#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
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
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = aAdd
    end
    object ToolButton5: TToolButton
      Left = 87
      Top = 0
      Action = aDel
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton2: TToolButton
      Left = 174
      Top = 0
      Action = aExcel
    end
    object ToolButton4: TToolButton
      Left = 261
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
    object DBText3: TDBText
      Left = 16
      Top = 8
      Width = 377
      Height = 17
      Align = alRight
      Alignment = taRightJustify
      DataField = 'RouteName'
      DataSource = fmSupplyPlanDetail.dsSupplyPlanDetail
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 464
      Top = 8
      Width = 32
      Height = 13
      Caption = 'Label1'
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 79
    Width = 680
    Height = 362
    Align = alClient
    AllowedOperations = [alopUpdateEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsEditRoute
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'OrderNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #8470
        Width = 40
      end
      item
        EditButtons = <>
        FieldName = 'TradePointNo'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1050#1086#1076' '#1090#1086#1095#1082#1080
      end
      item
        EditButtons = <>
        FieldName = 'TradePointName'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Width = 470
      end
      item
        Alignment = taCenter
        EditButtons = <>
        EditMask = '00:00'
        FieldName = 'PlanTime'
        Footers = <>
        Title.Caption = #1042#1088#1077#1084#1103' '#1076#1086#1089#1090#1072#1074#1082#1080
        Width = 90
      end
      item
        EditButtons = <>
        FieldName = 'PlanWeight'
        Footers = <>
        Title.Caption = #1042#1077#1089', '#1090#1086#1085
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 80
    Top = 136
    object aAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1090#1086#1095#1082#1091
      ImageIndex = 3
      ShortCut = 45
      OnExecute = aAddExecute
    end
    object aDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1090#1086#1095#1082#1091
      ImageIndex = 4
      ShortCut = 46
      OnExecute = aDelExecute
      OnUpdate = aDelUpdate
    end
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = aExitExecute
    end
    object aExcel: TAction
      Caption = #1069#1082#1089#1087#1086#1088#1090' '#1074' Excel'
      ImageIndex = 19
      OnExecute = aExcelExecute
    end
  end
  object quEditRoute: TRxQuery
    CachedUpdates = True
    BeforePost = quEditRouteBeforePost
    BeforeDelete = quEditRouteBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select TP.TradePointNo, TP.TradePointName,SPD.PlanTime,SPD.PlanW' +
        'eight,'
      
        '           TP.Address ,  SPD.SupplyPlanDetailNo, SPD.PlanDayNo, ' +
        'SPD.RouteID,SPD.SupplyPlanNo, '
      '           ROW_NUMBER() OVER (Order By %_orderBy) OrderNo'
      ''
      
        'from SupplyPlanDetail SPD join Tradepoint TP on SPD.TradePointNo' +
        '=TP.TradePointNo'
      'where SupplyPlanNo = :PlanNo'
      ' and  RouteId = :RouteID'
      ' and  PlanDayNo  = :DayNo '
      'order by %_orderBy'
      '')
    UpdateObject = uEditRoute
    Macros = <
      item
        DataType = ftString
        Name = '_orderBy'
        ParamType = ptInput
        Value = 'TradePointName'
      end>
    Left = 288
    Top = 128
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PlanNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'RouteID'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'DayNo'
        ParamType = ptInput
      end>
    object quEditRouteTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
      Origin = 'TradePointNo'
    end
    object quEditRouteTradePointName: TStringField
      FieldName = 'TradePointName'
      Origin = 'TradePointName'
      FixedChar = True
      Size = 100
    end
    object quEditRoutePlanTime: TDateTimeField
      FieldName = 'PlanTime'
      Origin = 'PlanTime'
      DisplayFormat = 'hh:mm'
    end
    object quEditRoutePlanWeight: TBCDField
      FieldName = 'PlanWeight'
      Origin = 'PlanWeight'
      Precision = 18
      Size = 3
    end
    object quEditRouteAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 250
    end
    object quEditRouteOrderNo: TBCDField
      FieldName = 'OrderNo'
      Origin = 'OrderNo'
      Precision = 19
      Size = 0
    end
    object quEditRouteSupplyPlanDetailNo: TIntegerField
      FieldName = 'SupplyPlanDetailNo'
    end
    object quEditRoutePlanDayNo: TSmallintField
      FieldName = 'PlanDayNo'
    end
    object quEditRouteRouteID: TIntegerField
      FieldName = 'RouteID'
    end
    object quEditRouteSupplyPlanNo: TIntegerField
      FieldName = 'SupplyPlanNo'
    end
  end
  object dsEditRoute: TDataSource
    DataSet = quEditRoute
    Left = 288
    Top = 176
  end
  object uEditRoute: TUpdateSQL
    ModifySQL.Strings = (
      'update SupplyPlanDetail'
      'set'
      '  TradePointNo = :TradePointNo,'
      '  PlanTime = :PlanTime,'
      '  PlanWeight = :PlanWeight,'
      '  SupplyPlanDetailNo = :SupplyPlanDetailNo,'
      '  PlanDayNo = :PlanDayNo,'
      '  RouteID = :RouteID,'
      '  SupplyPlanNo = :SupplyPlanNo'
      'where'
      '  SupplyPlanDetailNo = :OLD_SupplyPlanDetailNo')
    InsertSQL.Strings = (
      'insert into SupplyPlanDetail'
      
        '  (TradePointNo, PlanTime, PlanWeight, SupplyPlanDetailNo, PlanD' +
        'ayNo, RouteID, '
      '   SupplyPlanNo)'
      'values'
      
        '  (:TradePointNo, :PlanTime, :PlanWeight, :SupplyPlanDetailNo, :' +
        'PlanDayNo, '
      '   :RouteID, :SupplyPlanNo)')
    DeleteSQL.Strings = (
      'delete from SupplyPlanDetail'
      'where'
      '  SupplyPlanDetailNo = :OLD_SupplyPlanDetailNo')
    Left = 288
    Top = 224
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 400
    Top = 176
  end
end
