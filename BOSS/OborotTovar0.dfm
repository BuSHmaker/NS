object fmOborotTovar: TfmOborotTovar
  Left = 223
  Top = 812
  BorderStyle = bsSingle
  Caption = #1054#1073#1086#1088#1086#1090' '#1090#1086#1074#1072#1088#1072
  ClientHeight = 576
  ClientWidth = 505
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 505
    Height = 35
    ButtonHeight = 33
    ButtonWidth = 57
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
      Left = 65
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object GroupBox2: TGroupBox
    Left = 264
    Top = 35
    Width = 241
    Height = 541
    Align = alClient
    Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object clbCompany: TCheckListBox
      Left = 2
      Top = 15
      Width = 237
      Height = 524
      Align = alClient
      ItemHeight = 13
      PopupMenu = PopupMenu2
      TabOrder = 0
      OnKeyDown = clbCompanyKeyDown
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 35
    Width = 264
    Height = 541
    Align = alLeft
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Microsoft Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object GroupBox4: TGroupBox
      Left = 2
      Top = 15
      Width = 260
      Height = 59
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 12
        Top = 23
        Width = 8
        Height = 13
        Caption = #1089
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 128
        Top = 23
        Width = 15
        Height = 13
        Caption = #1087#1086
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DateTimePicker1: TDateTimePicker
        Left = 23
        Top = 23
        Width = 99
        Height = 21
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 151
        Top = 23
        Width = 98
        Height = 21
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
    object GroupBox6: TGroupBox
      Left = 2
      Top = 74
      Width = 260
      Height = 465
      Align = alClient
      Caption = #1060#1080#1083#1080#1072#1083#1099
      TabOrder = 1
      object CheckListBox1: TCheckListBox
        Left = 2
        Top = 15
        Width = 256
        Height = 448
        Align = alClient
        ItemHeight = 13
        TabOrder = 0
      end
      object clbPoints: TCheckListBox
        Left = 2
        Top = 15
        Width = 256
        Height = 448
        Align = alClient
        ItemHeight = 13
        TabOrder = 1
      end
    end
  end
  object quPoint: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PointNo, PointName, DataBaseName'
      'from Points'
      'order by PointNo')
    Left = 144
    Top = 160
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
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT CompanyNo, LTRIM(CompanyName ) CompanyName1 ,IsBrand'
      'FROM  Company '
      'ORDER BY CompanyName')
    Macros = <>
    Left = 440
    Top = 104
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quCompanyCompanyName1: TStringField
      FieldName = 'CompanyName1'
      FixedChar = True
    end
    object quCompanyIsBrand: TBooleanField
      FieldName = 'IsBrand'
    end
  end
  object PopupMenu2: TPopupMenu
    Left = 456
    Top = 408
    object N2: TMenuItem
      Caption = #1042#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = #1057#1085#1103#1090#1100' '#1074#1089#1077
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' "'#1041#1088#1101#1085#1076'"'
      OnClick = N4Click
    end
    object N5: TMenuItem
      Caption = #1058#1086#1083#1100#1082#1086' '#1085#1077' "'#1041#1088#1101#1085#1076'"'
      OnClick = N5Click
    end
  end
  object spOborotTovar: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OborotTovarFull'
    Left = 440
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Company'
        ParamType = ptInput
        Value = '(1)'
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
        Value = '(1)'
      end>
    object spOborotTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spOborotTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object spOborotTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spOborotTovarKolBegin: TBCDField
      FieldName = 'KolBegin'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumBegin: TBCDField
      FieldName = 'SumBegin'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolEnd: TBCDField
      FieldName = 'KolEnd'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumEnd: TBCDField
      FieldName = 'SumEnd'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolPrih: TBCDField
      FieldName = 'KolPrih'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumPrih: TBCDField
      FieldName = 'SumPrih'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolPrihV: TBCDField
      FieldName = 'KolPrihV'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumPrihV: TBCDField
      FieldName = 'SumPrihV'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolRas: TBCDField
      FieldName = 'KolRas'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumRas: TBCDField
      FieldName = 'SumRas'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolRasV: TBCDField
      FieldName = 'KolRasV'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumRasV: TBCDField
      FieldName = 'SumRasV'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolRasR: TBCDField
      FieldName = 'KolRasR'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumRasR: TBCDField
      FieldName = 'SumRasR'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolRasRet: TBCDField
      FieldName = 'KolRasRet'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumRasRet: TBCDField
      FieldName = 'SumRasRet'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolActS: TBCDField
      FieldName = 'KolActS'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumActS: TBCDField
      FieldName = 'SumActS'
      Precision = 32
      Size = 6
    end
    object spOborotTovarKolActP: TBCDField
      FieldName = 'KolActP'
      Precision = 32
      Size = 3
    end
    object spOborotTovarSumActP: TBCDField
      FieldName = 'SumActP'
      Precision = 32
      Size = 6
    end
    object spOborotTovarDayAbsent: TBCDField
      FieldName = 'DayAbsent'
      Precision = 18
      Size = 6
    end
  end
  object dsOborotTovar: TDataSource
    DataSet = spOborotTovar
    Left = 440
    Top = 248
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 456
    Top = 472
  end
end
