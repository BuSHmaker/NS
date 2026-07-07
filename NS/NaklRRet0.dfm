object fmNaklRRet: TfmNaklRRet
  Left = 108
  Top = 198
  Width = 783
  Height = 519
  Caption = #1042#1086#1079#1074#1088#1072#1090#1085#1099#1077' '#1085#1072#1082#1083#1072#1076#1085#1099#1077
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
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 775
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 771
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 758
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Action = acExit
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 467
    Width = 775
    Height = 19
    Panels = <>
  end
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 28
    Width = 775
    Height = 439
    Align = alClient
    AllowedSelections = [gstRecordBookmarks, gstAll]
    DataSource = dsNaklRRet
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = acEditNaklRRetExecute
    OnKeyDown = RxDBGrid1KeyDown
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'NaklNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
      end
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        Title.Caption = #8470
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'DateNakl'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072
        Title.TitleButton = True
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'NameBuh'
        Footers = <>
        Title.Caption = #1058#1080#1087
        Title.TitleButton = True
        Width = 57
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Title.TitleButton = True
        Width = 242
      end
      item
        EditButtons = <>
        FieldName = 'Address'
        Footers = <>
        Title.Caption = #1040#1076#1088#1077#1089
        Title.TitleButton = True
        Width = 300
      end
      item
        EditButtons = <>
        FieldName = 'SummaOut'
        Footers = <>
        Title.Caption = #1057#1091#1084#1084#1072
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'SummaTara'
        Footers = <>
        Title.Caption = #1058#1072#1088#1072
        Title.TitleButton = True
        Width = 91
      end
      item
        EditButtons = <>
        FieldName = 'SummaDolg'
        Footers = <>
        Title.Caption = #1053#1077' '#1079#1072#1082#1088#1099#1090#1086
        Title.TitleButton = True
        Width = 92
      end
      item
        EditButtons = <>
        FieldName = 'Ask'
        Footers = <>
        Title.TitleButton = True
        Width = 59
      end
      item
        EditButtons = <>
        FieldName = 'SotrudName'
        Footers = <>
        Title.Caption = #1040#1075#1077#1085#1090
        Title.TitleButton = True
        Width = 160
      end>
  end
  object quNaklRRet: TRxQuery
    CachedUpdates = True
    AfterEdit = quNaklRRetAfterEdit
    BeforePost = quNaklRRetBeforePost
    BeforeDelete = quNaklRRetBeforeDelete
    AfterScroll = quNaklRRetAfterScroll
    OnCalcFields = quNaklRRetCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklRRet.NaklNo,NaklRRet.Nom,NaklRRet.PostNo,NaklRRet.Add' +
        'ressNo,'
      
        '       NaklRRet.SummaOut,NaklRRet.DateNakl,NaklRRet.SkladNo,Nakl' +
        'RRet.SkladNoTara,'
      
        '       Post.Name,AddressPost.Address,Sklads.SkladName,SkladsTara' +
        '.NameOtdel SkladNameTara,'
      
        '       NaklRRet.Spravka,NaklRRet.Locked,NaklRRet.UserNoLocked,Us' +
        'ers.UserName,'
      
        '       TipNakl.TipName NameBuh,NaklRRet.SummaSaleTara,NaklRRet.S' +
        'ummaRetTara,'
      '       NaklRRet.SummaDolg,NaklRRet.Ask, NaklRRet.SotrudNo'
      
        'from NaklRRet left outer join Users on NaklRRet.UserNo=Users.Use' +
        'rNo'
      
        '                         left outer join Sotrud on NaklRRet.Sotr' +
        'udNo=Sotrud.SotrudNo,'
      '     Post,AddressPost,Sklads,SkladsTara,TipNakl'
      'where NaklRRet.PostNo=Post.PostNo and'
      '      NaklRRet.PostNo=AddressPost.PostNo and'
      '      NaklRRet.AddressNo=AddressPost.AddressNo and'
      '      NaklRRet.SkladNo=Sklads.SkladNo and'
      '      NaklRRet.SkladNoTara=SkladsTara.OtdelNo and'
      '      NaklRRet.Buh=TipNakl.TipNo and'
      '      %_where'
      'order by %_order      ')
    UpdateObject = UpdateNaklRRet
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'NaklNo'
      end>
    Left = 224
    Top = 104
    object quNaklRRetNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklRRet.NaklNo'
    end
    object quNaklRRetNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklRRet.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklRRetPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklRRet.PostNo'
    end
    object quNaklRRetAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.NaklRRet.AddressNo'
    end
    object quNaklRRetSummaOut: TBCDField
      FieldName = 'SummaOut'
      Origin = 'BASE.NaklRRet.SummaOut'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRRetDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklRRet.DateNakl'
      OnChange = quNaklRRetDateNaklChange
      EditMask = '!99/99/0000;1;_'
    end
    object quNaklRRetSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.NaklRRet.SkladNo'
    end
    object quNaklRRetSkladNoTara: TSmallintField
      FieldName = 'SkladNoTara'
      Origin = 'BASE.NaklRRet.SkladNoTara'
    end
    object quNaklRRetName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quNaklRRetAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
    object quNaklRRetSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
    object quNaklRRetSkladNameTara: TStringField
      FieldName = 'SkladNameTara'
      Origin = 'BASE.SkladsTara.NameOtdel'
      FixedChar = True
    end
    object quNaklRRetNameBuh: TStringField
      FieldName = 'NameBuh'
      Origin = 'BASE.TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object quNaklRRetSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.NaklRRet.Spravka'
      FixedChar = True
      Size = 100
    end
    object quNaklRRetLocked: TBooleanField
      FieldName = 'Locked'
      Origin = 'BASE.NaklRRet.Locked'
      OnChange = quNaklRRetLockedChange
    end
    object quNaklRRetUserNoLocked: TSmallintField
      FieldName = 'UserNoLocked'
      Origin = 'BASE.NaklRRet.UserNoLocked'
    end
    object quNaklRRetUserName: TStringField
      FieldName = 'UserName'
      Origin = 'BASE.Users.UserName'
      FixedChar = True
    end
    object quNaklRRetSummaSaleTara: TBCDField
      FieldName = 'SummaSaleTara'
      Origin = 'BASE.NaklRRet.SummaSaleTara'
      Precision = 18
      Size = 2
    end
    object quNaklRRetSummaRetTara: TBCDField
      FieldName = 'SummaRetTara'
      Origin = 'BASE.NaklRRet.SummaRetTara'
      Precision = 18
      Size = 2
    end
    object quNaklRRetSummaTovar: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaTovar'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quNaklRRetSummaTara: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SummaTara'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quNaklRRetSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.NaklRRet.SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRRetAsk: TBooleanField
      DisplayLabel = #1055#1086#1084#1077#1090#1082#1072
      FieldName = 'Ask'
      Origin = 'BASE.NaklRRet.Ask'
    end
    object quNaklRRetAddressLC: TStringField
      FieldKind = fkLookup
      FieldName = 'AddressLC'
      LookupDataSet = quAddressPost
      LookupKeyFields = 'AddressNo'
      LookupResultField = 'Address'
      KeyFields = 'AddressNo'
      Lookup = True
    end
    object quNaklRRetSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.NaklRRet.SotrudNo'
    end
    object quNaklRRetSotrudName: TStringField
      FieldKind = fkLookup
      FieldName = 'SotrudName'
      LookupDataSet = quSotrud
      LookupKeyFields = 'SotrudNo'
      LookupResultField = 'SotrudName'
      KeyFields = 'SotrudNo'
      Lookup = True
    end
  end
  object dsNaklRRet: TDataSource
    DataSet = quNaklRRet
    Left = 224
    Top = 168
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 528
    Top = 208
    object acExit: TAction
      Caption = 'acExit'
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acEditNaklRRet: TAction
      Caption = 'acEditNaklRRet'
      OnExecute = acEditNaklRRetExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ShortCut = 46
      OnExecute = acDelExecute
      OnUpdate = acDelUpdate
    end
  end
  object UpdateNaklRRet: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklRRet'
      'set'
      '  NaklNo = :NaklNo,'
      '  Nom = :Nom,'
      '  PostNo = :PostNo,'
      '  AddressNo = :AddressNo,'
      '  DateNakl = :DateNakl,'
      '  SkladNo = :SkladNo,'
      '  SkladNoTara = :SkladNoTara,'
      '  Spravka = :Spravka,'
      '  Locked = :Locked,'
      '  UserNoLocked = :UserNoLocked,'
      '  Ask = :Ask,'
      '  SotrudNo = :SotrudNo'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklRRet'
      
        '  (NaklNo, Nom, PostNo, AddressNo, DateNakl, SkladNo, SkladNoTar' +
        'a, Spravka, '
      '   Locked, UserNoLocked, Ask, SotrudNo)'
      'values'
      
        '  (:NaklNo, :Nom, :PostNo, :AddressNo, :DateNakl, :SkladNo, :Skl' +
        'adNoTara, '
      '   :Spravka, :Locked, :UserNoLocked, :Ask, :SotrudNo)')
    DeleteSQL.Strings = (
      'delete from NaklRRet'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 224
    Top = 232
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 612
    Top = 129
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 440
    Top = 208
    object N1: TMenuItem
      Action = acDel
    end
    object N2: TMenuItem
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
      OnClick = N2Click
    end
  end
  object quAddressPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select AddressNo, (convert(varchar(5),AddressNo)+'#39'. '#39'+Address) A' +
        'ddress'
      'from AddressPost'
      'where PostNo=:PostNo'
      'order by AddressNo')
    Left = 524
    Top = 129
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quAddressPostAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.AddressPost.AddressNo'
    end
    object quAddressPostAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 57
    end
  end
  object quSotrud: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SotrudNo,SotrudName'
      'from Sotrud'
      'order by SotrudName')
    Left = 440
    Top = 128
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
