object fmGroupTovar: TfmGroupTovar
  Left = 201
  Top = 107
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = #1043#1088#1091#1087#1087#1099' '#1090#1086#1074#1072#1088#1072
  ClientHeight = 385
  ClientWidth = 380
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 377
    Height = 345
    DataSource = dsGT
    DefaultDrawing = False
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnDrawColumnCell = DBGridEh1DrawColumnCell
    OnKeyDown = DBGridEh1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TovarGroupName'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1075#1088#1091#1087#1087#1099
        Width = 300
      end
      item
        Color = clWhite
        EditButtons = <>
        FieldName = 'Color'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1062#1074#1077#1090
        Width = 46
      end>
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 344
    Width = 379
    Height = 41
    TabOrder = 1
    object Button1: TButton
      Left = 128
      Top = 10
      Width = 75
      Height = 25
      Caption = 'OK'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = Button1Click
    end
  end
  object QSelectGT: TRxQuery
    DatabaseName = 'Base'
    RequestLive = True
    SQL.Strings = (
      'Select * From TovarGroup ')
    Macros = <>
    Left = 56
    Top = 80
    object QSelectGTTovarGroupNo: TIntegerField
      FieldName = 'TovarGroupNo'
      Origin = 'BASE.TovarGroup.TovarGroupNo'
    end
    object QSelectGTTovarGroupName: TStringField
      FieldName = 'TovarGroupName'
      Origin = 'BASE.TovarGroup.TovarGroupName'
      FixedChar = True
      Size = 200
    end
    object QSelectGTColor: TStringField
      FieldName = 'Color'
      Origin = 'BASE.TovarGroup.Color'
      FixedChar = True
      Size = 50
    end
  end
  object dsGT: TDataSource
    DataSet = QSelectGT
    Left = 136
    Top = 128
  end
end
