object fmEditEdiHost: TfmEditEdiHost
  Left = 202
  Top = 202
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1086#1076#1082#1083#1102#1095#1077#1085#1080#1077' EDI'
  ClientHeight = 445
  ClientWidth = 619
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
  object Panel2: TPanel
    Left = 0
    Top = 406
    Width = 619
    Height = 39
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 183
      Top = 8
      Width = 70
      Height = 23
      TabOrder = 0
      Kind = bkOK
    end
    object BitBtn2: TBitBtn
      Left = 279
      Top = 8
      Width = 70
      Height = 23
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 368
    Height = 406
    Align = alLeft
    TabOrder = 1
    object GroupBox1: TGroupBox
      Left = 1
      Top = 1
      Width = 366
      Height = 80
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 6
        Top = 18
        Width = 19
        Height = 13
        Caption = #1050#1086#1076
      end
      object Label2: TLabel
        Left = 92
        Top = 18
        Width = 76
        Height = 13
        Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
      end
      object deHostNo: TDBEdit
        Left = 29
        Top = 17
        Width = 54
        Height = 25
        TabStop = False
        Color = clBtnFace
        DataField = 'HostNo'
        DataSource = fmEdiHost.dsEdiHost
        ReadOnly = True
        TabOrder = 0
      end
      object deHostName: TDBEdit
        Left = 174
        Top = 17
        Width = 175
        Height = 25
        AutoSelect = False
        DataField = 'HostName'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 1
      end
      object DBCheckBox1: TDBCheckBox
        Left = 31
        Top = 55
        Width = 123
        Height = 13
        Caption = #1048#1089#1087#1086#1083#1100#1079#1091#1077#1090#1089#1103
        DataField = 'InUse'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 2
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
      object DBCheckBox2: TDBCheckBox
        Left = 177
        Top = 55
        Width = 117
        Height = 13
        Caption = #1061#1086#1089#1090' '#1085#1086' '#1091#1084#1086#1083#1095#1072#1085#1080#1102
        DataField = 'DefaultH'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 3
        ValueChecked = 'True'
        ValueUnchecked = 'False'
      end
    end
    object GroupBox2: TGroupBox
      Left = 1
      Top = 81
      Width = 366
      Height = 324
      Align = alClient
      Caption = 'FTP'
      TabOrder = 1
      object Label3: TLabel
        Left = 12
        Top = 27
        Width = 37
        Height = 13
        Caption = #1057#1077#1088#1074#1077#1088
      end
      object Label4: TLabel
        Left = 245
        Top = 27
        Width = 25
        Height = 13
        Caption = #1055#1086#1088#1090
      end
      object Label5: TLabel
        Left = 12
        Top = 55
        Width = 31
        Height = 13
        Caption = #1051#1086#1075#1080#1085
      end
      object Label6: TLabel
        Left = 12
        Top = 86
        Width = 38
        Height = 13
        Caption = #1055#1072#1088#1086#1083#1100
      end
      object Label7: TLabel
        Left = 12
        Top = 142
        Width = 94
        Height = 13
        Caption = #1042#1093#1086#1076#1103#1097#1080#1081' '#1082#1072#1090#1072#1083#1086#1075
      end
      object Label8: TLabel
        Left = 12
        Top = 165
        Width = 101
        Height = 13
        Caption = #1048#1089#1093#1086#1076#1103#1097#1080#1081' '#1082#1072#1090#1072#1083#1086#1075
      end
      object Label9: TLabel
        Left = 12
        Top = 212
        Width = 182
        Height = 13
        Caption = #1050#1072#1090#1072#1083#1086#1075#1080' '#1076#1083#1103' '#1089#1086#1073#1089#1090#1074#1077#1085#1085#1099#1093' '#1079#1072#1082#1072#1079#1086#1074
      end
      object Label10: TLabel
        Left = 12
        Top = 238
        Width = 94
        Height = 13
        Caption = #1042#1093#1086#1076#1103#1097#1080#1081' '#1082#1072#1090#1072#1083#1086#1075
      end
      object Label11: TLabel
        Left = 12
        Top = 268
        Width = 101
        Height = 13
        Caption = #1048#1089#1093#1086#1076#1103#1097#1080#1081' '#1082#1072#1090#1072#1083#1086#1075
      end
      object deServer: TDBEdit
        Left = 80
        Top = 24
        Width = 147
        Height = 25
        DataField = 'Server'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 0
      end
      object dePort: TDBEdit
        Left = 288
        Top = 24
        Width = 49
        Height = 25
        DataField = 'Port'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 1
      end
      object deUserName: TDBEdit
        Left = 80
        Top = 55
        Width = 147
        Height = 25
        DataField = 'UserName'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 2
      end
      object dePassword: TDBEdit
        Left = 80
        Top = 86
        Width = 147
        Height = 25
        DataField = 'Password'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 3
      end
      object deInputDir: TDBEdit
        Left = 116
        Top = 136
        Width = 150
        Height = 25
        DataField = 'InputDir'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 4
      end
      object deOutputDir: TDBEdit
        Left = 116
        Top = 160
        Width = 150
        Height = 25
        DataField = 'OutputDir'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 5
      end
      object deCInputDir: TDBEdit
        Left = 116
        Top = 232
        Width = 150
        Height = 25
        DataField = 'CInputDir'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 6
      end
      object deCOutputDir: TDBEdit
        Left = 116
        Top = 264
        Width = 150
        Height = 25
        DataField = 'COutputDir'
        DataSource = fmEdiHost.dsEdiHost
        TabOrder = 7
      end
    end
  end
  object GroupBox3: TGroupBox
    Left = 368
    Top = 0
    Width = 251
    Height = 406
    Align = alClient
    Caption = #1047#1072#1082#1088#1077#1087#1083#1077#1085' '#1079#1072' '#1087#1072#1088#1090#1085#1077#1088#1072#1084#1080
    TabOrder = 2
    object DBGridEh1: TDBGridEh
      Left = 2
      Top = 15
      Width = 247
      Height = 389
      Align = alClient
      AutoFitColWidths = True
      DataSource = dsEdiHostPost
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      PopupMenu = PopupMenu1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          EditButtons = <>
          FieldName = 'Name'
          Footers = <>
          Width = 141
        end>
    end
  end
  object quEdiHostPost: TQuery
    CachedUpdates = True
    BeforePost = quEdiHostPostBeforePost
    BeforeDelete = quEdiHostPostBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select  P.Name, EP.*'
      'from EdiHostPost EP join Post P on EP.PostNo = P.PostNo'
      'where EP.HostNo=:HostNo'
      'order by P.Name')
    UpdateObject = UpdateHostPost
    Left = 489
    Top = 96
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'HostNo'
        ParamType = ptInput
      end>
    object quEdiHostPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quEdiHostPostHostNo: TSmallintField
      FieldName = 'HostNo'
      Origin = 'BASE.EdiHostPost.PostNo'
    end
    object quEdiHostPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.Name'
    end
  end
  object dsEdiHostPost: TDataSource
    DataSet = quEdiHostPost
    Left = 489
    Top = 160
  end
  object UpdateHostPost: TUpdateSQL
    ModifySQL.Strings = (
      'update EdiHostPost'
      'set'
      '  HostNo = :HostNo,'
      '  PostNo = :PostNo'
      'where'
      '  HostNo = :OLD_HostNo and'
      '  PostNo = :OLD_PostNo')
    InsertSQL.Strings = (
      'insert into EdiHostPost'
      '  (HostNo, PostNo)'
      'values'
      '  (:HostNo, :PostNo)')
    DeleteSQL.Strings = (
      'delete from EdiHostPost'
      'where'
      '  HostNo = :OLD_HostNo and'
      '  PostNo = :OLD_PostNo')
    Left = 489
    Top = 232
  end
  object ActionList1: TActionList
    Left = 680
    Top = 112
    object acAddPost: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100' '#1087#1072#1088#1090#1085#1077#1088#1072
      OnExecute = acAddPostExecute
    end
    object acDelPost: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100' '#1087#1072#1088#1090#1085#1077#1088#1072
      OnExecute = acDelPostExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 680
    Top = 168
    object N1: TMenuItem
      Action = acAddPost
      ShortCut = 45
    end
    object N2: TMenuItem
      Action = acDelPost
      ShortCut = 46
    end
  end
end
