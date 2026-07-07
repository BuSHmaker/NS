object fmSelectBase: TfmSelectBase
  Left = 118
  Top = 179
  Width = 566
  Height = 465
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1073#1072#1079#1091' '#1076#1072#1085#1085#1099#1093
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 120
  TextHeight = 16
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 558
    Height = 432
    Align = alClient
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 433
      Top = 30
      Width = 93
      Height = 30
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 433
      Top = 79
      Width = 93
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object DBGridEh1: TDBGridEh
      Left = 10
      Top = 10
      Width = 395
      Height = 415
      DataSource = dsBases
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          EditButtons = <>
          FieldName = 'DataBaseName'
          Footers = <>
          Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
          Width = 128
        end
        item
          EditButtons = <>
          FieldName = 'Organization'
          Footers = <>
          Title.Caption = #1054#1088#1075#1072#1085#1080#1079#1072#1094#1080#1103
          Width = 95
        end
        item
          EditButtons = <>
          FieldName = 'DateUpdate'
          Footers = <>
          Title.Caption = #1044#1072#1090#1072' '#1086#1073#1085#1086#1074#1083#1077#1085#1080#1103
          Width = 123
        end>
    end
  end
  object Database1: TDatabase
    DatabaseName = 'MultiSelect'
    DriverName = 'MSSQL'
    KeepConnection = False
    LoginPrompt = False
    Params.Strings = (
      'DATABASE NAME=master'
      'SERVER NAME=XEON'
      'OPEN MODE=READ/WRITE'
      'SCHEMA CACHE SIZE=8'
      'BLOB EDIT LOGGING='
      'LANGDRIVER=ancyrr'
      'SQLQRYMODE='
      'SQLPASSTHRU MODE=SHARED AUTOCOMMIT'
      'DATE MODE=0'
      'SCHEMA CACHE TIME=-1'
      'MAX QUERY TIME=300'
      'MAX ROWS=-1'
      'BATCH COUNT=200'
      'ENABLE SCHEMA CACHE=FALSE'
      'SCHEMA CACHE DIR='
      'HOST NAME='
      'APPLICATION NAME='
      'NATIONAL LANG NAME='
      'ENABLE BCD=TRUE'
      'TDS PACKET SIZE=4096'
      'BLOBS TO CACHE=64'
      'BLOB SIZE=32'
      'USER NAME='
      'PASSWORD=')
    SessionName = 'Default'
    BeforeConnect = Database1BeforeConnect
    Left = 224
    Top = 96
  end
  object quBases: TQuery
    DatabaseName = 'MultiSelect'
    SQL.Strings = (
      
        'SELECT DataBases.DataBaseName,  Organization.Organization ,DateU' +
        'pdate, Actual'
      'FROM DataBases, Organization '
      'where DataBases.Orzanization = Organization.ID AND '
      '      TypeBase = 1 '
      'order by  DataBases.Orzanization, DataBases.DataBaseName')
    Left = 96
    Top = 80
    object quBasesDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'MULTISELECT.DataBases.DataBaseName'
      FixedChar = True
      Size = 128
    end
    object quBasesOrganization: TStringField
      FieldName = 'Organization'
      Origin = 'MULTISELECT.Organization.Organization'
      FixedChar = True
      Size = 50
    end
    object quBasesDateUpdate: TDateTimeField
      FieldName = 'DateUpdate'
      Origin = 'MULTISELECT.DataBases.DateUpdate'
    end
    object quBasesActual: TBooleanField
      FieldName = 'Actual'
      Origin = 'MULTISELECT.DataBases.Actual'
    end
  end
  object dsBases: TDataSource
    DataSet = quBases
    Left = 160
    Top = 88
  end
end
