object fmTest: TfmTest
  Left = 181
  Top = 169
  Width = 696
  Height = 480
  Caption = 'fmTest'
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
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 688
    Height = 453
    Align = alClient
    DataSource = DataSource1
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TradePointNo'
        Footers = <>
      end
      item
        EditButtons = <>
        FieldName = 'TradePointName'
        Footers = <>
      end>
  end
  object quTP: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TradePointNo, TradePointName'
      'from TradePoint'
      'order by TradePointName')
    Macros = <>
    Left = 336
    Top = 168
    object quTPTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
      Origin = 'BASE.TradePoint.TradePointNo'
    end
    object quTPTradePointName: TStringField
      FieldName = 'TradePointName'
      Origin = 'BASE.TradePoint.TradePointName'
      FixedChar = True
      Size = 100
    end
  end
  object DataSource1: TDataSource
    DataSet = quTP
    Left = 352
    Top = 248
  end
end
