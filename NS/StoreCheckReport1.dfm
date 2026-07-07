object fmStoreCheckReport1: TfmStoreCheckReport1
  Left = 29
  Top = 191
  Width = 917
  Height = 654
  Caption = #1057#1090#1086#1088#1095#1077#1082' '#1086#1090#1095#1077#1090' '#1079#1072' '#1087#1077#1088#1080#1086#1076
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 909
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
      ImageIndex = 22
      OnClick = ToolButton2Click
    end
    object ToolButton1: TToolButton
      Left = 47
      Top = 0
      Hint = #1054#1073#1085#1086#1074#1080#1090#1100
      Caption = 'ToolButton1'
      ImageIndex = 37
      OnClick = ToolButton1Click
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 35
    Width = 356
    Height = 586
    Align = alLeft
    TabOrder = 1
    object GroupBox4: TGroupBox
      Left = 1
      Top = 1
      Width = 354
      Height = 70
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076' '#1089#1090#1086#1088#1095#1077#1082#1072
      TabOrder = 0
      object Label2: TLabel
        Left = 16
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
      object Label3: TLabel
        Left = 167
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
      object DateTimePicker1: TDateTimePicker
        Left = 30
        Top = 20
        Width = 129
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker2: TDateTimePicker
        Left = 197
        Top = 20
        Width = 129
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
    end
    object GroupBox1: TGroupBox
      Left = 1
      Top = 71
      Width = 354
      Height = 70
      Align = alTop
      Caption = #1055#1077#1088#1080#1086#1076' '#1080#1089#1090#1086#1088#1080#1080' '#1087#1086' '#1090#1086#1095#1082#1077
      TabOrder = 1
      object Label1: TLabel
        Left = 16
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
      object Label4: TLabel
        Left = 167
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
      object DateTimePicker3: TDateTimePicker
        Left = 30
        Top = 20
        Width = 129
        Height = 24
        Date = 39115.000000000000000000
        Time = 39115.000000000000000000
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object DateTimePicker4: TDateTimePicker
        Left = 197
        Top = 20
        Width = 129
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
    end
    object GroupBox8: TGroupBox
      Left = 1
      Top = 141
      Width = 354
      Height = 71
      Align = alTop
      Caption = #1058#1086#1088#1075#1086#1074#1099#1077' '#1087#1088#1077#1076#1089#1090#1072#1074#1080#1090#1077#1083#1080
      TabOrder = 2
      object rbAllSotrud: TRadioButton
        Left = 20
        Top = 20
        Width = 139
        Height = 21
        Caption = #1042#1089#1077
        TabOrder = 0
        OnClick = rbAllSotrudClick
      end
      object rbSelectSotrud: TRadioButton
        Left = 20
        Top = 39
        Width = 139
        Height = 21
        Caption = #1042#1099#1073#1086#1088#1086#1095#1085#1086
        TabOrder = 1
        OnClick = rbSelectSotrudClick
      end
    end
    object GroupBox9: TGroupBox
      Left = 1
      Top = 212
      Width = 354
      Height = 373
      Align = alClient
      Caption = #1058#1055
      TabOrder = 3
      object clbSotrud: TCheckListBox
        Left = 2
        Top = 19
        Width = 350
        Height = 352
        Align = alClient
        HeaderColor = clMenuText
        HeaderBackgroundColor = clMoneyGreen
        ItemHeight = 17
        TabOrder = 0
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 356
    Top = 35
    Width = 553
    Height = 586
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsAddressPost
    EditActions = [geaCutEh, geaCopyEh, geaPasteEh, geaDeleteEh, geaSelectAllEh]
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'PostNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 68
      end
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 221
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 436
      end
      item
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        Title.Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1072#1075#1077#1085#1090
        Width = 263
      end>
  end
  object quAddressPost: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select   SC.PostNo,  P.Name NamePost,  SC.AddressNo, AddressPost' +
        '.Address, Sotrud.SotrudName'
      'from   StoreCheckM SC  '
      '           left outer join Post P on (P.PostNo = SC.PostNo)'
      
        '           left outer join AddressPost on (AddressPost.PostNo=SC' +
        '.PostNo and AddressPost.AddressNo = SC.AddressNo)'
      
        '           left outer join Sotrud on (SC.SotrudNo=Sotrud.SotrudN' +
        'o)'
      
        '                                                                ' +
        '     '
      'where SC.DateStore between :DateBegin and :DateEnd'
      
        '  and (EXISTS (select * from StoreCheckD SD where SD.NaklNo = SC' +
        '.NaklNo))'
      '  and %WHERE'
      
        'group by SC.PostNo,  P.Name ,  SC.AddressNo, AddressPost.Address' +
        ', Sotrud.SotrudName'
      'order by  P.Name , AddressPost.Address'
      ''
      ' '
      ''
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = 'WHERE'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 400
    Top = 120
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end>
    object quAddressPostPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quAddressPostNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object quAddressPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quAddressPostAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quAddressPostSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
  end
  object dsAddressPost: TDataSource
    DataSet = quAddressPost
    Left = 640
    Top = 120
  end
  object spReportStoreCheck0: TADOStoredProc
    Connection = dmDataModule.ADOConnection
    ProcedureName = 'ReportStoreCheck0'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@PostNo'
        Attributes = [paNullable]
        DataType = ftInteger
        Precision = 10
        Value = Null
      end
      item
        Name = '@DateBegin'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@DateEnd'
        Attributes = [paNullable]
        DataType = ftDateTime
        Value = 0d
      end
      item
        Name = '@AddressNo'
        Attributes = [paNullable]
        DataType = ftSmallint
        Precision = 5
        Value = Null
      end>
    Left = 552
    Top = 240
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 440
    Top = 296
  end
  object quSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo,SotrudName'
      'from Sotrud'
      'order by SotrudName'
      '')
    Macros = <>
    Left = 376
    Top = 264
    object quSotrudSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
      Origin = 'BASE.Sotrud.SotrudNo'
    end
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
end
