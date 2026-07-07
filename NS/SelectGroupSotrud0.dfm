object fmSelectGroupSotrud: TfmSelectGroupSotrud
  Left = 698
  Top = 383
  BorderStyle = bsSingle
  Caption = #1043#1088#1091#1087#1087#1099' '#1072#1075#1077#1085#1090#1086#1074
  ClientHeight = 292
  ClientWidth = 304
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  DesignSize = (
    304
    292)
  PixelsPerInch = 120
  TextHeight = 16
  object CheckListBox1: TCheckListBox
    Left = 10
    Top = 10
    Width = 287
    Height = 228
    Anchors = [akLeft, akTop, akRight, akBottom]
    Color = clBtnFace
    Ctl3D = False
    Flat = False
    ItemHeight = 20
    ParentCtl3D = False
    PopupMenu = PopupMenu1
    Style = lbOwnerDrawFixed
    TabOrder = 0
    OnKeyDown = CheckListBox1KeyDown
  end
  object bbOk: TBitBtn
    Left = 53
    Top = 250
    Width = 92
    Height = 31
    Anchors = [akRight, akBottom]
    TabOrder = 1
    Kind = bkOK
  end
  object bbCancel: TBitBtn
    Left = 171
    Top = 250
    Width = 92
    Height = 31
    Anchors = [akRight, akBottom]
    Caption = #1054#1090#1084#1077#1085#1072
    TabOrder = 2
    Kind = bkCancel
  end
  object quGroupSotrud1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select GroupSotrudNo,GroupSotrudName'
      'from GroupSotrud'
      'where  :Where'
      'order by GroupSotrudNo')
    Left = 160
    ParamData = <
      item
        DataType = ftString
        Name = 'Where'
        ParamType = ptInput
        Value = '()'
      end>
    object quGroupSotrud1GroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object quGroupSotrud1GroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object ActionList1: TActionList
    OnUpdate = ActionList1Update
    Left = 128
    Top = 56
    object acEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      OnExecute = acEditExecute
    end
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 16
    Top = 128
    object N1: TMenuItem
      Action = acEdit
    end
    object N2: TMenuItem
      Action = acAdd
    end
    object N3: TMenuItem
      Action = acDel
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 48
    Top = 8
  end
  object quGroupSotrud2: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select GroupSotrudNo,GroupSotrudName'
      'from GroupSotrud'
      'order by GroupSotrudNo')
    Left = 160
    Top = 120
    object quGroupSotrud2GroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object quGroupSotrud2GroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
  object qGroups: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Groups'
      'FROM Users'
      'Where UserNo=:UserNo')
    Left = 160
    Top = 160
    ParamData = <
      item
        DataType = ftInteger
        Name = 'UserNo'
        ParamType = ptInput
        Value = 0
      end>
    object qGroupsGroups: TStringField
      FieldName = 'Groups'
      Origin = 'BASE.Users.Groups'
      FixedChar = True
      Size = 150
    end
  end
  object quGroupSotrud: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select GroupSotrudNo,GroupSotrudName'
      'from GroupSotrud'
      ' %Where'
      'order by GroupSotrudNo')
    Macros = <
      item
        DataType = ftString
        Name = 'Where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 64
    Top = 80
    object quGroupSotrudGroupSotrudNo: TSmallintField
      FieldName = 'GroupSotrudNo'
      Origin = 'BASE.GroupSotrud.GroupSotrudNo'
    end
    object quGroupSotrudGroupSotrudName: TStringField
      FieldName = 'GroupSotrudName'
      Origin = 'BASE.GroupSotrud.GroupSotrudName'
      FixedChar = True
      Size = 50
    end
  end
end
