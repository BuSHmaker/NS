object fmInfoDays: TfmInfoDays
  Left = 130
  Top = 209
  Width = 876
  Height = 250
  Caption = 'fmInfoDays'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 868
    Height = 217
    Align = alClient
    DataSource = dsDaysD
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'DateTimeAction'
        Title.Caption = #1042#1088#1077#1084#1103
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ActionName'
        Title.Caption = #1044#1077#1081#1089#1090#1074#1080#1077
        Width = 125
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'UserName'
        Title.Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
        Width = 160
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Description'
        Title.Caption = #1054#1087#1080#1089#1072#1085#1080#1077
        Width = 390
        Visible = True
      end>
  end
  object quDaysD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select DateTimeAction,Users.UserName,Description,'
      '       CASE ActionNo'
      '        WHEN 1 THEN CONVERT(VarChar(50),'#39#1054#1090#1082#1088#1099#1090' '#1076#1077#1085#1100#39')'
      '        WHEN 2 THEN CONVERT(VarChar(50),'#39#1047#1072#1082#1088#1099#1090' '#1076#1077#1085#1100#39')'
      '       END ActionName'
      'from DaysD left outer join Users on DaysD.UserNo=Users.UserNo'
      'where DateDay=:DateDay'
      'order by ItemNo'
      ' '
      ' '
      ' ')
    Left = 160
    Top = 32
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateDay'
        ParamType = ptInput
      end>
    object quDaysDDateTimeAction: TDateTimeField
      FieldName = 'DateTimeAction'
    end
    object quDaysDUserName: TStringField
      FieldName = 'UserName'
      FixedChar = True
    end
    object quDaysDDescription: TStringField
      FieldName = 'Description'
      FixedChar = True
      Size = 100
    end
    object quDaysDActionName: TStringField
      FieldName = 'ActionName'
      FixedChar = True
      Size = 50
    end
  end
  object dsDaysD: TDataSource
    DataSet = quDaysD
    Left = 208
    Top = 40
  end
  object ActionList1: TActionList
    Left = 456
    Top = 64
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ShortCut = 27
      OnExecute = acExitExecute
    end
  end
end
