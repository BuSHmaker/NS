object fmInputPlanCompany: TfmInputPlanCompany
  Left = 70
  Top = 78
  Width = 652
  Height = 492
  Caption = #1055#1083#1072#1085
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 42
    Width = 644
    Height = 416
    Align = alClient
    DataSource = dsInputPlanCompany
    PopupMenu = PopupMenu1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'CompanyName'
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOutPred'
        ReadOnly = True
        Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1077#1076
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PercentNac'
        ReadOnly = True
        Title.Caption = '% '#1085#1072#1094'.'
        Width = 44
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PribPred'
        ReadOnly = True
        Title.Caption = #1055#1088#1080#1073#1099#1083#1100
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaPlan'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clTeal
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Title.Caption = #1055#1083#1072#1085
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PercentPlan'
        Title.Caption = #1055#1083#1072#1085'.% '#1085#1072#1094'.'
        Width = 66
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaBuyingPlan'
        Title.Caption = #1055#1083#1072#1085' '#1079#1072#1082#1091#1087'.'
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PercentUp'
        Title.Caption = '%'#1087#1088#1080#1088#1086#1089#1090
        Width = 52
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaNacCalc'
        ReadOnly = True
        Title.Caption = #1055#1088#1077#1076#1087'. '#1087#1088#1080#1073'.'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOutCurr'
        ReadOnly = True
        Title.Caption = #1057#1091#1084#1084#1072' '#1092#1072#1082#1090
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PercendDone'
        ReadOnly = True
        Title.Caption = '% '#1074#1099#1087'-'#1103
        Width = 47
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaPlanPred'
        Title.Caption = #1055#1088#1077#1076'. '#1087#1083#1072#1085
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PercentPlanPred'
        Title.Caption = #1055#1088#1077#1076'.'#1087#1083#1072#1085'.%'#1085#1072#1094'.'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaBuyingPlanPred'
        Title.Caption = #1055#1083#1072#1085' '#1079#1072#1082#1091#1087'. '#1087#1088#1077#1076'.'
        Width = 95
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 644
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 640
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 627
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
        Action = acPrint
      end
      object ToolButton3: TToolButton
        Left = 87
        Top = 0
        Action = acExcel
      end
      object ToolButton2: TToolButton
        Left = 174
        Top = 0
        Action = acExit
      end
    end
  end
  object spInputPlanCompany: TStoredProc
    CachedUpdates = True
    OnCalcFields = spInputPlanCompanyCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanCompany'
    UpdateObject = UpdateSQL1
    Left = 184
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftBoolean
        Name = '@ToPrice'
        ParamType = ptInput
        Value = False
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
        Value = '(0)'
      end>
    object spInputPlanCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spInputPlanCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spInputPlanCompanySummaOutPred: TBCDField
      FieldName = 'SummaOutPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanySummaInPred: TBCDField
      FieldName = 'SummaInPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanySummaOutCurr: TBCDField
      FieldName = 'SummaOutCurr'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanySummaPlan: TBCDField
      FieldName = 'SummaPlan'
      OnChange = spInputPlanCompanySummaPlanChange
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanyPercentNac: TBCDField
      FieldKind = fkCalculated
      FieldName = 'PercentNac'
      DisplayFormat = '#,##0.00'
      Size = 2
      Calculated = True
    end
    object spInputPlanCompanyPribPred: TBCDField
      FieldKind = fkCalculated
      FieldName = 'PribPred'
      DisplayFormat = '#,##0.00'
      Size = 2
      Calculated = True
    end
    object spInputPlanCompanyPercentUp: TBCDField
      FieldName = 'PercentUp'
      OnChange = spInputPlanCompanyPercentUpChange
      DisplayFormat = '#,##0.00'
      Size = 2
    end
    object spInputPlanCompanySummaNacCalc: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaNacCalc'
      DisplayFormat = '#,##0.00'
      Size = 2
      Calculated = True
    end
    object spInputPlanCompanyPercendDone: TBCDField
      FieldKind = fkCalculated
      FieldName = 'PercendDone'
      DisplayFormat = '#,##0.00'
      Size = 2
      Calculated = True
    end
    object spInputPlanCompanySummaPlanPred: TBCDField
      FieldName = 'SummaPlanPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanyPercentPlan: TBCDField
      FieldName = 'PercentPlan'
      OnChange = spInputPlanCompanySummaPlanChange
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanCompanyPercentPlanPred: TBCDField
      FieldName = 'PercentPlanPred'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanCompanySummaBuyingPlanPred: TBCDField
      DisplayWidth = 20
      FieldName = 'SummaBuyingPlanPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanySummaBuyingPlan: TBCDField
      DisplayWidth = 20
      FieldName = 'SummaBuyingPlan'
      OnChange = spInputPlanCompanySummaPlanChange
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
  end
  object dsInputPlanCompany: TDataSource
    DataSet = spInputPlanCompany
    Left = 184
    Top = 136
  end
  object UpdateSQL1: TUpdateSQL
    Left = 184
    Top = 184
  end
  object quUpdatePlan: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists(select * from PlanCompany where DatePlan=:DatePlan and' +
        ' CompanyNo=:CompanyNo)'
      ' begin'
      
        '  update PlanCompany set SummaPlan=:Summa, PercentPlan = :Percen' +
        'tPlan, '
      '              SummaBuyingPlan=:SummaBuyingPlan'
      '  where DatePlan=:DatePlan and'
      '        CompanyNo=:CompanyNo'
      ' end'
      'else'
      ' begin'
      '  insert into PlanCompany'
      '   (DatePlan,CompanyNo,SummaPlan,PercentPlan,SummaBuyingPlan)'
      '  values'
      '   (:DatePlan,:CompanyNo,:Summa,:PercentPlan,:SummaBuyingPlan)'
      ' end;')
    Left = 352
    Top = 72
    ParamData = <
      item
        DataType = ftDate
        Name = 'DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CompanyNo'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Summa'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PercentPlan'
        ParamType = ptInput
        Value = 0c
      end
      item
        DataType = ftUnknown
        Name = 'SummaBuyingPlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftDate
        Name = 'DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CompanyNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DatePlan'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CompanyNo'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'Summa'
        ParamType = ptInput
      end
      item
        DataType = ftFloat
        Name = 'PercentPlan'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'SummaBuyingPlan'
        ParamType = ptUnknown
      end>
  end
  object quUpdatePlanShop: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'if exists(select * from PlanCompany where DatePlan=:DatePlan and' +
        ' CompanyNo=:CompanyNo)'
      ' begin'
      '  update PlanCompany set SummaPlanShop=:Summa'
      '  where DatePlan=:DatePlan and'
      '        CompanyNo=:CompanyNo'
      ' end'
      'else'
      ' begin'
      '  insert into PlanCompany'
      '   (DatePlan,CompanyNo,SummaPlanShop)'
      '  values'
      '   (:DatePlan,:CompanyNo,:Summa)'
      ' end;')
    Left = 432
    Top = 136
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Summa'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DatePlan'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'CompanyNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Summa'
        ParamType = ptUnknown
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 568
    Top = 144
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      Hint = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
    object acExcel: TAction
      Caption = #1069#1082#1089#1087#1086#1088#1090' '#1074' Excel'
      ImageIndex = 9
      ShortCut = 16453
      OnExecute = acExcelExecute
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      Hint = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnExecute = acExitExecute
    end
    object acAddPercentPredSumma: TAction
      Caption = '% '#1086#1090' '#1087#1088#1077#1076#1099#1076#1091#1097#1077#1075#1086' '#1092#1072#1082#1090#1072
      OnExecute = acAddPercentPredSummaExecute
    end
    object acAddPercentPredPlan: TAction
      Caption = '% '#1086#1090' '#1087#1088#1077#1076#1099#1076#1091#1097#1077#1075#1086' '#1087#1083#1072#1085#1072
      OnExecute = acAddPercentPredPlanExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 576
    Top = 240
    object Excel1: TMenuItem
      Action = acExcel
    end
    object N1: TMenuItem
      Action = acPrint
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Caption = #1059#1089#1090#1072#1085#1086#1074#1080#1090#1100' '#1087#1083#1072#1085' '#1082#1072#1082
      object N3: TMenuItem
        Action = acAddPercentPredSumma
      end
      object N4: TMenuItem
        Action = acAddPercentPredPlan
      end
    end
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 544
    Top = 80
  end
end
