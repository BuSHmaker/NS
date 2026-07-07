object fmRegion: TfmRegion
  Left = 334
  Top = 155
  BorderStyle = bsDialog
  Caption = #1056#1072#1081#1086#1085#1099
  ClientHeight = 438
  ClientWidth = 555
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
    Width = 555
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
    Width = 555
    Height = 412
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsRegion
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
        FieldName = 'RegionNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 79
      end
      item
        EditButtons = <>
        FieldName = 'RegionName'
        Footers = <>
        Title.Caption = #1056#1072#1081#1086#1085
        Width = 184
      end
      item
        EditButtons = <>
        FieldName = 'StateName'
        Footers = <>
        Title.Caption = #1054#1073#1083#1072#1089#1090#1100
        Width = 247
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
  object quRegion: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SessionName = 'Default'
    SQL.Strings = (
      
        'SELECT [RegionNo], [RegionName], [StateName], [StateNo], [Region' +
        'OfState] '
      'FROM [Region]'
      'ORDER BY %_OrderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'StateName, RegionName'
      end>
    Left = 384
    Top = 120
    object quRegionRegionNo: TSmallintField
      FieldName = 'RegionNo'
      Origin = 'RegionNo'
    end
    object quRegionRegionName: TStringField
      FieldName = 'RegionName'
      Origin = 'RegionName'
      FixedChar = True
      Size = 250
    end
    object quRegionStateName: TStringField
      FieldName = 'StateName'
      Origin = 'StateName'
      FixedChar = True
      Size = 250
    end
    object quRegionStateNo: TSmallintField
      FieldName = 'StateNo'
      Origin = 'StateNo'
    end
    object quRegionRegionOfState: TStringField
      FieldName = 'RegionOfState'
      Origin = 'RegionOfState'
      FixedChar = True
      Size = 255
    end
  end
  object dsRegion: TDataSource
    DataSet = quRegion
    Left = 384
    Top = 176
  end
end
