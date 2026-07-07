object fmSelectUser: TfmSelectUser
  Left = 332
  Top = 85
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1077#1088#1080#1090#1077' '#1087#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1103
  ClientHeight = 460
  ClientWidth = 420
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 400
    Width = 420
    Height = 60
    Align = alBottom
    BevelWidth = 2
    TabOrder = 0
    DesignSize = (
      420
      60)
    object BitBtn1: TBitBtn
      Left = 320
      Top = 16
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 0
      Kind = bkCancel
    end
    object BitBtn2: TBitBtn
      Left = 232
      Top = 16
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      TabOrder = 1
      Kind = bkOK
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 420
    Height = 400
    Align = alClient
    BevelWidth = 2
    TabOrder = 1
    object RxDBGrid1: TRxDBGrid
      Left = 2
      Top = 2
      Width = 416
      Height = 396
      Align = alClient
      DataSource = dsUser
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnKeyDown = RxDBGrid1KeyDown
      OnKeyPress = RxDBGrid1KeyPress
      TitleButtons = True
      OnTitleBtnClick = RxDBGrid1TitleBtnClick
      Columns = <
        item
          Expanded = False
          FieldName = 'UserNo'
          Title.Caption = #1050#1086#1076
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'UserName'
          Title.Caption = #1051#1086#1075#1080#1085
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'FIO'
          Title.Caption = #1060#1048#1054
          Width = 187
          Visible = True
        end>
    end
  end
  object quUser: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select UserNo, UserName, FIO'
      'From users'
      'Where NotWork = 0'
      'Order by %_orderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_orderBy'
        ParamType = ptInput
        Value = 'UserNo'
      end>
    Left = 304
    Top = 176
    object quUserUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'users.UserNo'
    end
    object quUserUserName: TStringField
      FieldName = 'UserName'
      Origin = 'users.UserName'
      FixedChar = True
    end
    object quUserFIO: TStringField
      FieldName = 'FIO'
      Origin = 'users.FIO'
      FixedChar = True
      Size = 30
    end
  end
  object dsUser: TDataSource
    DataSet = quUser
    Left = 168
    Top = 136
  end
end
