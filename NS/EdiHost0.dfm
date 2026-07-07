object fmEdiHost: TfmEdiHost
  Left = 146
  Top = 211
  Width = 849
  Height = 510
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'EDI '#1093#1086#1089#1090
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 444
    Width = 841
    Height = 38
    Align = alBottom
    TabOrder = 0
    object bbCancel: TBitBtn
      Left = 280
      Top = 8
      Width = 70
      Height = 23
      Caption = #1042#1099#1093#1086#1076
      TabOrder = 0
      Kind = bkCancel
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 841
    Height = 444
    Align = alClient
    AutoFitColWidths = True
    DataSource = dsEdiHost
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    Columns = <
      item
        EditButtons = <>
        FieldName = 'HostNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 49
      end
      item
        EditButtons = <>
        FieldName = 'HostName'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077' '#1087#1086#1076#1082#1083#1102#1095#1077#1085#1080#1103
        Width = 150
      end
      item
        EditButtons = <>
        FieldName = 'Server'
        Footers = <>
        Title.Caption = #1057#1077#1088#1074#1077#1088
        Width = 137
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'Port'
        Footers = <>
        Title.Caption = #1055#1086#1088#1090
        Width = 46
      end
      item
        EditButtons = <>
        FieldName = 'UserName'
        Footers = <>
        Title.Caption = #1051#1086#1075#1080#1085
        Width = 111
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'DefaultH'
        Footers = <>
        Title.Caption = #1055#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
        Width = 77
      end
      item
        AutoFitColWidth = False
        EditButtons = <>
        FieldName = 'InUse'
        Footers = <>
        Title.Caption = #1048#1089#1087#1086#1083#1100#1079#1091#1077#1090#1089#1103
        Width = 76
      end>
  end
  object dsEdiHost: TDataSource
    DataSet = quEdiHost
    Left = 272
    Top = 216
  end
  object quEdiHost: TQuery
    CachedUpdates = True
    BeforePost = quEdiHostBeforePost
    OnNewRecord = quEdiHostNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from EdiHost'
      'order by HostNo')
    UpdateObject = UpdateHost
    Left = 272
    Top = 152
    object quEdiHostHostNo: TSmallintField
      FieldName = 'HostNo'
      Origin = 'BASE.EdiHost.HostNo'
    end
    object quEdiHostHostName: TStringField
      FieldName = 'HostName'
      Origin = 'BASE.EdiHost.HostName'
      FixedChar = True
      Size = 50
    end
    object quEdiHostServer: TStringField
      FieldName = 'Server'
      Origin = 'BASE.EdiHost.Server'
      FixedChar = True
      Size = 50
    end
    object quEdiHostUserName: TStringField
      FieldName = 'UserName'
      Origin = 'BASE.EdiHost.UserName'
      FixedChar = True
      Size = 50
    end
    object quEdiHostPassword: TStringField
      FieldName = 'Password'
      Origin = 'BASE.EdiHost.Password'
      FixedChar = True
      Size = 50
    end
    object quEdiHostPort: TIntegerField
      FieldName = 'Port'
      Origin = 'BASE.EdiHost.Port'
    end
    object quEdiHostInputDir: TStringField
      FieldName = 'InputDir'
      Origin = 'BASE.EdiHost.InputDir'
      FixedChar = True
      Size = 50
    end
    object quEdiHostOutputDir: TStringField
      FieldName = 'OutputDir'
      Origin = 'BASE.EdiHost.OutputDir'
      FixedChar = True
      Size = 50
    end
    object quEdiHostInUse: TBooleanField
      FieldName = 'InUse'
      Origin = 'BASE.EdiHost.InUse'
    end
    object quEdiHostDefaultH: TBooleanField
      FieldName = 'DefaultH'
      Origin = 'BASE.EdiHost.DefaultH'
    end
    object quEdiHostCInputDir: TStringField
      FieldName = 'CInputDir'
      Origin = 'BASE.EdiHost.CInputDir'
      FixedChar = True
      Size = 50
    end
    object quEdiHostCOutputDir: TStringField
      FieldName = 'COutputDir'
      Origin = 'BASE.EdiHost.COutputDir'
      FixedChar = True
      Size = 50
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 424
    Top = 160
  end
  object UpdateHost: TUpdateSQL
    ModifySQL.Strings = (
      'update EdiHost'
      'set'
      '  HostNo = :HostNo,'
      '  HostName = :HostName,'
      '  Server = :Server,'
      '  UserName = :UserName,'
      '  Password = :Password,'
      '  Port = :Port,'
      '  InputDir = :InputDir,'
      '  OutputDir = :OutputDir,'
      '  InUse = :InUse,'
      '  DefaultH = :DefaultH,'
      '  CInputDir = :CInputDir,'
      '  COutputDir = :COutputDir'
      'where'
      '  HostNo = :OLD_HostNo')
    InsertSQL.Strings = (
      'insert into EdiHost'
      
        '  (HostNo, HostName, Server, UserName, Password, Port, InputDir,' +
        ' OutputDir, '
      '   InUse, DefaultH, CInputDir, COutputDir)'
      'values'
      
        '  (:HostNo, :HostName, :Server, :UserName, :Password, :Port, :In' +
        'putDir, '
      '   :OutputDir, :InUse, :DefaultH, :CInputDir, :COutputDir)')
    DeleteSQL.Strings = (
      'delete from EdiHost'
      'where'
      '  HostNo = :OLD_HostNo')
    Left = 272
    Top = 272
  end
end
