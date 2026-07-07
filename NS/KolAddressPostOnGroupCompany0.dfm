object fmKolAddressPostOnGroupCompany: TfmKolAddressPostOnGroupCompany
  Left = 233
  Top = 96
  Width = 576
  Height = 587
  Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086' '#1090#1086#1095#1077#1082' '#1087#1086' '#1075#1088#1091#1087#1087#1072#1084' '#1073#1088#1077#1085#1076#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  DesignSize = (
    568
    560)
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 568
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
      ImageIndex = 0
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
    Top = 40
    Width = 297
    Height = 506
    Anchors = [akLeft, akTop, akBottom]
    Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1080
    TabOrder = 1
    object GroupBox4: TGroupBox
      Left = 8
      Top = 16
      Width = 273
      Height = 49
      Caption = #1055#1077#1088#1080#1086#1076
      TabOrder = 0
      object Label1: TLabel
        Left = 13
        Top = 20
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
        Left = 136
        Top = 20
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
        Left = 24
        Top = 16
        Width = 105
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
        Left = 160
        Top = 16
        Width = 105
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
    object cxChCBVidNaklR: TcxCheckComboBox
      Left = 10
      Top = 248
      Properties.EmptySelectionText = #1053#1077' '#1074#1099#1073#1088#1072#1085#1086
      Properties.Items = <>
      TabOrder = 1
      Width = 271
    end
    object GroupBox7: TGroupBox
      Left = 8
      Top = 72
      Width = 273
      Height = 73
      Caption = #1040#1075#1077#1085#1090#1099
      TabOrder = 2
      object CEdit: TComboEdit
        Left = 8
        Top = 24
        Width = 257
        Height = 22
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        GlyphKind = gkEllipsis
        NumGlyphs = 1
        ParentFont = False
        TabOrder = 0
        OnButtonClick = CEditButtonClick
      end
    end
    object GroupBox3: TGroupBox
      Left = 8
      Top = 152
      Width = 273
      Height = 81
      Caption = #1042#1080#1076' '#1086#1090#1095#1077#1090#1072
      TabOrder = 3
      object RadioButton1: TRadioButton
        Left = 16
        Top = 24
        Width = 169
        Height = 17
        Caption = #1055#1086' '#1082#1086#1083#1080#1095#1077#1089#1090#1074#1091' '#1087#1086#1079#1080#1094#1080#1081
        Checked = True
        TabOrder = 0
        TabStop = True
      end
      object RadioButton2: TRadioButton
        Left = 16
        Top = 48
        Width = 161
        Height = 17
        Caption = #1055#1086' '#1089#1091#1084#1084#1077
        TabOrder = 1
      end
    end
  end
  object GroupBox2: TGroupBox
    Left = 296
    Top = 40
    Width = 265
    Height = 506
    Anchors = [akLeft, akTop, akRight, akBottom]
    Caption = #1043#1088#1091#1087#1087#1099' '#1073#1088#1077#1085#1076#1086#1074
    TabOrder = 2
    object clbCompanyGroup: TCheckListBox
      Left = 2
      Top = 15
      Width = 261
      Height = 489
      Align = alClient
      ItemHeight = 13
      TabOrder = 0
      OnKeyDown = clbCompanyGroupKeyDown
    end
  end
  object ProgressBar1: TProgressBar
    Left = 0
    Top = 544
    Width = 568
    Height = 16
    Align = alBottom
    TabOrder = 3
  end
  object quVidNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT *'
      'FROM  VidNaklR'
      'ORDER BY VidNaklNo')
    Macros = <>
    Left = 200
    Top = 320
    object quVidNaklRVidNaklNo: TSmallintField
      FieldName = 'VidNaklNo'
      Origin = 'BASE.VidNaklR.VidNaklNo'
    end
    object quVidNaklRVidNaklName: TStringField
      FieldName = 'VidNaklName'
      Origin = 'BASE.VidNaklR.VidNaklName'
      FixedChar = True
    end
  end
  object quCompanyGroup: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT CompanyGroupNo, LTRIM(CompanyGroupName ) CompanyGroupName' +
        '1 '
      'FROM  CompanyGroup '
      'ORDER BY CompanyGroupName')
    Macros = <>
    Left = 440
    Top = 104
    object quCompanyGroupCompanyGroupNo: TSmallintField
      FieldName = 'CompanyGroupNo'
    end
    object quCompanyGroupCompanyGroupName1: TStringField
      FieldName = 'CompanyGroupName1'
      FixedChar = True
      Size = 50
    end
  end
  object spKolParamOnGroupCompany: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.KolParamOnGroupCompany'
    Left = 408
    Top = 208
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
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
        Name = '@CompanyGroup'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@VidNaklR'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Mode'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@SotrudNo'
        ParamType = ptInput
      end>
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 368
    Top = 384
  end
end
