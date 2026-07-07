object fmStoreCheckReport0: TfmStoreCheckReport0
  Left = 94
  Top = 201
  Width = 791
  Height = 469
  Caption = #1057#1090#1086#1088#1095#1077#1082' '#1086#1090#1095#1077#1090' '#1087#1086' '#1090#1086#1095#1082#1077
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
    Width = 783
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
    object ToolButton3: TToolButton
      Left = 47
      Top = 0
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      OnClick = ToolButton3Click
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 35
    Width = 783
    Height = 116
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 374
      Top = 10
      Width = 57
      Height = 17
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object GroupBox4: TGroupBox
      Left = 20
      Top = 10
      Width = 336
      Height = 70
      Caption = #1055#1077#1088#1080#1086#1076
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
    object cePost: TComboEdit
      Left = 374
      Top = 30
      Width = 356
      Height = 27
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      GlyphKind = gkEllipsis
      ButtonWidth = 26
      NumGlyphs = 1
      ParentFont = False
      TabOrder = 1
      OnButtonClick = cePostButtonClick
    end
    object edAddress: TEdit
      Left = 374
      Top = 69
      Width = 464
      Height = 25
      TabOrder = 2
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 151
    Width = 783
    Height = 285
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsStoreCheck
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
        FieldName = 'NaklNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'DateStore'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072
        Width = 74
      end
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 246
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
        FieldName = 'DateInsert'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1074#1085#1077#1089#1077#1085#1080#1103
        Width = 160
      end
      item
        EditButtons = <>
        FieldName = 'UserName'
        Footers = <>
        Title.Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
        Width = 177
      end>
  end
  object quStoreCheck: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  SC.NaklNo, SC.PostNo, SC.DateStore,  P.Name NamePost,  S' +
        'C.UserNo, Users.UserName,'
      
        '           SC.DateInsert, SC.AddressNo,AddressPost.Address, SC.S' +
        'pravka'
      'from   StoreCheckM SC  '
      '           left outer join Post P on (P.PostNo = SC.PostNo)'
      '           left outer join Users   on (SC.UserNo = Users.UserNo)'
      
        '           left outer join AddressPost on (AddressPost.PostNo=SC' +
        '.PostNo and AddressPost.AddressNo = SC.AddressNo)'
      
        '                                                                ' +
        '     '
      'where SC.PostNo=:PostNo '
      '    and SC.AddressNo=:AddressNo'
      '    and SC.DateStore between :DateBegin and :DateEnd'
      
        '    and (EXISTS (select * from StoreCheckD SD where SD.NaklNo = ' +
        'SC.NaklNo))'
      ''
      'order by  Sc.DateStore'
      ' '
      ''
      ' ')
    Macros = <>
    Left = 128
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AddressNo'
        ParamType = ptInput
      end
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
    object quStoreCheckNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'NaklNo'
    end
    object quStoreCheckPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'PostNo'
    end
    object quStoreCheckDateStore: TDateTimeField
      FieldName = 'DateStore'
      Origin = 'DateStore'
      EditMask = '!99/99/0099;1;_'
    end
    object quStoreCheckNamePost: TStringField
      FieldName = 'NamePost'
      Origin = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object quStoreCheckUserNo: TSmallintField
      FieldName = 'UserNo'
    end
    object quStoreCheckUserName: TStringField
      FieldName = 'UserName'
      Origin = 'UserName'
      FixedChar = True
    end
    object quStoreCheckDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'SC.DateInsert'
    end
    object quStoreCheckAddressNo: TSmallintField
      FieldName = 'AddressNo'
    end
    object quStoreCheckAddress: TStringField
      FieldName = 'Address'
      Origin = 'AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quStoreCheckSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'Spravka'
      FixedChar = True
      Size = 150
    end
  end
  object dsStoreCheck: TDataSource
    DataSet = quStoreCheck
    Left = 120
    Top = 288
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
    Left = 296
    Top = 232
  end
  object SaveDialogForExcel: TSaveDialog
    DefaultExt = 'xls'
    Filter = #1060#1072#1081#1083#1099' '#1092#1086#1088#1084#1072#1090#1072' Excel |*.xls|'#1042#1089#1077' '#1092#1072#1081#1083#1099'|*.*'
    Left = 408
    Top = 312
  end
end
