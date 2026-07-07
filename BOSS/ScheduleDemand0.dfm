object fmScheduleDemand: TfmScheduleDemand
  Left = 209
  Top = 107
  Width = 367
  Height = 480
  Caption = #1056#1072#1089#1087#1080#1089#1072#1085#1080#1077' '#1079#1072#1082#1091#1087#1086#1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 359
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
      ImageIndex = 3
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
      ImageIndex = 4
    end
    object ToolButton4: TToolButton
      Left = 174
      Top = 0
      Action = aExit
      ImageIndex = 2
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 38
    Width = 359
    Height = 67
    Align = alTop
    TabOrder = 1
    Visible = False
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
      Date = 42284.555929363430000000
      Format = 'MMMM yyyy '#1075'.'
      Time = 42284.555929363430000000
      DateFormat = dfLong
      DateMode = dmUpDown
      TabOrder = 0
    end
    object DateTimePicker2: TDateTimePicker
      Left = 128
      Top = 40
      Width = 121
      Height = 21
      Date = 42284.555929363430000000
      Format = 'MMMM yyyy '#1075'.'
      Time = 42284.555929363430000000
      DateFormat = dfLong
      DateMode = dmUpDown
      TabOrder = 1
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 105
    Width = 359
    Height = 348
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsScDemand
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    Columns = <
      item
        Alignment = taLeftJustify
        EditButtons = <>
        FieldName = 'ScheduleDemandNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
      end
      item
        Alignment = taCenter
        EditButtons = <>
        FieldName = 'YearNo'
        Footers = <>
        Title.Caption = #1043#1086#1076
        Width = 103
      end
      item
        EditButtons = <>
        FieldName = 'MonthName'
        Footers = <>
        Title.Caption = #1052#1077#1089#1103#1094
        Width = 98
      end>
  end
  object ActionList1: TActionList
    Left = 96
    Top = 168
    object aAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 0
      ShortCut = 45
      OnExecute = aAddExecute
    end
    object aEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 1
      ShortCut = 115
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
  object quScDemand: TRxQuery
    CachedUpdates = True
    BeforePost = quScDemandBeforePost
    BeforeDelete = quScDemandBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ScheduleDemandNo, dbo.MonthName(MonthNo) MonthName, YearN' +
        'o, MonthNo'
      'from ScheduleDemand')
    UpdateObject = UpdateScDemand
    Macros = <>
    Left = 176
    Top = 176
    object quScDemandScheduleDemandNo: TIntegerField
      FieldName = 'ScheduleDemandNo'
    end
    object quScDemandMonthName: TStringField
      FieldName = 'MonthName'
      FixedChar = True
    end
    object quScDemandYearNo: TSmallintField
      FieldName = 'YearNo'
    end
    object quScDemandMonthNo: TSmallintField
      FieldName = 'MonthNo'
    end
  end
  object dsScDemand: TDataSource
    DataSet = quScDemand
    Left = 176
    Top = 232
  end
  object UpdateScDemand: TUpdateSQL
    ModifySQL.Strings = (
      'update ScheduleDemand'
      'set'
      '  ScheduleDemandNo = :ScheduleDemandNo,'
      '  YearNo = :YearNo,'
      '  MonthNo = :MonthNo'
      'where'
      '  ScheduleDemandNo = :OLD_ScheduleDemandNo')
    InsertSQL.Strings = (
      'insert into ScheduleDemand'
      '  (ScheduleDemandNo, YearNo, MonthNo)'
      'values'
      '  (:ScheduleDemandNo, :YearNo, :MonthNo)')
    DeleteSQL.Strings = (
      'delete from ScheduleDemand'
      'where'
      '  ScheduleDemandNo = :OLD_ScheduleDemandNo')
    Left = 168
    Top = 296
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 280
    Top = 184
  end
end
