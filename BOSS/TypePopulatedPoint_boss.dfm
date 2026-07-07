object fmTypePopulatedPoint: TfmTypePopulatedPoint
  Left = 454
  Top = 277
  BorderStyle = bsDialog
  Caption = #1058#1080#1087#1099' '#1085#1072#1089#1077#1083#1077#1085#1085#1099#1093' '#1087#1091#1085#1082#1090#1086#1074
  ClientHeight = 283
  ClientWidth = 379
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
    Width = 379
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
    Width = 379
    Height = 257
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsTypePopulatedPoint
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
        FieldName = 'TypePopulatedPointNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 79
      end
      item
        DropDownBox.ColumnDefValues.Title.TitleButton = True
        EditButtons = <>
        FieldName = 'TypePopulatedPointName'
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
    Left = 144
    Top = 144
    object N5: TMenuItem
      Action = aExit
    end
  end
  object quTypePopulatedPoint: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      'SELECT TypePopulatedPointNo, TypePopulatedPointName'
      'FROM TypePopulatedPoint'
      'ORDER BY %_OrderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'TypePopulatedPointNo'
      end>
    Left = 288
    Top = 80
    object quTypePopulatedPointTypePopulatedPointNo: TSmallintField
      FieldName = 'TypePopulatedPointNo'
      Origin = 'TypePopulatedPointNo'
    end
    object quTypePopulatedPointTypePopulatedPointName: TStringField
      FieldName = 'TypePopulatedPointName'
      Origin = 'TypePopulatedPointName'
      FixedChar = True
      Size = 250
    end
  end
  object dsTypePopulatedPoint: TDataSource
    DataSet = quTypePopulatedPoint
    Left = 288
    Top = 144
  end
end
