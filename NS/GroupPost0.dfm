object fmGroupPost: TfmGroupPost
  Left = 133
  Top = 214
  BorderStyle = bsSingle
  Caption = #1043#1088#1091#1087#1087#1099' '#1087#1072#1088#1090#1085#1077#1088#1086#1074
  ClientHeight = 558
  ClientWidth = 493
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 493
    Height = 24
    AutoSize = True
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    TabOrder = 0
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Caption = #1042#1077#1089#1100' '#1089#1087#1080#1089#1086#1082
      Enabled = False
      ImageIndex = 0
      Style = tbsDropDown
    end
    object ToolButton3: TToolButton
      Left = 40
      Top = 0
      Hint = #1042#1099#1073#1088#1072#1090#1100
      Caption = #1042#1099#1073#1088#1072#1090#1100
      ImageIndex = 7
      ParentShowHint = False
      ShowHint = True
      OnClick = ToolButton3Click
    end
    object ToolButton1: TToolButton
      Left = 63
      Top = 0
      Action = acExit
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 24
    Width = 493
    Height = 534
    Align = alClient
    DataSource = dsGroupPost
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = acEditExecute
    OnKeyDown = RxDBGrid1KeyDown
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'GroupPostNo'
        Title.Caption = #1050#1086#1076
        Width = 38
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'GroupPostName'
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Visible = True
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 304
    Top = 56
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acEdit: TAction
      Caption = 'acEdit'
      OnExecute = acEditExecute
    end
    object acInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 45
      OnExecute = acInsertExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelExecute
    end
  end
  object quGroupPost: TRxQuery
    CachedUpdates = True
    BeforePost = quGroupPostBeforePost
    BeforeDelete = quGroupPostBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select *'
      'from GroupPost'
      'order by %_Order'
      ' ')
    UpdateObject = UpdateGroupPost
    Macros = <
      item
        DataType = ftString
        Name = '_Order'
        ParamType = ptInput
        Value = 'GroupPostName'
      end>
    Left = 48
    Top = 80
    object quGroupPostGroupPostNo: TSmallintField
      FieldName = 'GroupPostNo'
      Origin = 'BASE.GroupPost.GroupPostNo'
    end
    object quGroupPostGroupPostName: TStringField
      FieldName = 'GroupPostName'
      Origin = 'BASE.GroupPost.GroupPostName'
      FixedChar = True
      Size = 50
    end
  end
  object dsGroupPost: TDataSource
    DataSet = quGroupPost
    Left = 48
    Top = 136
  end
  object UpdateGroupPost: TUpdateSQL
    ModifySQL.Strings = (
      'update GroupPost'
      'set'
      '  GroupPostNo = :GroupPostNo,'
      '  GroupPostName = :GroupPostName'
      'where'
      '  GroupPostNo = :OLD_GroupPostNo')
    InsertSQL.Strings = (
      'insert into GroupPost'
      '  (GroupPostNo, GroupPostName)'
      'values'
      '  (:GroupPostNo, :GroupPostName)')
    DeleteSQL.Strings = (
      'delete from GroupPost'
      'where'
      '  GroupPostNo = :OLD_GroupPostNo')
    Left = 48
    Top = 200
  end
  object PopupMenu1: TPopupMenu
    Left = 296
    Top = 120
    object N1: TMenuItem
      Action = acInsert
    end
    object N2: TMenuItem
      Action = acDel
    end
  end
end
