object fmStoreCheckList: TfmStoreCheckList
  Left = 117
  Top = 197
  Width = 785
  Height = 480
  Caption = #1057#1090#1086#1088#1095#1077#1082' '#1089#1087#1080#1089#1086#1082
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
  object StatusBar1: TStatusBar
    Left = 0
    Top = 428
    Width = 777
    Height = 19
    Panels = <
      item
        Width = 100
      end
      item
        Width = 150
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 374
    Width = 777
    Height = 54
    Align = alBottom
    TabOrder = 2
    object bbExit: TBitBtn
      Left = 454
      Top = 10
      Width = 92
      Height = 31
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object bbPrint: TBitBtn
      Left = 267
      Top = 10
      Width = 92
      Height = 31
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 777
    Height = 374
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
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGridEh1DblClick
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NaklNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 68
      end
      item
        EditButtons = <>
        FieldName = 'DateStore'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 221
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
      end
      item
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        Title.Caption = #1058#1086#1088#1075#1086#1074#1099#1081' '#1072#1075#1077#1085#1090
        Width = 170
      end>
  end
  object quStoreCheck: TRxQuery
    CachedUpdates = True
    AfterEdit = quStoreCheckAfterEdit
    BeforePost = quStoreCheckBeforePost
    BeforeDelete = quStoreCheckBeforeDelete
    OnNewRecord = quStoreCheckNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select  SC.NaklNo, SC.PostNo, SC.DateStore,  P.Name NamePost,  S' +
        'C.UserNo, Users.UserName,'
      
        '           SC.DateInsert, SC.AddressNo,AddressPost.Address, SC.S' +
        'pravka, SC.SotrudNo,'
      '           Sotrud.SotrudName SotrudName1'
      'from   StoreCheckM SC  '
      '           left outer join Post P on (P.PostNo = SC.PostNo)'
      '           left outer join Users   on (SC.UserNo = Users.UserNo)'
      
        '           left outer join AddressPost on (AddressPost.PostNo=SC' +
        '.PostNo and AddressPost.AddressNo = SC.AddressNo)'
      
        '           left outer join Sotrud on (SC.SotrudNo=Sotrud.SotrudN' +
        'o)'
      
        '                                                                ' +
        '     '
      'where (%_where)'
      'order by  %_OrderBy'
      ' '
      ''
      ' ')
    UpdateObject = UpStoreCheck
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'NaklNo'
      end>
    Left = 80
    Top = 64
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
    object quStoreCheckSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object quStoreCheckSotrudName: TStringField
      FieldKind = fkLookup
      FieldName = 'SotrudName'
      LookupDataSet = quSotrud
      LookupKeyFields = 'SotrudNo'
      LookupResultField = 'SotrudName'
      KeyFields = 'SotrudNo'
      Origin = 'SotrudName'
      Lookup = True
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 464
    Top = 96
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ShortCut = 45
      OnExecute = acAddExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 560
    Top = 88
    object N1: TMenuItem
      Action = acAdd
    end
    object N2: TMenuItem
      Action = acDel
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 344
    Top = 136
  end
  object UpScheduleOfVisits: TUpdateSQL
    ModifySQL.Strings = (
      'update ScheduleOfVisits'
      'set'
      '  ScheduleOfVisitsNo = :ScheduleOfVisitsNo,'
      '  DayOfWeekNo = :DayOfWeekNo,'
      '  EmployeeNo = :EmployeeNo'
      'where'
      '  ScheduleOfVisitsNo = :OLD_ScheduleOfVisitsNo')
    InsertSQL.Strings = (
      'insert into ScheduleOfVisits'
      '  (ScheduleOfVisitsNo, DayOfWeekNo, EmployeeNo)'
      'values'
      '  (:ScheduleOfVisitsNo, :DayOfWeekNo, :EmployeeNo)')
    DeleteSQL.Strings = (
      'delete from ScheduleOfVisits'
      'where'
      '  ScheduleOfVisitsNo = :OLD_ScheduleOfVisitsNo')
    Left = 888
    Top = 144
  end
  object UpStoreCheck: TUpdateSQL
    ModifySQL.Strings = (
      'update StoreCheckM'
      'set'
      '  NaklNo = :NaklNo,'
      '  PostNo = :PostNo,'
      '  DateStore = :DateStore,'
      '  UserNo = :UserNo,'
      '  AddressNo = :AddressNo,'
      '  Spravka = :Spravka,'
      '  SotrudNo = :SotrudNo'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into StoreCheckM'
      
        '  (NaklNo, PostNo, DateStore, UserNo, AddressNo, Spravka, Sotrud' +
        'No)'
      'values'
      
        '  (:NaklNo, :PostNo, :DateStore, :UserNo, :AddressNo, :Spravka, ' +
        ':SotrudNo)')
    DeleteSQL.Strings = (
      'delete from StoreCheckM'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 80
    Top = 184
  end
  object dsStoreCheck: TDataSource
    DataSet = quStoreCheck
    Left = 72
    Top = 136
  end
  object quSotrud: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo,SotrudName'
      'from Sotrud'
      'order by SotrudName')
    Left = 184
    Top = 72
    object quSotrudSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
      Origin = 'BASE.Sotrud.SotrudNo'
    end
    object quSotrudSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
  end
end
