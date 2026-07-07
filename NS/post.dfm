object fmPost: TfmPost
  Left = 170
  Top = 227
  Width = 835
  Height = 511
  ActiveControl = RxDBGrid1
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = #1057#1087#1088#1072#1074#1086#1095#1085#1080#1082' '#1087#1072#1088#1090#1085#1077#1088#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel3: TPanel
    Left = 0
    Top = 433
    Width = 819
    Height = 39
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 360
      Top = 8
      Width = 71
      Height = 23
      Caption = #1054#1050
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 459
      Top = 8
      Width = 70
      Height = 23
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 819
    Height = 405
    Align = alClient
    DataSource = dsPost
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentShowHint = False
    PopupMenu = PopupMenu1
    ReadOnly = True
    ShowHint = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    TitleButtons = True
    OnGetCellParams = RxDBGrid1GetCellParams
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 245
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameLong'
        Title.Caption = #1055#1086#1083#1085#1086#1077' '#1085#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 400
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PostNo'
        Title.Caption = #1050#1086#1076
        Width = 52
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OKPO'
        Title.Caption = #1054#1050#1055#1054
        Width = 90
        Visible = True
      end>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 819
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 815
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 802
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Hint = #1055#1077#1095#1072#1090#1100
        Caption = 'ToolButton1'
        DropdownMenu = PopupMenu2
        ImageIndex = 0
        Style = tbsDropDown
      end
      object ToolButton2: TToolButton
        Left = 38
        Top = 0
        Caption = 'ToolButton2'
        ImageIndex = 1
        OnClick = ToolButton2Click
      end
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 208
    Top = 200
  end
  object quPost: TRxQuery
    CachedUpdates = True
    AfterEdit = quPostAfterEdit
    BeforePost = quPostBeforePost
    BeforeDelete = quPostBeforeDelete
    OnNewRecord = quPostNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PostNo,Name,NameLong,NoSvidNDS,CodeNDS,Address,'
      '       Phone,RS,MFO,NameBank,AddressBank,OKPO,Sotrud,'
      '       DopNo,DateDop,Saldo,NotShowMonopol,Arhiv,CategorNo,'
      '       DayDelay,TovarKredit,Post.EMail,'
      '       Post.Ask,Post.CommentAsk,Post.UserNoAdd,'
      
        '       Post.DayDelayKASSA,Post.DayDelayBank,Post.TipNDS, Post.Su' +
        'rname,'
      
        '       Post.Titul, Post.Firstname , Post.Patronymic, Post.Founda' +
        'tion, Post.TTN, Post.DefaultTipTaraNo,'
      '       Post.GLNPost, Post.LimitDolg, Post.DateInsert'
      'from Post'
      'where (%_Arh)'
      'order by %_order'
      'option (fast 100)'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdatePost
    Macros = <
      item
        DataType = ftString
        Name = '_Arh'
        ParamType = ptInput
        Value = 'Arhiv=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Name'
      end>
    Left = 256
    Top = 88
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostNoSvidNDS: TStringField
      FieldName = 'NoSvidNDS'
      FixedChar = True
      Size = 9
    end
    object quPostCodeNDS: TStringField
      FieldName = 'CodeNDS'
      FixedChar = True
      Size = 12
    end
    object quPostAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 250
    end
    object quPostPhone: TStringField
      FieldName = 'Phone'
      FixedChar = True
      Size = 15
    end
    object quPostMFO: TStringField
      FieldName = 'MFO'
      FixedChar = True
      Size = 10
    end
    object quPostNameBank: TStringField
      FieldName = 'NameBank'
      FixedChar = True
      Size = 40
    end
    object quPostAddressBank: TStringField
      FieldName = 'AddressBank'
      FixedChar = True
      Size = 30
    end
    object quPostOKPO: TStringField
      FieldName = 'OKPO'
      FixedChar = True
      Size = 10
    end
    object quPostSotrud: TBooleanField
      FieldName = 'Sotrud'
    end
    object quPostDopNo: TStringField
      FieldName = 'DopNo'
      FixedChar = True
      Size = 10
    end
    object quPostDateDop: TDateTimeField
      FieldName = 'DateDop'
      EditMask = '!99/99/9999;1;_'
    end
    object quPostSaldo: TBooleanField
      FieldName = 'Saldo'
    end
    object quPostNotShowMonopol: TBooleanField
      FieldName = 'NotShowMonopol'
    end
    object quPostArhiv: TBooleanField
      FieldName = 'Arhiv'
      Origin = 'BASE.Post.Arhiv'
    end
    object quPostCategorNo: TSmallintField
      FieldName = 'CategorNo'
      Origin = 'BASE.Post.CategorNo'
    end
    object quPostCategorName: TStringField
      FieldKind = fkLookup
      FieldName = 'CategorName'
      LookupDataSet = quCategorPost
      LookupKeyFields = 'CategorNo'
      LookupResultField = 'CategorName'
      KeyFields = 'CategorNo'
      Size = 50
      Lookup = True
    end
    object quPostDayDelay: TSmallintField
      FieldName = 'DayDelay'
    end
    object quPostTovarKredit: TBCDField
      FieldName = 'TovarKredit'
      Precision = 18
      Size = 2
    end
    object quPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 150
    end
    object quPostAsk: TBooleanField
      FieldName = 'Ask'
    end
    object quPostCommentAsk: TStringField
      FieldName = 'CommentAsk'
      FixedChar = True
      Size = 50
    end
    object quPostUserNoAdd: TSmallintField
      FieldName = 'UserNoAdd'
    end
    object quPostUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'UserName'
      LookupDataSet = quUsers
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'UserNoAdd'
      Lookup = True
    end
    object quPostDayDelayKASSA: TSmallintField
      FieldName = 'DayDelayKASSA'
    end
    object quPostDayDelayBank: TSmallintField
      FieldName = 'DayDelayBank'
    end
    object quPostTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quPostTitul: TStringField
      FieldName = 'Titul'
      FixedChar = True
      Size = 40
    end
    object quPostSurname: TStringField
      FieldName = 'Surname'
      FixedChar = True
      Size = 50
    end
    object quPostFirstname: TStringField
      FieldName = 'Firstname'
      FixedChar = True
      Size = 30
    end
    object quPostPatronymic: TStringField
      FieldName = 'Patronymic'
      FixedChar = True
      Size = 40
    end
    object quPostFoundation: TStringField
      FieldName = 'Foundation'
      FixedChar = True
      Size = 250
    end
    object quPostTTN: TBooleanField
      FieldName = 'TTN'
    end
    object quPostEMail: TStringField
      FieldName = 'EMail'
      FixedChar = True
      Size = 100
    end
    object quPostDefaultTipTaraNo: TSmallintField
      FieldName = 'DefaultTipTaraNo'
    end
    object quPostGLNPost: TStringField
      FieldName = 'GLNPost'
      FixedChar = True
      Size = 25
    end
    object quPostLimitDolg: TIntegerField
      FieldName = 'LimitDolg'
    end
    object quPostDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      DisplayFormat = 'dd.MM.yyyy hh:nn:ss'
    end
    object quPostRS: TStringField
      FieldName = 'RS'
      FixedChar = True
      Size = 29
    end
  end
  object dsPost: TDataSource
    DataSet = quPost
    Left = 256
    Top = 144
  end
  object UpdatePost: TUpdateSQL
    ModifySQL.Strings = (
      'update Post'
      'set'
      '  PostNo = :PostNo,'
      '  Name = :Name,'
      '  NameLong = :NameLong,'
      '  NoSvidNDS = :NoSvidNDS,'
      '  CodeNDS = :CodeNDS,'
      '  Address = :Address,'
      '  Phone = :Phone,'
      '  RS = :RS,'
      '  MFO = :MFO,'
      '  NameBank = :NameBank,'
      '  AddressBank = :AddressBank,'
      '  OKPO = :OKPO,'
      '  Sotrud = :Sotrud,'
      '  DopNo = :DopNo,'
      '  DateDop = :DateDop,'
      '  Saldo = :Saldo,'
      '  NotShowMonopol = :NotShowMonopol,'
      '  Arhiv = :Arhiv,'
      '  CategorNo = :CategorNo,'
      '  DayDelay = :DayDelay,'
      '  TovarKredit = :TovarKredit,'
      '  EMail = :EMail,'
      '  Ask = :Ask,'
      '  CommentAsk = :CommentAsk,'
      '  UserNoAdd = :UserNoAdd,'
      '  DayDelayKASSA = :DayDelayKASSA,'
      '  DayDelayBank = :DayDelayBank,'
      '  TipNDS = :TipNDS,'
      '  Surname = :Surname,'
      '  Titul = :Titul,'
      '  Firstname = :Firstname,'
      '  Patronymic = :Patronymic,'
      '  Foundation = :Foundation,'
      '  TTN = :TTN,'
      '  DefaultTipTaraNo = :DefaultTipTaraNo,'
      '  GLNPost=:GLNPost,'
      '  LimitDolg=:LimitDolg'
      'where'
      '  PostNo = :OLD_PostNo')
    InsertSQL.Strings = (
      'insert into Post'
      
        '  (PostNo, Name, NameLong, NoSvidNDS, CodeNDS, Address, Phone, R' +
        'S, MFO, '
      
        '   NameBank, AddressBank, OKPO, Sotrud, DopNo, DateDop, Saldo, N' +
        'otShowMonopol, '
      
        '   Arhiv, CategorNo, DayDelay, TovarKredit, EMail, Ask, CommentA' +
        'sk, UserNoAdd, '
      
        '   DayDelayKASSA, DayDelayBank, TipNDS, Surname, Titul, Firstnam' +
        'e, Patronymic, '
      '   Foundation, TTN, DefaultTipTaraNo, GLNPost,LimitDolg)'
      'values'
      
        '  (:PostNo, :Name, :NameLong, :NoSvidNDS, :CodeNDS, :Address, :P' +
        'hone, :RS, '
      
        '   :MFO, :NameBank, :AddressBank, :OKPO, :Sotrud, :DopNo, :DateD' +
        'op, :Saldo, '
      
        '   :NotShowMonopol, :Arhiv, :CategorNo, :DayDelay, :TovarKredit,' +
        ' :EMail, '
      
        '   :Ask, :CommentAsk, :UserNoAdd, :DayDelayKASSA, :DayDelayBank,' +
        ' :TipNDS, '
      
        '   :Surname, :Titul, :Firstname, :Patronymic, :Foundation, :TTN,' +
        ' :DefaultTipTaraNo,:GLNPost,:LimitDolg)')
    DeleteSQL.Strings = (
      'delete from Post'
      'where'
      '  PostNo = :OLD_PostNo')
    Left = 264
    Top = 208
  end
  object quSotrud: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo,SotrudName'
      'from Sotrud'
      'order by SotrudName')
    Left = 328
    Top = 88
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
  object ActionList1: TActionList
    Left = 712
    Top = 136
    object acDelete: TAction
      Caption = 'Action1'
      OnExecute = acDeleteExecute
    end
    object acInsert: TAction
      Caption = 'Action2'
      OnExecute = acInsertExecute
    end
    object acKart: TAction
      Caption = #1050#1072#1088#1090#1086#1095#1082#1072
      OnExecute = acKartExecute
    end
    object acArh: TAction
      Caption = #1055#1086#1082#1072#1079#1099#1074#1072#1090#1100' '#1072#1088#1093#1080#1074
      OnExecute = acArhExecute
    end
    object acPrintLateContract: TAction
      Caption = #1044#1086#1075#1086#1074#1086#1088#1072' '#1089' '#1076#1072#1090#1086#1081' '#1079#1072#1082#1083#1102#1095#1077#1085#1080#1103' '#1084#1077#1085#1100#1096#1077' '#1095#1077#1084'...'
      Hint = #1044#1086#1075#1086#1074#1086#1088#1072' '#1089' '#1076#1072#1090#1086#1081' '#1079#1072#1082#1083#1102#1095#1077#1085#1080#1103' '#1084#1077#1085#1100#1096#1077' '#1095#1077#1084'...'
    end
    object acPrintWithAsk: TAction
      Caption = #1057' '#1079#1072#1084#1077#1095#1072#1085#1080#1103#1084#1080
      OnExecute = acPrintWithAskExecute
    end
    object acCopyPostToNSLtd: TAction
      Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1090#1100' '#1074' '#1053#1057' LTD'
      OnExecute = acCopyPostToNSLtdExecute
    end
    object acOnlyWorked: TAction
      Caption = #1058#1086#1083#1100#1082#1086' '#1088#1072#1073#1086#1090#1072#1102#1097#1080#1077
      ShortCut = 16471
      OnExecute = acOnlyWorkedExecute
    end
    object acShowAgents: TAction
      Caption = #1047#1072#1082#1088#1077#1087#1083#1077#1085#1085#1099#1077' '#1072#1075#1077#1085#1090#1099
      OnExecute = acShowAgentsExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 704
    Top = 200
    object N2: TMenuItem
      Action = acKart
    end
    object N4: TMenuItem
      Action = acInsert
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
    end
    object N1: TMenuItem
      Action = acDelete
      Caption = #1059#1076#1072#1083#1080#1090#1100
    end
    object N3: TMenuItem
      Action = acArh
    end
    object LTD1: TMenuItem
      Action = acCopyPostToNSLtd
    end
    object N8: TMenuItem
      Action = acOnlyWorked
    end
    object N5: TMenuItem
      Action = acShowAgents
    end
  end
  object quCategorPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CategorNo,CategorName'
      'from CategorPost'
      'order by CategorNo')
    Left = 360
    Top = 152
    object quCategorPostCategorNo: TSmallintField
      FieldName = 'CategorNo'
      Origin = 'BASE.CategorPost.CategorNo'
    end
    object quCategorPostCategorName: TStringField
      FieldName = 'CategorName'
      Origin = 'BASE.CategorPost.CategorName'
      FixedChar = True
      Size = 50
    end
  end
  object quAddressPost: TQuery
    CachedUpdates = True
    BeforePost = quAddressPostBeforePost
    BeforeDelete = quAddressPostBeforeDelete
    OnNewRecord = quAddressPostNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PostNo,AddressNo,Address,RegionName,WorkTime,NotWork,'
      '       LicenseNo,LicenseDate,LicenseVidNo,LicenseEndDate,'
      '       TobacoLicenseNo,TobacoLicenseDate,TobacoLicenseVidNo,'
      '       TobacoLicenseEndDate,SpravDostavka, TimeDelivery,'
      '       CountNotCloseNaklR, WeekdayNo , WeekdayNo2, MaxTonnage,'
      '       TipAddr, GLNAddress,TradePointNo,EMail,PhoneTT,AddInfo'
      'from AddressPost'
      'where PostNo=:PostNo'
      'order by AddressNo '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateAddressPost
    Left = 512
    Top = 144
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quAddressPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.AddressPost.PostNo'
    end
    object quAddressPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.AddressPost.AddressNo'
    end
    object quAddressPostAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 200
    end
    object quAddressPostRegionName: TStringField
      FieldName = 'RegionName'
      Origin = 'BASE.AddressPost.RegionName'
      FixedChar = True
      Size = 10
    end
    object quAddressPostWorkTime: TStringField
      FieldName = 'WorkTime'
      Origin = 'BASE.AddressPost.WorkTime'
      FixedChar = True
      Size = 50
    end
    object quAddressPostNotWork: TBooleanField
      FieldName = 'NotWork'
      Origin = 'BASE.AddressPost.NotWork'
    end
    object quAddressPostLicenseDate: TDateTimeField
      FieldName = 'LicenseDate'
      Origin = 'BASE.AddressPost.LicenseDate'
      OnSetText = quAddressPostLicenseDateSetText
      EditMask = '!00/00/0000;1;_'
    end
    object quAddressPostLicenseVidNo: TSmallintField
      FieldName = 'LicenseVidNo'
      Origin = 'BASE.AddressPost.LicenseVidNo'
    end
    object quAddressPostLicenseEndDate: TDateTimeField
      FieldName = 'LicenseEndDate'
      Origin = 'BASE.AddressPost.LicenseEndDate'
      OnSetText = quAddressPostLicenseDateSetText
      EditMask = '!00/00/0000;1;_'
    end
    object quAddressPostTobacoLicenseDate: TDateTimeField
      FieldName = 'TobacoLicenseDate'
      Origin = 'BASE.AddressPost.TobacoLicenseDate'
      OnSetText = quAddressPostLicenseDateSetText
      EditMask = '!00/00/0000;1;_'
    end
    object quAddressPostTobacoLicenseVidNo: TSmallintField
      FieldName = 'TobacoLicenseVidNo'
      Origin = 'BASE.AddressPost.TobacoLicenseVidNo'
    end
    object quAddressPostTobacoLicenseEndDate: TDateTimeField
      FieldName = 'TobacoLicenseEndDate'
      Origin = 'BASE.AddressPost.TobacoLicenseEndDate'
      OnSetText = quAddressPostLicenseDateSetText
      EditMask = '!00/00/0000;1;_'
    end
    object quAddressPostSpravDostavka: TStringField
      FieldName = 'SpravDostavka'
      Origin = 'BASE.AddressPost.SpravDostavka'
      FixedChar = True
      Size = 50
    end
    object quAddressPostTimeDelivery: TDateTimeField
      FieldName = 'TimeDelivery'
      Origin = 'BASE.AddressPost.TimeDelivery'
      DisplayFormat = 'hh:mm'
      EditMask = '!90:00;1;_'
    end
    object quAddressPostCountNotCloseNaklR: TSmallintField
      FieldName = 'CountNotCloseNaklR'
      Origin = 'BASE.AddressPost.CountNotCloseNaklR'
    end
    object quAddressPostWeekdayNo: TSmallintField
      FieldName = 'WeekdayNo'
      Origin = 'BASE.AddressPost.WeekdayNo'
    end
    object quAddressPostWeekdayNo2: TSmallintField
      FieldName = 'WeekdayNo2'
      Origin = 'BASE.AddressPost.WeekdayNo2'
    end
    object quAddressPostMaxTonnage: TBCDField
      FieldName = 'MaxTonnage'
      Origin = 'BASE.AddressPost.MaxTonnage'
      Precision = 18
      Size = 3
    end
    object quAddressPostTipAddr: TStringField
      FieldName = 'TipAddr'
      Origin = 'BASE.AddressPost.TipAddr'
      FixedChar = True
      Size = 2
    end
    object quAddressPostTipAddrName: TStringField
      FieldKind = fkLookup
      FieldName = 'TipAddrName'
      LookupDataSet = quTipAddessPost
      LookupKeyFields = 'TipAddr'
      LookupResultField = 'TipAddrName'
      KeyFields = 'TipAddr'
      Size = 50
      Lookup = True
    end
    object quAddressPostGLNAddress: TStringField
      FieldName = 'GLNAddress'
      Origin = 'BASE.AddressPost.GLNAddress'
      FixedChar = True
      Size = 25
    end
    object quAddressPostTradePointNo: TSmallintField
      FieldName = 'TradePointNo'
      Origin = 'BASE.AddressPost.TradePointNo'
    end
    object quAddressPostEMail: TStringField
      FieldName = 'EMail'
      Origin = 'BASE.AddressPost.EMail'
      FixedChar = True
      Size = 100
    end
    object quAddressPostPhoneTT: TStringField
      FieldName = 'PhoneTT'
      Origin = 'BASE.AddressPost.PhoneTT'
      FixedChar = True
      Size = 100
    end
    object quAddressPostLicenseNo: TStringField
      FieldName = 'LicenseNo'
      Origin = 'BASE.AddressPost.LicenseNo'
      FixedChar = True
      Size = 25
    end
    object quAddressPostTobacoLicenseNo: TStringField
      FieldName = 'TobacoLicenseNo'
      Origin = 'BASE.AddressPost.TobacoLicenseNo'
      FixedChar = True
      Size = 25
    end
    object quAddressPostAddInfo: TStringField
      FieldName = 'AddInfo'
      Origin = 'BASE.AddressPost.AddInfo'
      FixedChar = True
      Size = 100
    end
  end
  object dsAddressPost: TDataSource
    DataSet = quAddressPost
    Left = 512
    Top = 200
  end
  object UpdateAddressPost: TUpdateSQL
    ModifySQL.Strings = (
      'update AddressPost'
      'set'
      '  PostNo = :PostNo,'
      '  AddressNo = :AddressNo,'
      '  Address = :Address,'
      '  RegionName = :RegionName,'
      '  WorkTime = :WorkTime,'
      '  NotWork = :NotWork,'
      '  LicenseNo = :LicenseNo,'
      '  LicenseDate = :LicenseDate,'
      '  LicenseVidNo = :LicenseVidNo,'
      '  LicenseEndDate = :LicenseEndDate,'
      '  TobacoLicenseNo = :TobacoLicenseNo,'
      '  TobacoLicenseDate = :TobacoLicenseDate,'
      '  TobacoLicenseVidNo = :TobacoLicenseVidNo,'
      '  TobacoLicenseEndDate = :TobacoLicenseEndDate,'
      '  SpravDostavka = :SpravDostavka,'
      '  TimeDelivery = :TimeDelivery,'
      '  CountNotCloseNaklR = :CountNotCloseNaklR,'
      '  WeekdayNo = :WeekdayNo,'
      '  WeekdayNo2 = :WeekdayNo2,'
      '  MaxTonnage = :MaxTonnage,'
      '  TipAddr = :TipAddr,'
      '  GLNAddress = :GLNAddress,'
      '  TradePointNo = :TradePointNo,'
      '  EMail =:EMail,'
      '  PhoneTT= :PhoneTT,'
      '  AddInfo= :AddInfo'
      'where'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo')
    InsertSQL.Strings = (
      'insert into AddressPost'
      
        '  (PostNo, AddressNo, Address, RegionName, WorkTime, NotWork, Li' +
        'censeNo, '
      '   LicenseDate, LicenseVidNo, LicenseEndDate, TobacoLicenseNo, '
      'TobacoLicenseDate, '
      
        '   TobacoLicenseVidNo, TobacoLicenseEndDate, SpravDostavka, Time' +
        'Delivery, '
      
        '   CountNotCloseNaklR, WeekdayNo, WeekdayNo2, MaxTonnage, TipAdd' +
        'r, '
      'GLNAddress,    TradePointNo, EMail, PhoneTT,AddInfo)'
      'values'
      
        '  (:PostNo, :AddressNo, :Address, :RegionName, :WorkTime, :NotWo' +
        'rk, :LicenseNo, '
      
        '   :LicenseDate, :LicenseVidNo, :LicenseEndDate, :TobacoLicenseN' +
        'o, '
      ':TobacoLicenseDate, '
      '   :TobacoLicenseVidNo, :TobacoLicenseEndDate, :SpravDostavka, '
      ':TimeDelivery, '
      
        '   :CountNotCloseNaklR, :WeekdayNo, :WeekdayNo2, :MaxTonnage, :T' +
        'ipAddr, '
      '   :GLNAddress, :TradePointNo,:EMail, :PhoneTT,:AddInfo)')
    DeleteSQL.Strings = (
      'delete from AddressPost'
      'where'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo')
    Left = 512
    Top = 264
  end
  object quPostEndLicense: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Sotrud.SotrudName,Post.Name,AddressPost.LicenseEndDate, S' +
        'otrud.SotrudNo, AddressPost.Address'
      
        'from Post, AddressPost left outer join Sotrud on (AddressPost.So' +
        'trudNo=Sotrud.SotrudNo)'
      
        'where ((AddressPost.LicenseEndDate<GetDate() and  AddressPost.Li' +
        'censeEndDate is not null) or'
      
        '      (AddressPost.TobacoLicenseEndDate<GetDate() and  AddressPo' +
        'st.TobacoLicenseEndDate is not null) )and'
      '      (Post.PostNo=AddressPost.PostNo)'
      'order by Sotrud.SotrudName,Post.Name'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 40
    Top = 48
    object quPostEndLicenseSotrudName: TStringField
      FieldName = 'SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPostEndLicenseName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostEndLicenseLicenseEndDate: TDateTimeField
      FieldName = 'LicenseEndDate'
    end
    object quPostEndLicenseSotrudNo: TIntegerField
      FieldName = 'SotrudNo'
    end
    object quPostEndLicenseAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'frxDBDataset1'
    CloseDataSource = False
    DataSource = dsPostEndLicense
    Left = 40
    Top = 160
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38727.511765312500000000
    ReportOptions.LastChange = 38775.552576516200000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure Memo10OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      'if <frxDBOstatok."IsBrand"> <> 0 then'
      '  Memo10.font.style:=1'
      '  else'
      '  Memo10.font.style:=0;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 40
    Top = 216
    Datasets = <
      item
        DataSetName = 'frxDBOstatok'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 5.000000000000000000
      BottomMargin = 5.000000000000000000
      Columns = 2
      ColumnWidth = 138.500000000000000000
      ColumnPositions.Strings = (
        '0'
        '138,50')
      PrintOnPreviousPage = True
      object ColumnHeader1: TfrxColumnHeader
        Height = 34.015770000000000000
        Top = 18.897650000000000000
        Width = 1084.725110000000000000
        object Memo1: TfrxMemoView
          Width = 208.045946820000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1116#1056#176#1056#1105#1056#1112#1056#181#1056#1029#1056#1109#1056#1030#1056#176#1056#1029#1056#1105#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo2: TfrxMemoView
          Left = 208.045946820000000000
          Width = 29.731216590000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8217' '#1057#1107#1056#1111' -'#1056#1108#1056#181)
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo3: TfrxMemoView
          Left = 237.777163410000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice1]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo4: TfrxMemoView
          Left = 294.536758730000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice2]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo5: TfrxMemoView
          Left = 351.296354050000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice3]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo6: TfrxMemoView
          Left = 408.055949370000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            '[NameColnPrice4]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo7: TfrxMemoView
          Left = 464.815544680000000000
          Width = 56.759595320000000000
          Height = 34.015770000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Page#]')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 113.385900000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBOstatok."FieldGroup"'
        object Memo8: TfrxMemoView
          Width = 521.575140000000000000
          Height = 22.677180000000000000
          Color = clSilver
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBOstatok."FieldGroup"]')
          ParentFont = False
        end
      end
      object GroupHeader2: TfrxGroupHeader
        Height = 22.677180000000000000
        Top = 158.740260000000000000
        Width = 1084.725110000000000000
        Condition = 'frxDBOstatok."FieldGroup2"'
        object Memo9: TfrxMemoView
          Width = 521.575140000000100000
          Height = 22.677180000000000000
          Color = 14211288
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold, fsItalic]
          HAlign = haCenter
          Memo.UTF8 = (
            '[frxDBOstatok."FieldGroup2"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 204.094620000000000000
        Width = 1084.725110000000000000
        DataSetName = 'frxDBOstatok'
        RowCount = 0
        Stretched = True
        object Memo10: TfrxMemoView
          Left = 38.525436480000010000
          Width = 169.520510340000000000
          Height = 18.897650000000000000
          OnBeforePrint = 'Memo10OnBeforePrint'
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."NameTovar"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo11: TfrxMemoView
          Left = 208.045946820000000000
          Width = 29.731216590000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."KolPerPak"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo12: TfrxMemoView
          Left = 237.777163410000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price1]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 294.536758730000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price2]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo14: TfrxMemoView
          Left = 351.296354050000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price3]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 408.055949370000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Price4]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 464.815544680000000000
          Width = 56.759595320000000000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[KolOst]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Width = 38.525436477272700000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBOstatok."TovarNo"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        Top = 245.669450000000000000
        Width = 1084.725110000000000000
      end
      object GroupFooter2: TfrxGroupFooter
        Top = 268.346630000000000000
        Width = 1084.725110000000000000
      end
    end
  end
  object dsPostEndLicense: TDataSource
    DataSet = quPostEndLicense
    Left = 40
    Top = 104
  end
  object quPostWithAsk: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Sotrud.SotrudName,Post.Name,CommentAsk'
      
        'from Post left outer join (select AddressPostToSotrud.PostNo,Sot' +
        'rud.SotrudName'
      '                           from AddressPostToSotrud,Sotrud'
      
        '                           where AddressPostToSotrud.SotrudNo=So' +
        'trud.SotrudNo) as Sotrud on Post.PostNo=Sotrud.PostNo'
      'where Post.Ask =1'
      'group by Sotrud.SotrudName,Post.Name,CommentAsk'
      'order by Sotrud.SotrudName,Post.Name')
    Left = 128
    Top = 48
    object quPostWithAskSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPostWithAskName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPostWithAskCommentAsk: TStringField
      FieldName = 'CommentAsk'
      Origin = 'BASE.Post.CommentAsk'
      FixedChar = True
      Size = 50
    end
  end
  object dsPostWithAsk: TDataSource
    DataSet = quPostWithAsk
    Left = 128
    Top = 96
  end
  object frxDBDataset2: TfrxDBDataset
    UserName = 'frxDBDataset2'
    CloseDataSource = False
    DataSource = dsPostWithAsk
    Left = 128
    Top = 152
  end
  object quUsers: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select UserNo,UserName'
      'from Users'
      'order by UserNo')
    Left = 408
    Top = 96
  end
  object quPostEndDogovor: TQuery
    AfterCancel = quAddressPostBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Sotrud.SotrudName,Post.Name,Post.DateDogovor,Contracts.No' +
        'mContract DogovorNo'
      'from Post, Contracts, AddressPost, Sotrud'
      'where Contracts.DateContract <: DateDogovor and'
      '          Post.PostNo = Contracts.PostNo and'
      '          Contracts.TipContract = 2 and '
      '          Sotrud.SotrudNo=AddressPost.SotrudNo'
      'order by Sotrud.SotrudName,Post.Name'
      ' ')
    Left = 128
    Top = 200
    ParamData = <
      item
        DataType = ftUnknown
        ParamType = ptUnknown
      end>
    object quPostEndDogovorSotrudName: TStringField
      FieldName = 'SotrudName'
      Origin = 'BASE.Sotrud.SotrudName'
      FixedChar = True
      Size = 30
    end
    object quPostEndDogovorName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPostEndDogovorDateDogovor: TDateTimeField
      FieldName = 'DateDogovor'
      Origin = 'BASE.Post.DateDogovor'
    end
    object quPostEndDogovorDogovorNo: TStringField
      FieldName = 'DogovorNo'
      Origin = 'BASE.Post.DogovorNo'
      FixedChar = True
      Size = 10
    end
  end
  object frxDBDataset3: TfrxDBDataset
    UserName = 'frxDBDataset3'
    CloseDataSource = False
    DataSource = dsPostEndDogovor
    Left = 208
    Top = 248
  end
  object dsPostEndDogovor: TDataSource
    DataSet = quPostEndDogovor
    Left = 88
    Top = 272
  end
  object PopupMenu2: TPopupMenu
    Left = 720
    Top = 264
    object N7: TMenuItem
      Action = acPrintWithAsk
    end
  end
  object spCopyPostToNSLTD: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CopyPostToNSLTD'
    Left = 48
    Top = 328
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftSmallint
        Name = '@PostNo'
        ParamType = ptInput
      end>
  end
  object quTipAddessPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipAddr,TipAddrName'
      'from TipAddressPost'
      'order by TipAddr')
    Left = 616
    Top = 144
    object quTipAddessPostTipAddr: TStringField
      FieldName = 'TipAddr'
      Origin = 'BASE.TipAddressPost.TipAddr'
      FixedChar = True
      Size = 2
    end
    object quTipAddessPostTipAddrName: TStringField
      FieldName = 'TipAddrName'
      Origin = 'BASE.TipAddressPost.TipAddrName'
      FixedChar = True
      Size = 50
    end
  end
end
