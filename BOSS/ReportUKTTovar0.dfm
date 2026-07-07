object fmReportUKTTovar: TfmReportUKTTovar
  Left = 58
  Top = 238
  Width = 842
  Height = 522
  Caption = #1042' '#1088#1072#1079#1088#1077#1079#1077' '#1090#1086#1074#1072#1088#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 16
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 834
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
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 35
    Width = 834
    Height = 454
    Align = alClient
    DataSource = dsReportUKTTovar
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -13
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    ReadOnly = True
    SumList.Active = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    UseMultiTitle = True
    OnGetCellParams = DBGridEh1GetCellParams
    OnKeyDown = DBGridEh1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'TovarNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 54
      end
      item
        EditButtons = <>
        FieldName = 'NameTovar'
        Footers = <>
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1041#1088#1077#1085#1076
      end
      item
        DisplayFormat = ',0.##'
        EditButtons = <>
        FieldName = 'KolP'
        Footer.DisplayFormat = ',0.##'
        Footer.FieldName = 'KolP'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1055#1088#1080#1093#1086#1076' | '#1050#1086#1083'-'#1074#1086
        Width = 90
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'SummaP'
        Footer.DisplayFormat = ',0.00'
        Footer.FieldName = 'SummaP'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1055#1088#1080#1093#1086#1076' | '#1057#1091#1084#1084#1072
        Width = 110
      end
      item
        DisplayFormat = ',0.##'
        EditButtons = <>
        FieldName = 'KolR'
        Footer.DisplayFormat = ',0.##'
        Footer.FieldName = 'KolR'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1056#1072#1089#1093#1086#1076'| '#1050#1086#1083'-'#1074#1086
        Width = 90
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'SummaR'
        Footer.DisplayFormat = ',0.00'
        Footer.FieldName = 'SummaR'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1056#1072#1089#1093#1086#1076'| '#1057#1091#1084#1084#1072
        Width = 110
      end
      item
        DisplayFormat = ',0.##'
        EditButtons = <>
        FieldName = 'deltaKol'
        Footer.DisplayFormat = ',0.##'
        Footer.FieldName = 'deltaKol'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1056#1072#1079#1085#1080#1094#1072'| '#1050#1086#1083'-'#1074#1086
        Width = 90
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'deltaSum'
        Footer.DisplayFormat = ',0.00'
        Footer.FieldName = 'deltaSum'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1056#1072#1079#1085#1080#1094#1072'| '#1057#1091#1084#1084#1072
        Width = 110
      end
      item
        DisplayFormat = ',0.00'
        EditButtons = <>
        FieldName = 'deltaSumK'
        Footer.DisplayFormat = ',0.00'
        Footer.FieldName = 'deltaSumK'
        Footer.Font.Charset = DEFAULT_CHARSET
        Footer.Font.Color = clWindowText
        Footer.Font.Height = -13
        Footer.Font.Name = 'Microsoft Sans Serif'
        Footer.Font.Style = [fsBold]
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1056#1072#1079#1085#1080#1094#1072'| '#1057#1091#1084#1084#1072' * % '#1085#1072#1094#1077#1085#1082#1080
        Width = 110
      end>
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
        Value = '101'
      end
      item
        Name = '@Mode'
        Attributes = [paNullable]
        DataType = ftWord
        Precision = 3
        Value = 1
      end
      item
        Name = '@Koeff'
        DataType = ftFloat
        Value = 20.000000000000000000
      end>
    Left = 216
    Top = 280
    object spReportUKTTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spReportUKTNameTovar: TStringField
      FieldName = 'NameTovar'
      Size = 50
    end
    object spReportUKTCompanyName: TStringField
      FieldName = 'CompanyName'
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
  object dsReportUKTTovar: TDataSource
    DataSet = spReportUKT
    Left = 216
    Top = 352
  end
end
