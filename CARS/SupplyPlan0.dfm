object fmSupplyPlan: TfmSupplyPlan
  Left = 446
  Top = 105
  Width = 426
  Height = 480
  Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1103' '#1087#1086#1089#1090#1072#1074#1086#1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 410
    Height = 38
    AutoSize = True
    ButtonHeight = 36
    ButtonWidth = 58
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
    object ToolButton4: TToolButton
      Left = 174
      Top = 0
      Action = aExit
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 38
    Width = 410
    Height = 67
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 10
      Width = 96
      Height = 13
      Caption = #1053#1072#1095#1072#1083#1100#1085#1099#1081' '#1087#1077#1088#1080#1086#1076
    end
    object Label2: TLabel
      Left = 16
      Top = 42
      Width = 89
      Height = 13
      Caption = #1050#1086#1085#1077#1095#1085#1099#1081' '#1087#1077#1088#1080#1086#1076
    end
    object DateTimePicker1: TDateTimePicker
      Left = 128
      Top = 8
      Width = 121
      Height = 21
      Date = 42284.000000000000000000
      Format = 'MMMM yyyy '#1075'.'
      Time = 42284.000000000000000000
      DateFormat = dfLong
      DateMode = dmUpDown
      TabOrder = 0
      OnChange = DateTimePicker1Change
    end
    object DateTimePicker2: TDateTimePicker
      Left = 128
      Top = 40
      Width = 121
      Height = 21
      Date = 42284.000000000000000000
      Format = 'MMMM yyyy '#1075'.'
      Time = 42284.000000000000000000
      DateFormat = dfLong
      DateMode = dmUpDown
      TabOrder = 1
      OnChange = DateTimePicker1Change
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 105
    Width = 410
    Height = 336
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsSupplyPlan
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 2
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
        FieldName = 'SupplyPlanNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
      end
      item
        EditButtons = <>
        FieldName = 'YearNo'
        Footers = <>
        Title.Caption = #1043#1086#1076
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'TPMonthName'
        Footers = <>
        Title.Caption = #1052#1077#1089#1103#1094
        Width = 100
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 96
    Top = 176
    object aAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = aAddExecute
    end
    object aEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 7
      ShortCut = 115
      OnExecute = aEditExecute
    end
    object aDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = aDelExecute
    end
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = aExitExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 88
    Top = 232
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
    object N5: TMenuItem
      Action = aExit
    end
  end
  object quSupplyPlan: TRxQuery
    CachedUpdates = True
    BeforePost = quSupplyPlanBeforePost
    BeforeDelete = quSupplyPlanBeforeDelete
    OnNewRecord = quSupplyPlanNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SupplyPlanNo, MonthNo, YearNo, TPMonthName,'
      
        '          dateadd(dd, 0, dateadd(mm, MonthNo-1, dateadd(yy,YearN' +
        'o-1900, CONVERT(smalldatetime,0))))  DatePlan'
      
        'from SupplyPlan join TPMonth on SupplyPlan.MonthNo = TPMonth.TPM' +
        'onthNo'
      'where %_where'
      'order by %_OrderBy ')
    UpdateObject = uSupplyPlan
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'YearNo, MonthNo'
      end>
    Left = 256
    Top = 176
    object quSupplyPlanSupplyPlanNo: TIntegerField
      FieldName = 'SupplyPlanNo'
      Origin = 'SupplyPlanNo'
    end
    object quSupplyPlanMonthNo: TSmallintField
      FieldName = 'MonthNo'
      Origin = 'MonthNo'
    end
    object quSupplyPlanYearNo: TSmallintField
      FieldName = 'YearNo'
      Origin = 'YearNo'
    end
    object quSupplyPlanDatePlan: TDateTimeField
      FieldName = 'DatePlan'
    end
    object quSupplyPlanTPMonthName: TStringField
      FieldName = 'TPMonthName'
      Origin = 'TPMonthName'
      FixedChar = True
    end
    object quSupplyPlanMonthLC: TStringField
      FieldKind = fkLookup
      FieldName = 'MonthLC'
      LookupDataSet = quMonth
      LookupKeyFields = 'TPMonthNo'
      LookupResultField = 'TPMonthName'
      KeyFields = 'MonthNo'
      Lookup = True
    end
  end
  object dsSupplyPlan: TDataSource
    DataSet = quSupplyPlan
    Left = 256
    Top = 232
  end
  object uSupplyPlan: TUpdateSQL
    ModifySQL.Strings = (
      'update SupplyPlan'
      'set'
      '  SupplyPlanNo = :SupplyPlanNo,'
      '  MonthNo = :MonthNo,'
      '  YearNo = :YearNo'
      'where'
      '  SupplyPlanNo = :OLD_SupplyPlanNo')
    InsertSQL.Strings = (
      'insert into SupplyPlan'
      '  (SupplyPlanNo, MonthNo, YearNo)'
      'values'
      '  (:SupplyPlanNo, :MonthNo, :YearNo)')
    DeleteSQL.Strings = (
      'delete from SupplyPlan'
      'where'
      '  SupplyPlanNo = :OLD_SupplyPlanNo')
    Left = 256
    Top = 288
  end
  object quMonth: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from TPMonth')
    Left = 344
    Top = 176
    object quMonthTPMonthNo: TSmallintField
      FieldName = 'TPMonthNo'
      Origin = 'BASE.TPMonth.TPMonthNo'
    end
    object quMonthTPMonthName: TStringField
      FieldName = 'TPMonthName'
      Origin = 'BASE.TPMonth.TPMonthName'
      FixedChar = True
    end
  end
end
