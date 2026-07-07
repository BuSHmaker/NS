object fmSaleVidTov: TfmSaleVidTov
  Left = 301
  Top = 229
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1088#1086#1076#1072#1078#1080' '#1087#1086' '#1074#1080#1076#1072#1084
  ClientHeight = 457
  ClientWidth = 380
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 380
    Height = 35
    ButtonHeight = 33
    ButtonWidth = 39
    Caption = 'ToolBar1'
    EdgeBorders = [ebLeft, ebRight, ebBottom]
    Flat = True
    Images = dmDataModule.ImageList1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    object ToolButton5: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton5'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 8
      Top = 0
      Hint = #1055#1077#1095#1072#1090#1100
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 21
      OnClick = ToolButton2Click
    end
    object ToolButton3: TToolButton
      Left = 47
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 35
    Width = 380
    Height = 422
    Align = alClient
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 1
    object GroupBox4: TGroupBox
      Left = 2
      Top = 19
      Width = 376
      Height = 60
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 10
        Top = 25
        Width = 9
        Height = 16
        Caption = #1089
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 148
        Top = 25
        Width = 19
        Height = 16
        Caption = #1087#1086
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DateTimePicker2: TDateTimePicker
        Left = 175
        Top = 20
        Width = 114
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object DateTimePicker1: TDateTimePicker
        Left = 24
        Top = 20
        Width = 114
        Height = 24
        Date = 42265.000000000000000000
        Time = 42265.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
    end
    object GroupBox6: TGroupBox
      Left = 2
      Top = 79
      Width = 376
      Height = 164
      Align = alTop
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 1
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 18
        Width = 372
        Height = 144
        Align = alClient
        ItemHeight = 17
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 18
        Width = 372
        Height = 144
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -14
        Font.Name = 'Microsoft Sans Serif'
        Font.Style = []
        ItemHeight = 17
        ParentFont = False
        TabOrder = 1
      end
    end
    object GroupBox12: TGroupBox
      Left = 2
      Top = 243
      Width = 376
      Height = 65
      Align = alTop
      TabOrder = 2
      object cxChCBVidNaklR: TcxCheckComboBox
        Left = 2
        Top = 24
        Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
        Properties.Items = <>
        TabOrder = 0
        Width = 359
      end
    end
    object GroupBox5: TGroupBox
      Left = 2
      Top = 313
      Width = 376
      Height = 107
      Align = alBottom
      Caption = #1058#1080#1087
      TabOrder = 3
      object cbBigKassa: TCheckBox
        Left = 20
        Top = 59
        Width = 90
        Height = 21
        Caption = #1050#1040#1057#1057#1040
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object cbKassa: TCheckBox
        Left = 20
        Top = 20
        Width = 80
        Height = 21
        Caption = #1082#1072#1089#1089#1072
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object cbBank: TCheckBox
        Left = 20
        Top = 39
        Width = 90
        Height = 21
        Caption = #1041#1072#1085#1082
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object cbBuh: TCheckBox
        Left = 20
        Top = 79
        Width = 90
        Height = 21
        Caption = #1041#1059#1061
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 56
    Top = 152
    object quPointPointNo: TSmallintField
      FieldName = 'PointNo'
    end
    object quPointPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
    object quPointDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'BASE.Points.DataBaseName'
      FixedChar = True
      Size = 50
    end
  end
  object quVidNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT *'
      'FROM  %_From'
      'ORDER BY VidNaklNo')
    Macros = <
      item
        DataType = ftString
        Name = '_From'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 56
    Top = 216
  end
  object spSaleVidTov: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'SaleVidTov'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = Null
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = Null
      end
      item
        Name = '@Points'
        Attributes = [paNullable]
        DataType = ftString
        Size = 1000
        Value = Null
      end
      item
        Name = '@VidNaklR'
        Attributes = [paNullable]
        DataType = ftString
        Size = 100
        Value = Null
      end
      item
        Name = '@Buh'
        Attributes = [paNullable]
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 184
    Top = 160
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 184
    Top = 216
  end
end
