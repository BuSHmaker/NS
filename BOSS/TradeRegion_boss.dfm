object fmTradeRegion: TfmTradeRegion
  Left = 733
  Top = 463
  BorderStyle = bsDialog
  Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1088#1077#1075#1080#1086#1085#1099
  ClientHeight = 297
  ClientWidth = 376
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
    Width = 376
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
    Width = 376
    Height = 271
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsTradeRegion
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
        FieldName = 'TradeRegionNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 79
      end
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'TradeRegionName'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 257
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
  object quTradeRegion: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT TradeRegionNo, TradeRegionName'
      'FROM TradeRegion'
      'ORDER BY %_OrderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'TradeRegionNo'
      end>
    Left = 64
    Top = 88
    object quTradeRegionTradeRegionNo: TSmallintField
      FieldName = 'TradeRegionNo'
      Origin = 'TradeRegionNo'
    end
    object quTradeRegionTradeRegionName: TStringField
      FieldName = 'TradeRegionName'
      Origin = 'TradeRegionName'
      FixedChar = True
      Size = 100
    end
  end
  object dsTradeRegion: TDataSource
    DataSet = quTradeRegion
    Left = 64
    Top = 144
  end
end
