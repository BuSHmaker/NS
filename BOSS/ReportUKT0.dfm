object fmReportUKT: TfmReportUKT
  Left = 98
  Top = 180
  Width = 848
  Height = 586
  Caption = #1055#1088#1080#1093#1086#1076#1099' '#1080' '#1087#1088#1086#1076#1072#1078#1080' '#1074' '#1088#1072#1079#1088#1077#1079#1077' '#1082#1086#1076#1086#1074' '#1059#1050#1058#1042#1069#1044
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  OnCreate = FormCreate
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 840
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
    object ToolButton1: TToolButton
      Left = 8
      Top = 0
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100
      Caption = 'ToolButton1'
      ImageIndex = 20
      OnClick = ToolButton1Click
    end
    object ToolButton4: TToolButton
      Left = 47
      Top = 0
      Hint = #1055#1086#1076#1088#1086#1073#1085#1086
      Caption = 'ToolButton4'
      ImageIndex = 1
      OnClick = ToolButton4Click
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Hint = #1055#1077#1095#1072#1090#1100
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 21
      OnClick = ToolButton2Click
    end
    object ToolButton3: TToolButton
      Left = 125
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 35
    Width = 840
    Height = 142
    Align = alTop
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 1
    object Label3: TLabel
      Left = 624
      Top = 40
      Width = 123
      Height = 16
      Caption = #1055#1086#1088#1086#1094#1077#1085#1090' '#1085#1072#1094#1077#1085#1082#1080
    end
    object GroupBox4: TGroupBox
      Left = 281
      Top = 18
      Width = 311
      Height = 122
      Align = alLeft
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
      Top = 18
      Width = 279
      Height = 122
      Align = alLeft
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 1
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 18
        Width = 275
        Height = 102
        Align = alClient
        ItemHeight = 16
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 18
        Width = 275
        Height = 102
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
    object CalcEdit1: TRxCalcEdit
      Left = 624
      Top = 64
      Width = 121
      Height = 21
      AutoSize = False
      NumGlyphs = 2
      TabOrder = 2
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 177
    Width = 840
    Height = 376
    Align = alClient
    DataSource = dsReportUKT
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -13
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnDblClick = DBGridEh1DblClick
    OnGetCellParams = DBGridEh1GetCellParams
    OnKeyDown = DBGridEh1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'CodeUKT'
        Footers = <>
        Title.Caption = #1050#1086#1076' '#1059#1050#1058#1042#1069#1044
      end
      item
        DisplayFormat = ',0.##'
        EditButtons = <>
        FieldName = 'KolP'
        Footers = <>
        Title.Caption = #1055#1088#1080#1093#1086#1076' | '#1050#1086#1083'-'#1074#1086
        Width = 100
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'SummaP'
        Footers = <>
        Title.Caption = #1055#1088#1080#1093#1086#1076' | '#1057#1091#1084#1084#1072
        Width = 140
      end
      item
        DisplayFormat = ',0.##'
        EditButtons = <>
        FieldName = 'KolR'
        Footers = <>
        Title.Caption = #1056#1072#1089#1093#1086#1076'| '#1050#1086#1083'-'#1074#1086
        Width = 100
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'SummaR'
        Footers = <>
        Title.Caption = #1056#1072#1089#1093#1086#1076'| '#1057#1091#1084#1084#1072
        Width = 140
      end
      item
        DisplayFormat = ',0.##'
        EditButtons = <>
        FieldName = 'deltaKol'
        Footers = <>
        Title.Caption = #1056#1072#1079#1085#1080#1094#1072'| '#1050#1086#1083'-'#1074#1086
        Width = 100
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'deltaSum'
        Footers = <>
        Title.Caption = #1056#1072#1079#1085#1080#1094#1072'| '#1057#1091#1084#1084#1072
        Width = 140
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'deltaSumK'
        Footers = <>
        Title.Caption = #1056#1072#1079#1085#1080#1094#1072'| '#1057#1091#1084#1084#1072' * % '#1085#1072#1094#1077#1085#1082#1080
        Width = 140
      end>
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 40
    Top = 104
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
  object spReportUKT: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'ReportUKT'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = 0
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 43009d
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 43009d
      end
      item
        Name = '@Points'
        Attributes = [paNullable]
        DataType = ftString
        Size = 1000
        Value = '(1)'
      end
      item
        Name = '@CodeUKT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 20
        Value = '1'
      end
      item
        Name = '@Mode'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = 0
      end
      item
        Name = '@Koeff'
        DataType = ftFloat
        Value = 20.000000000000000000
      end>
    Left = 216
    Top = 280
    object spReportUKTCodeUKT: TStringField
      FieldName = 'CodeUKT'
      ReadOnly = True
    end
    object spReportUKTKolP: TBCDField
      FieldName = 'KolP'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spReportUKTSummaP: TBCDField
      FieldName = 'SummaP'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spReportUKTKolR: TBCDField
      FieldName = 'KolR'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spReportUKTSummaR: TBCDField
      FieldName = 'SummaR'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spReportUKTdeltaKol: TBCDField
      FieldName = 'deltaKol'
      ReadOnly = True
      Precision = 32
      Size = 3
    end
    object spReportUKTdeltaSum: TBCDField
      FieldName = 'deltaSum'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
    object spReportUKTdeltaSumK: TBCDField
      FieldName = 'deltaSumK'
      ReadOnly = True
      Precision = 32
      Size = 2
    end
  end
  object dsReportUKT: TDataSource
    DataSet = spReportUKT
    Left = 216
    Top = 352
  end
end
