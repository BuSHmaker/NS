object fmSpecifikacijanavukov: TfmSpecifikacijanavukov
  Left = 232
  Top = 118
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1057#1087#1077#1094#1080#1092#1080#1082#1072#1094#1080#1103' '#1085#1072#1074#1099#1082#1086#1074
  ClientHeight = 453
  ClientWidth = 473
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 473
    Height = 40
    ButtonHeight = 36
    ButtonWidth = 98
    Caption = 'ToolBar1'
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Images = dmDataModule.ImageList1
    ParentFont = False
    ShowCaptions = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 41
      OnClick = ToolButton1Click
    end
    object ToolButton2: TToolButton
      Left = 98
      Top = 0
      Caption = #1056#1077#1076#1072#1082#1090#1080#1088#1086#1074#1072#1090#1100
      ImageIndex = 32
      OnClick = ToolButton2Click
    end
    object ToolButton3: TToolButton
      Left = 196
      Top = 0
      Width = 7
      ImageIndex = 33
      Style = tbsSeparator
    end
    object ToolButton5: TToolButton
      Left = 203
      Top = 0
      Caption = #1055#1077#1088#1077#1089#1090#1072#1085#1086#1074#1082#1072
      ImageIndex = 38
      OnClick = ToolButton5Click
    end
    object ToolButton4: TToolButton
      Left = 301
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton4Click
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 392
    Width = 473
    Height = 57
    TabOrder = 1
    object Label1: TLabel
      Left = 5
      Top = 8
      Width = 158
      Height = 13
      Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1074' '#1084#1072#1090#1088#1080#1094#1077':'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtn1: TBitBtn
      Left = 391
      Top = 27
      Width = 75
      Height = 25
      Caption = 'OK'
      Default = True
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object DBeditSpecif: TDBEdit
      Left = 5
      Top = 25
      Width = 220
      Height = 21
      DataField = 'NameNavuk'
      DataSource = dsSpecifNavukov
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object DBCheckBox1: TDBCheckBox
      Left = 248
      Top = 25
      Width = 105
      Height = 22
      Caption = #1048#1089#1087#1086#1083#1100#1079#1091#1077#1090#1089#1103
      DataField = 'Ispolzyetsja'
      DataSource = dsSpecifNavukov
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      ValueChecked = 'True'
      ValueUnchecked = 'False'
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 39
    Width = 473
    Height = 355
    DataSource = dsSpecifNavukov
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
    ParentFont = False
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NameNavuk'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077' '#1074' '#1084#1072#1090#1088#1080#1094#1077
        Width = 340
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'Ispolzyetsja'
        Footers = <>
        Title.Caption = #1048#1089#1087#1086#1083#1100#1079#1091#1077#1090#1089#1103
        Width = 100
      end>
  end
  object QSelectDataSpecif: TRxQuery
    DatabaseName = 'Base'
    RequestLive = True
    SQL.Strings = (
      'Select * from NavukiTP'
      'order by OrderNo')
    Macros = <>
    Left = 424
    Top = 80
  end
  object dsSpecifNavukov: TDataSource
    DataSet = QSelectDataSpecif
    Left = 160
    Top = 152
  end
end
