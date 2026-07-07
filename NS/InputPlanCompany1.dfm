object fmBudget_InputPlanCompany: TfmBudget_InputPlanCompany
  Left = 227
  Top = 413
  Width = 792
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
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 776
    Height = 42
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 38
        Width = 772
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 759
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
        Enabled = False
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
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 42
    Width = 776
    Height = 411
    Align = alClient
    DataSource = dsInputPlanCompany
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    FrozenCols = 1
    PopupMenu = PopupMenu1
    SumList.Active = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnColumnMoved = DBGridEh1ColumnMoved
    OnKeyPress = DBGridEh1KeyPress
    OnSumListAfterRecalcAll = DBGridEh1SumListAfterRecalcAll
    Columns = <
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
      end
      item
        EditButtons = <>
        FieldName = 'SummaBuyingPred'
        Footer.FieldName = 'SummaBuyingPred'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072'|'#1087#1088#1086#1096#1083#1099#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090
        Width = 72
      end
      item
        EditButtons = <>
        FieldName = 'SummaBuyingPlanPred'
        Footer.FieldName = 'SummaBuyingPlanPred'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072'|'#1087#1088#1086#1096#1083#1099#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'PercentBuyingPlanPred'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072'|'#1087#1088#1086#1096#1083#1099#1081' '#1084#1077#1089#1103#1094'|% '#1074#1099#1087#1086#1083'- '#1085#1077#1085#1080#1103
        Width = 53
      end
      item
        EditButtons = <>
        FieldName = 'SummaBuyingCurr'
        Footer.FieldName = 'SummaBuyingCurr'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090
        Width = 72
      end
      item
        Color = clBtnFace
        EditButtons = <>
        FieldName = 'SummaBuyingPlan'
        Footer.FieldName = 'SummaBuyingPlan'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085
        Width = 79
      end
      item
        EditButtons = <>
        FieldName = 'PercentBuyingPlan'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1091#1087#1082#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|% '#1074#1099#1087#1086#1083'- '#1085#1077#1085#1080#1103
        Width = 56
      end
      item
        EditButtons = <>
        FieldName = 'Balance'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1041#1072#1083#1072#1085#1089' '#1087#1083#1072#1085#1086#1074' '#1079#1072#1082#1091#1087#1082#1072'- '#1087#1088#1086#1076#1072#1078#1072
      end
      item
        EditButtons = <>
        FieldName = 'SummaInPred'
        Footer.FieldName = 'SummaInPred'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|'#1079#1072#1082#1091#1087#1086#1095#1085#1099#1077' '#1094#1077#1085#1099
        Width = 72
      end
      item
        EditButtons = <>
        FieldName = 'SummaOutPred'
        Footer.FieldName = 'SummaOutPred'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|'#1087#1088#1086#1076#1072#1078#1085#1099#1077' '#1094#1077#1085#1099
        Width = 74
      end
      item
        EditButtons = <>
        FieldName = 'PercentNac'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|% '#1085#1072#1094#1077#1085#1082#1080
      end
      item
        EditButtons = <>
        FieldName = 'PribPred'
        Footer.FieldName = 'PribPred'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|'#1087#1088#1080#1073#1099#1083#1100
        Width = 76
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlanInPred'
        Footer.FieldName = 'SummaPlanInPred'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|'#1079#1072#1082#1091#1087#1086#1095#1085#1099#1077' '#1094#1077#1085#1099
        Width = 67
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlanPred'
        Footer.FieldName = 'SummaPlanPred'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|'#1087#1088#1086#1076#1072#1078#1085#1099#1077' '#1094#1077#1085#1099
        Width = 73
      end
      item
        EditButtons = <>
        FieldName = 'PercentPlanPred'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|% '#1085#1072#1094#1077#1085#1082#1080
        Width = 53
      end
      item
        EditButtons = <>
        FieldName = 'PercentSalePlanPred'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1087#1088#1077#1076#1099#1076#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|% '#1074#1099#1087#1086#1083'- '#1085#1077#1085#1080#1103' '#1087#1083#1072#1085#1072
        Width = 58
      end
      item
        EditButtons = <>
        FieldName = 'SummaInCurr'
        Footer.FieldName = 'SummaInCurr'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|'#1079#1072#1082#1091#1087#1086#1095#1085#1099#1077' '#1094#1077#1085#1099
        Width = 70
      end
      item
        EditButtons = <>
        FieldName = 'SummaOutCurr'
        Footer.FieldName = 'SummaOutCurr'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|'#1087#1088#1086#1076#1072#1078#1085#1099#1077' '#1094#1077#1085#1099
        Width = 72
      end
      item
        EditButtons = <>
        FieldName = 'PercentNacCurr'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|% '#1085#1072#1094#1077#1085#1082#1080
        Width = 52
      end
      item
        EditButtons = <>
        FieldName = 'Prib'
        Footer.FieldName = 'Prib'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1092#1072#1082#1090'|'#1087#1088#1080#1073#1099#1083#1100
        Width = 78
      end
      item
        EditButtons = <>
        FieldName = 'SummaPlanIn'
        Footer.FieldName = 'SummaPlanIn'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|'#1079#1072#1082#1091#1087#1086#1095#1085#1099#1077' '#1094#1077#1085#1099
        Width = 78
      end
      item
        Color = clBtnFace
        EditButtons = <>
        FieldName = 'SummaPlan'
        Footer.FieldName = 'SummaPlan'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|'#1087#1088#1086#1076#1072#1078#1085#1099#1077' '#1094#1077#1085#1099
        Width = 82
      end
      item
        Color = clBtnFace
        EditButtons = <>
        FieldName = 'PercentPlan'
        Footer.ValueType = fvtStaticText
        Footers = <>
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|% '#1085#1072#1094#1077#1085#1082#1080
        Width = 52
      end
      item
        EditButtons = <>
        FieldName = 'SummaNacCalc'
        Footer.FieldName = 'SummaNacCalc'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|'#1087#1088#1080#1073#1099#1083#1100
        Width = 55
      end
      item
        EditButtons = <>
        FieldName = 'PercentUp'
        Footer.ValueType = fvtStaticText
        Footers = <>
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|'#1087#1083#1072#1085'|% '#1087#1088#1080#1088#1086#1089#1090#1072
        Width = 57
      end
      item
        EditButtons = <>
        FieldName = 'PercentSalePlan'
        Footer.ValueType = fvtStaticText
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1088#1086#1076#1072#1078#1072'|'#1090#1077#1082#1091#1097#1080#1081' '#1084#1077#1089#1103#1094'|% '#1074#1099#1087#1086#1083'- '#1085#1077#1085#1080#1103' '#1087#1083#1072#1085#1072
      end>
  end
  object spInputPlanCompany: TStoredProc
    CachedUpdates = True
    OnCalcFields = spInputPlanCompanyCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.InputPlanCompany2'
    UpdateObject = UpdateSQL1
    Left = 187
    Top = 176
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
        Value = '0'
      end
      item
        DataType = ftString
        Name = '@VidNakl'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@VidNaklP'
        ParamType = ptInput
        Value = '(1,4)'
      end>
    object spInputPlanCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object spInputPlanCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spInputPlanCompanySummaBuyingPred: TBCDField
      FieldName = 'SummaBuyingPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanySummaBuyingPlanPred: TBCDField
      DisplayWidth = 20
      FieldName = 'SummaBuyingPlanPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanyPercentBuyingPlanPred: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentBuyingPlanPred'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object spInputPlanCompanySummaBuyingCurr: TBCDField
      FieldName = 'SummaBuyingCurr'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanySummaBuyingPlan: TBCDField
      DisplayWidth = 20
      FieldName = 'SummaBuyingPlan'
      OnChange = spInputPlanCompanySummaPlanChange
      DisplayFormat = '#,##0.00'
      EditFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanyPercentBuyingPlan: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentBuyingPlan'
      DisplayFormat = '#,##0.00'
      EditFormat = '0.00'
      Calculated = True
    end
    object spInputPlanCompanyBalance: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Balance'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object spInputPlanCompanySummaInPred: TBCDField
      FieldName = 'SummaInPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanySummaOutPred: TBCDField
      FieldName = 'SummaOutPred'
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
    object spInputPlanCompanySummaPlanInPred: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SummaPlanInPred'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object spInputPlanCompanySummaPlanPred: TBCDField
      FieldName = 'SummaPlanPred'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanyPercentPlanPred: TBCDField
      FieldName = 'PercentPlanPred'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanCompanyPercentSalePlanPred: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentSalePlanPred'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object spInputPlanCompanySummaInCurr: TBCDField
      FieldName = 'SummaInCurr'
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
    object spInputPlanCompanyPercentNacCurr: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentNacCurr'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object spInputPlanCompanyPrib: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'Prib'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object spInputPlanCompanySummaPlanIn: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'SummaPlanIn'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
    object spInputPlanCompanySummaPlan: TBCDField
      FieldName = 'SummaPlan'
      OnChange = spInputPlanCompanySummaPlanChange
      DisplayFormat = '#,##0.00'
      EditFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spInputPlanCompanyPercentPlan: TBCDField
      FieldName = 'PercentPlan'
      OnChange = spInputPlanCompanySummaPlanChange
      DisplayFormat = '#,##0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spInputPlanCompanySummaNacCalc: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaNacCalc'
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
    object spInputPlanCompanyPercentSalePlan: TCurrencyField
      FieldKind = fkCalculated
      FieldName = 'PercentSalePlan'
      DisplayFormat = '#,##0.00'
      Calculated = True
    end
  end
  object dsInputPlanCompany: TDataSource
    DataSet = spInputPlanCompany
    Left = 187
    Top = 232
  end
  object UpdateSQL1: TUpdateSQL
    Left = 184
    Top = 280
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
    Left = 304
    Top = 200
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
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 392
    Top = 200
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
    Left = 400
    Top = 264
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
    Left = 305
    Top = 256
  end
end
