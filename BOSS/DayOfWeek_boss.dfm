object fmDayOfWeek: TfmDayOfWeek
  Left = 882
  Top = 292
  BorderStyle = bsDialog
  Caption = #1044#1085#1080' '#1085#1077#1076#1077#1083#1080
  ClientHeight = 289
  ClientWidth = 427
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
    Width = 427
    Height = 26
    AutoSize = True
    ButtonHeight = 24
    ButtonWidth = 47
    Caption = 'ToolBar1'
    Flat = True
    ShowCaptions = True
    TabOrder = 0
    object ToolButton4: TToolButton
      Left = 0
      Top = 0
      Action = aExit
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 26
    Width = 427
    Height = 263
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsDayOfWeek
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
        FieldName = 'DayofWeekNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 79
      end
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'DayofWeekName'
        Footers = <>
        Title.Caption = #1044#1077#1085#1100' '#1085#1077#1076#1077#1083#1080
        Width = 257
      end
      item
        EditButtons = <>
        FieldName = 'DayofWeekID'
        Footers = <>
        Title.Caption = 'ID'
        Width = 39
      end>
  end
  object ActionList1: TActionList
    Left = 160
    Top = 72
    object aExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 3
      ShortCut = 27
      OnExecute = aExitExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 176
    Top = 144
    object N5: TMenuItem
      Action = aExit
    end
  end
  object quDayOfWeek: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT *'
      'FROM DayOfWeek'
      'WHERE %_Where'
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
        Value = 'DayOfWeekNo'
      end>
    Left = 288
    Top = 80
    object quDayOfWeekDayofWeekNo: TSmallintField
      FieldName = 'DayofWeekNo'
      Origin = 'DayofWeekNo'
    end
    object quDayOfWeekDayofWeekName: TStringField
      FieldName = 'DayofWeekName'
      Origin = 'DayofWeekName'
      FixedChar = True
    end
    object quDayOfWeekDayofWeekID: TSmallintField
      FieldName = 'DayofWeekID'
      Origin = 'DayofWeekID'
    end
  end
  object dsDayOfWeek: TDataSource
    DataSet = quDayOfWeek
    Left = 288
    Top = 136
  end
end
