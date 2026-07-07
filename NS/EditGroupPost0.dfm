object fmEditGroupPost: TfmEditGroupPost
  Left = 250
  Top = 217
  BorderStyle = bsSingle
  Caption = #1043#1088#1091#1087#1087#1072' '#1087#1072#1088#1090#1085#1077#1088#1086#1074
  ClientHeight = 597
  ClientWidth = 515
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
  object Panel2: TPanel
    Left = 0
    Top = 546
    Width = 515
    Height = 51
    Align = alBottom
    TabOrder = 2
    object bbOk: TBitBtn
      Left = 125
      Top = 10
      Width = 92
      Height = 31
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 305
      Top = 10
      Width = 91
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 515
    Height = 90
    Align = alTop
    TabOrder = 0
    object Label4: TLabel
      Left = 20
      Top = 10
      Width = 25
      Height = 17
      Caption = #1050#1086#1076
    end
    object Label6: TLabel
      Left = 108
      Top = 10
      Width = 64
      Height = 17
      Caption = #1053#1072#1079#1074#1072#1085#1080#1077
    end
    object DBEdit1: TDBEdit
      Left = 20
      Top = 30
      Width = 80
      Height = 25
      TabStop = False
      Color = clBtnFace
      DataField = 'GroupPostNo'
      DataSource = fmGroupPost.dsGroupPost
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 108
      Top = 30
      Width = 287
      Height = 25
      AutoSelect = False
      DataField = 'GroupPostName'
      DataSource = fmGroupPost.dsGroupPost
      TabOrder = 1
    end
  end
  object RxDBGrid2: TRxDBGrid
    Left = 0
    Top = 90
    Width = 515
    Height = 456
    Align = alClient
    DataSource = dsPostToGroupPost
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PostNo'
        Title.Caption = #1050#1086#1076
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Width = 300
        Visible = True
      end>
  end
  object quPostToGroupPost: TQuery
    CachedUpdates = True
    BeforePost = quPostToGroupPostBeforePost
    BeforeDelete = quPostToGroupPostBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'select  PGP.PostNo, PGP.GroupPostNo, Post.Name'
      'from PostToGroupPost PGP, Post'
      'where PGP.GroupPostNo=:GroupPostNo and'
      '      PGP.PostNo=Post.PostNo'
      'order by Post.Name      '
      '')
    UpdateObject = UpdatePostToGroupPost
    Left = 80
    Top = 168
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'GroupPostNo'
        ParamType = ptInput
      end>
    object quPostToGroupPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.PostToGroupPost.PostNo'
    end
    object quPostToGroupPostGroupPostNo: TSmallintField
      FieldName = 'GroupPostNo'
      Origin = 'BASE.PostToGroupPost.GroupPostNo'
    end
    object quPostToGroupPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object dsPostToGroupPost: TDataSource
    DataSet = quPostToGroupPost
    Left = 80
    Top = 224
  end
  object UpdatePostToGroupPost: TUpdateSQL
    ModifySQL.Strings = (
      'update PostToGroupPost'
      'set'
      '  GroupPostNo = :GroupPostNo,'
      '  PostNo = :PostNo'
      'where'
      '  GroupPostNo = :OLD_GroupPostNo and'
      '  PostNo = :OLD_PostNo')
    InsertSQL.Strings = (
      'insert into PostToGroupPost'
      '  (GroupPostNo, PostNo)'
      'values'
      '  (:GroupPostNo, :PostNo)')
    DeleteSQL.Strings = (
      'delete from PostToGroupPost'
      'where'
      '  GroupPostNo = :OLD_GroupPostNo and'
      '  PostNo = :OLD_PostNo')
    Left = 72
    Top = 280
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 296
    Top = 144
    object acIns: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      Hint = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 16
      ShortCut = 45
      OnExecute = acInsExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      Hint = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 17
      ShortCut = 46
      OnExecute = acDelExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 232
    Top = 144
    object N1: TMenuItem
      Action = acIns
    end
    object N2: TMenuItem
      Action = acDel
    end
  end
end
