object fmHistoryHodki: TfmHistoryHodki
  Left = 355
  Top = 220
  BorderIcons = [biMinimize]
  BorderStyle = bsSingle
  Caption = #1048#1089#1090#1086#1088#1080#1103' '#1093#1086#1076#1082#1080
  ClientHeight = 210
  ClientWidth = 497
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object DBText1: TDBText
    Left = 120
    Top = 24
    Width = 137
    Height = 17
    DataField = 'DateTimeInsert'
    DataSource = dsHistoryHodki
  end
  object Label1: TLabel
    Left = 16
    Top = 24
    Width = 37
    Height = 13
    Caption = #1057#1086#1079#1076#1072#1085
  end
  object DBText2: TDBText
    Left = 292
    Top = 24
    Width = 169
    Height = 17
    DataField = 'UserInsertName'
    DataSource = dsHistoryHodki
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label2: TLabel
    Left = 16
    Top = 53
    Width = 46
    Height = 13
    Caption = #1048#1079#1084#1077#1085#1077#1085
  end
  object DBText3: TDBText
    Left = 120
    Top = 53
    Width = 137
    Height = 17
    DataField = 'DateTimeUpdate'
    DataSource = dsHistoryHodki
  end
  object DBText4: TDBText
    Left = 292
    Top = 53
    Width = 173
    Height = 17
    DataField = 'UserUpdateName'
    DataSource = dsHistoryHodki
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label3: TLabel
    Left = 16
    Top = 82
    Width = 61
    Height = 13
    Caption = #1041#1083#1086#1082#1080#1088#1086#1074#1072#1085
  end
  object DBText5: TDBText
    Left = 120
    Top = 82
    Width = 145
    Height = 17
    DataField = 'DateTimeLocked'
    DataSource = dsHistoryHodki
  end
  object DBText6: TDBText
    Left = 292
    Top = 82
    Width = 169
    Height = 17
    DataField = 'UserLockName'
    DataSource = dsHistoryHodki
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 16
    Top = 112
    Width = 79
    Height = 13
    Caption = #1056#1072#1079#1073#1083#1086#1082#1080#1088#1086#1074#1072#1085
  end
  object DBText7: TDBText
    Left = 292
    Top = 112
    Width = 169
    Height = 17
    DataField = 'UserUnLockName'
    DataSource = dsHistoryHodki
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object DBText8: TDBText
    Left = 120
    Top = 112
    Width = 145
    Height = 17
    DataField = 'DateTimeUnLocked'
    DataSource = dsHistoryHodki
  end
  object BitBtn1: TBitBtn
    Left = 208
    Top = 168
    Width = 89
    Height = 25
    TabOrder = 0
    Kind = bkOK
  end
  object dsHistoryHodki: TDataSource
    DataSet = quHistoryHodki
    Left = 56
    Top = 144
  end
  object quHistoryHodki: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select HodkaM.*, UserInsert.UserName UserInsertName, UserUpdate.' +
        'UserName UserUpdateName,'
      
        '       UserUnLock.UserName UserUnLockName, UserLock.UserName Use' +
        'rLockName'
      
        'from HodkaM left outer join Users UserInsert ON (UserInsert.User' +
        'No = HodkaM.UserInsertNo)'
      
        '     left outer join Users UserUpdate ON (UserUpdate.UserNo = Ho' +
        'dkaM.UserUpdateNo)'
      
        '     left outer join Users UserUnLock ON (UserUnLock.UserNo = Ho' +
        'dkaM.UserUnLockedNo)'
      
        '     left outer join Users UserLock ON (UserLock.UserNo = HodkaM' +
        '.UserLockedNo)'
      'where HodkaM.HodkaNo = :HodkaNo')
    Left = 160
    Top = 144
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'HodkaNo'
        ParamType = ptInput
      end>
    object quHistoryHodkiHodkaNo: TIntegerField
      FieldName = 'HodkaNo'
    end
    object quHistoryHodkiDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quHistoryHodkiNom: TIntegerField
      FieldName = 'Nom'
    end
    object quHistoryHodkiCarNo: TSmallintField
      FieldName = 'CarNo'
    end
    object quHistoryHodkiDateBegin: TDateTimeField
      FieldName = 'DateBegin'
    end
    object quHistoryHodkiDateEnd: TDateTimeField
      FieldName = 'DateEnd'
    end
    object quHistoryHodkiExpeditorNo: TSmallintField
      FieldName = 'ExpeditorNo'
    end
    object quHistoryHodkiSpravka: TStringField
      FieldName = 'Spravka'
      FixedChar = True
      Size = 50
    end
    object quHistoryHodkiLocked: TBooleanField
      FieldName = 'Locked'
    end
    object quHistoryHodkiLoadBegin: TDateTimeField
      FieldName = 'LoadBegin'
    end
    object quHistoryHodkiLoadEnd: TDateTimeField
      FieldName = 'LoadEnd'
    end
    object quHistoryHodkiCNT_Left: TIntegerField
      FieldName = 'CNT_Left'
    end
    object quHistoryHodkiCNT_Top: TIntegerField
      FieldName = 'CNT_Top'
    end
    object quHistoryHodkiDriverNo: TSmallintField
      FieldName = 'DriverNo'
    end
    object quHistoryHodkiSalaryDriver: TBCDField
      FieldName = 'SalaryDriver'
      Precision = 18
      Size = 3
    end
    object quHistoryHodkiCostHodka: TBCDField
      FieldName = 'CostHodka'
      Precision = 18
      Size = 3
    end
    object quHistoryHodkiTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object quHistoryHodkiDistanceKM: TBCDField
      FieldName = 'DistanceKM'
      Precision = 18
      Size = 3
    end
    object quHistoryHodkiSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 3
    end
    object quHistoryHodkiTipHodkaNo: TSmallintField
      FieldName = 'TipHodkaNo'
    end
    object quHistoryHodkiSalaryExpeditor: TBCDField
      FieldName = 'SalaryExpeditor'
      Precision = 18
      Size = 3
    end
    object quHistoryHodkiCostExpedition: TBCDField
      FieldName = 'CostExpedition'
      Precision = 18
      Size = 3
    end
    object quHistoryHodkiWorkHours: TSmallintField
      FieldName = 'WorkHours'
    end
    object quHistoryHodkiUserInsertNo: TSmallintField
      FieldName = 'UserInsertNo'
    end
    object quHistoryHodkiUserLockedNo: TSmallintField
      FieldName = 'UserLockedNo'
    end
    object quHistoryHodkiUserUpdateNo: TSmallintField
      FieldName = 'UserUpdateNo'
    end
    object quHistoryHodkiUserUnLockedNo: TSmallintField
      FieldName = 'UserUnLockedNo'
    end
    object quHistoryHodkiDateTimeInsert: TDateTimeField
      FieldName = 'DateTimeInsert'
    end
    object quHistoryHodkiDateTimeLocked: TDateTimeField
      FieldName = 'DateTimeLocked'
    end
    object quHistoryHodkiDateTimeUpdate: TDateTimeField
      FieldName = 'DateTimeUpdate'
    end
    object quHistoryHodkiDateTimeUnLocked: TDateTimeField
      FieldName = 'DateTimeUnLocked'
    end
    object quHistoryHodkiUserInsertName: TStringField
      FieldName = 'UserInsertName'
      FixedChar = True
    end
    object quHistoryHodkiUserUpdateName: TStringField
      FieldName = 'UserUpdateName'
      FixedChar = True
    end
    object quHistoryHodkiUserUnLockName: TStringField
      FieldName = 'UserUnLockName'
      FixedChar = True
    end
    object quHistoryHodkiUserLockName: TStringField
      FieldName = 'UserLockName'
      FixedChar = True
    end
  end
end
