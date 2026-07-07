object fmNaklP_: TfmNaklP_
  Left = 38
  Top = 199
  Width = 770
  Height = 534
  ActiveControl = RxDBGrid1
  Caption = #1055#1088#1080#1093#1086#1076#1085#1099#1077' '#1085#1072#1082#1083#1072#1076#1085#1099#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 762
    Height = 437
    Align = alClient
    DataSource = dsNaklP
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    PopupMenu = PopupMenu1
    ReadOnly = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = RxDBGrid1DrawColumnCell
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnGetCellParams = RxDBGrid1GetCellParams
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = #1050#1086#1076
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BuhName'
        Title.Caption = #1058#1080#1087
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'AllSumma'
        Title.Caption = #1057#1091#1084#1084#1072' '#1087#1086#1083#1085'.'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaDolg'
        Title.Caption = #1044#1086#1083#1075
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaTara'
        Title.Caption = #1058#1072#1088#1072
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NomHodka'
        Title.Caption = ' '#1061#1086#1076#1082#1072
        Width = 43
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateHodka'
        Title.Caption = #1044#1072#1090#1072' '#1093#1086#1076#1082#1080
        Width = 66
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CarName'
        Title.Caption = #1040#1074#1090#1086#1084#1086#1073#1080#1083#1100
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        Width = 20
        Visible = True
      end
      item
        Expanded = False
        Width = 20
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Address'
        Title.Caption = #1040#1076#1088#1077#1089
        Width = 266
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NomInput'
        Title.Caption = #1042#1093'. '#1085#1086#1084#1077#1088
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateInput'
        Title.Caption = #1042#1093'. '#1076#1072#1090#1072
        Width = 80
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 437
    Width = 762
    Height = 50
    Align = alBottom
    TabOrder = 1
    object bbCancel: TBitBtn
      Left = 508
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
      Left = 387
      Top = 10
      Width = 93
      Height = 31
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
      OnClick = bbPrintClick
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
  object quNaklP: TRxQuery
    CachedUpdates = True
    AfterEdit = quNaklPAfterEdit
    BeforePost = quNaklPBeforePost
    AfterPost = quNaklPAfterPost
    BeforeDelete = quNaklPBeforeDelete
    OnCalcFields = quNaklPCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklP.NaklNo,NaklP.Nom,NaklP.PostNo,NaklP.DateNakl,NaklP.' +
        'Buh, NaklP.AskSpravka,'
      
        '       NaklP.Summa,NaklP.SummaBreak,NaklP.SummaDolg,NaklP.SummaT' +
        'ara,'
      
        '       NaklP.SummaDolgTara,NaklP.TipTara,NaklP.VidNaklNo,NaklP.U' +
        'serNo,'
      
        '       NaklP.Locked,NaklP.UserNoLocked,NaklP.OtdelNoTara,NaklP.S' +
        'kladNo,'
      '       Post.Name,Users.ColorLocked,NaklP.ToArh,NaklP.DateToArh,'
      
        '       NaklP.ExpeditorNo, NaklPToHodka.NomHodka, NaklPToHodka.Da' +
        'teHodka,'
      '       NaklPToHodka.CarName, NaklPToHodka.ExpeditorName,'
      
        '       NaklP.Ask,NaklP.AddressNo,AddressPost.Address, NaklP.NomI' +
        'nput, NaklP.DateInput,'
      '       ISNULL(Foto.CountFoto,0) CountFoto'
      ''
      'from NaklP left outer join Post    on (Post.PostNo=NaklP.PostNo)'
      
        '           left outer join Users   on (NaklP.UserNoLocked=Users.' +
        'UserNo)'
      
        '           left outer join NaklPToHodka  on (NaklP.NaklNo=NaklPT' +
        'oHodka.NaklNo)'
      
        '           left outer join AddressPost on NaklP.PostNo=AddressPo' +
        'st.PostNo and NaklP.AddressNo=AddressPost.AddressNo'
      
        '           left outer join (select DocNo, count(*) CountFoto fro' +
        'm DocFoto where  TipDocNo=1 GROUP By DocNo) as Foto  on  (NaklP.' +
        'NaklNo = Foto.DocNo)'
      ''
      'where (NaklP.ToArh=%_ToArh) and %_where'
      'order by %_order'
      ' '
      ' '
      '  '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateNaklP
    Macros = <
      item
        DataType = ftString
        Name = '_ToArh'
        ParamType = ptInput
        Value = '0'
      end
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
        Value = 'NaklP.NaklNo'
      end>
    Left = 280
    Top = 40
    object quNaklPNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklPPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quNaklPTipTara: TSmallintField
      FieldName = 'TipTara'
    end
    object quNaklPName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quNaklPBuh: TSmallintField
      FieldName = 'Buh'
    end
    object quNaklPBuhName: TStringField
      FieldKind = fkLookup
      FieldName = 'BuhName'
      LookupDataSet = quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Size = 6
      Lookup = True
    end
    object quNaklPUserNo: TSmallintField
      FieldName = 'UserNo'
    end
    object quNaklPUserName: TStringField
      FieldKind = fkLookup
      FieldName = 'UserName'
      LookupDataSet = quUsers
      LookupKeyFields = 'UserNo'
      LookupResultField = 'UserName'
      KeyFields = 'UserNo'
      Lookup = True
    end
    object quNaklPVidNaklName: TStringField
      FieldKind = fkLookup
      FieldName = 'VidNaklName'
      LookupDataSet = quVidNaklP
      LookupKeyFields = 'VidNaklNo'
      LookupResultField = 'VidNaklName'
      KeyFields = 'VidNaklNo'
      Lookup = True
    end
    object quNaklPVidNaklNo: TSmallintField
      FieldName = 'VidNaklNo'
    end
    object quNaklPLocked: TBooleanField
      FieldName = 'Locked'
      OnChange = quNaklPLockedChange
    end
    object quNaklPUserNoLocked: TSmallintField
      FieldName = 'UserNoLocked'
    end
    object quNaklPColorLocked: TIntegerField
      FieldName = 'ColorLocked'
    end
    object quNaklPSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaBreak: TBCDField
      FieldName = 'SummaBreak'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaTara: TBCDField
      FieldName = 'SummaTara'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaDolgTara: TBCDField
      FieldName = 'SummaDolgTara'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      OnChange = quNaklPDateNaklChange
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklPAllSumma: TBCDField
      FieldKind = fkCalculated
      FieldName = 'AllSumma'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object quNaklPOtdelNoTara: TSmallintField
      FieldName = 'OtdelNoTara'
    end
    object quNaklPSkladNo: TSmallintField
      FieldName = 'SkladNo'
    end
    object quNaklPSkladName: TStringField
      FieldKind = fkLookup
      FieldName = 'SkladName'
      LookupDataSet = quSklads
      LookupKeyFields = 'SkladNo'
      LookupResultField = 'SkladName'
      KeyFields = 'SkladNo'
      Size = 10
      Lookup = True
    end
    object quNaklPToArh: TBooleanField
      FieldName = 'ToArh'
    end
    object quNaklPDateToArh: TDateTimeField
      FieldName = 'DateToArh'
    end
    object quNaklPNameOtdelTara: TStringField
      FieldKind = fkLookup
      FieldName = 'NameOtdelTara'
      LookupDataSet = dmDataModule.quSkladsTara
      LookupKeyFields = 'OtdelNo'
      LookupResultField = 'NameOtdel'
      KeyFields = 'OtdelNoTara'
      Lookup = True
    end
    object quNaklPExpeditorNo: TSmallintField
      FieldName = 'ExpeditorNo'
    end
    object quNaklPlcExpeditor: TStringField
      FieldKind = fkLookup
      FieldName = 'lcExpeditor'
      LookupDataSet = quExpeditors
      LookupKeyFields = 'ExpeditorNo'
      LookupResultField = 'ExpeditorName'
      KeyFields = 'ExpeditorNo'
      Lookup = True
    end
    object quNaklPNomHodka: TIntegerField
      FieldName = 'NomHodka'
    end
    object quNaklPDateHodka: TDateTimeField
      FieldName = 'DateHodka'
    end
    object quNaklPCarName: TStringField
      FieldName = 'CarName'
      FixedChar = True
      Size = 50
    end
    object quNaklPExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quNaklPAskSpravka: TStringField
      FieldName = 'AskSpravka'
      FixedChar = True
      Size = 50
    end
    object quNaklPAsk: TBooleanField
      FieldName = 'Ask'
    end
    object quNaklPAddressNo: TSmallintField
      FieldName = 'AddressNo'
      OnChange = quNaklPAddressNoChange
    end
    object quNaklPAddressLC: TStringField
      FieldKind = fkLookup
      FieldName = 'AddressLC'
      LookupDataSet = quAddressPost
      LookupKeyFields = 'AddressNo'
      LookupResultField = 'Address'
      KeyFields = 'AddressNo'
      Size = 50
      Lookup = True
    end
    object quNaklPAddress: TStringField
      FieldName = 'Address'
      FixedChar = True
      Size = 50
    end
    object quNaklPNomInput: TStringField
      FieldName = 'NomInput'
      FixedChar = True
      Size = 30
    end
    object quNaklPDateInput: TDateTimeField
      FieldName = 'DateInput'
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklPCountFoto: TIntegerField
      FieldName = 'CountFoto'
    end
  end
  object dsNaklP: TDataSource
    DataSet = quNaklP
    Left = 280
    Top = 96
  end
  object UpdateNaklP: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklP'
      'set'
      '  Nom = :Nom,'
      '  PostNo = :PostNo,'
      '  DateNakl = :DateNakl,'
      '  Buh = :Buh,'
      '  AskSpravka = :AskSpravka,'
      '  SummaTara = :SummaTara,'
      '  SummaDolgTara = :SummaDolgTara,'
      '  TipTara = :TipTara,'
      '  VidNaklNo = :VidNaklNo,'
      '  UserNo = :UserNo,'
      '  Locked = :Locked,'
      '  UserNoLocked = :UserNoLocked,'
      '  OtdelNoTara = :OtdelNoTara,'
      '  SkladNo = :SkladNo,'
      '  ToArh = :ToArh,'
      '  DateToArh = :DateToArh,'
      '  ExpeditorNo = :ExpeditorNo,'
      '  Ask = :Ask,'
      '  AddressNo = :AddressNo,'
      '  NomInput = :NomInput,'
      '  DateInput = :DateInput'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklP'
      
        '  (Nom, PostNo, DateNakl, Buh, AskSpravka, SummaTara, SummaDolgT' +
        'ara, TipTara, '
      
        '   VidNaklNo, UserNo, Locked, UserNoLocked, OtdelNoTara, SkladNo' +
        ', ToArh, '
      '   DateToArh, ExpeditorNo, Ask, AddressNo,NomInput,DateInput)'
      'values'
      
        '  (:Nom, :PostNo, :DateNakl, :Buh, :AskSpravka, :SummaTara, :Sum' +
        'maDolgTara, '
      
        '   :TipTara, :VidNaklNo, :UserNo, :Locked, :UserNoLocked, :Otdel' +
        'NoTara, '
      
        '   :SkladNo, :ToArh, :DateToArh, :ExpeditorNo, :Ask, :AddressNo,' +
        ':NomInput,:DateInput)')
    DeleteSQL.Strings = (
      'delete from NaklP'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 280
    Top = 152
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 616
    Top = 96
  end
  object quTipNakl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipNo,TipName'
      'from TipNakl')
    Left = 440
    Top = 272
    object quTipNaklTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object quTipNaklTipName: TStringField
      FieldName = 'TipName'
      Size = 6
    end
  end
  object quUsers: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select UserNo,UserName'
      'from Users ')
    Left = 440
    Top = 152
    object quUsersUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.Users.UserNo'
    end
    object quUsersUserName: TStringField
      FieldName = 'UserName'
      Origin = 'BASE.Users.UserName'
      FixedChar = True
    end
  end
  object quVidNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select VidNaklNo,VidNaklName'
      'from VidNaklP'
      'order by VidNaklNo')
    Left = 440
    Top = 40
    object quVidNaklPVidNaklNo: TSmallintField
      FieldName = 'VidNaklNo'
      Origin = 'BASE.VidNaklP.VidNaklNo'
    end
    object quVidNaklPVidNaklName: TStringField
      FieldName = 'VidNaklName'
      Origin = 'BASE.VidNaklP.VidNaklName'
      FixedChar = True
    end
  end
  object quSklads: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SkladNo,SkladName'
      'from Sklads'
      'order by SkladNo')
    Left = 440
    Top = 96
    object quSkladsSkladNo: TSmallintField
      FieldName = 'SkladNo'
      Origin = 'BASE.Sklads.SkladNo'
    end
    object quSkladsSkladName: TStringField
      FieldName = 'SkladName'
      Origin = 'BASE.Sklads.SkladName'
      FixedChar = True
    end
  end
  object PopupMenu1: TPopupMenu
    OnPopup = PopupMenu1Popup
    Left = 640
    Top = 344
    object N2: TMenuItem
      Caption = #1055#1077#1095#1072#1090#1100
      object N3: TMenuItem
        Caption = #1055#1088#1080#1093#1086#1076#1085#1072#1103
        OnClick = N3Click
      end
      object N4: TMenuItem
        Caption = #1050#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080' '#1053#1044#1057
        OnClick = N4Click
      end
    end
    object N1: TMenuItem
      Caption = '"'#1048#1089#1090#1086#1088#1080#1103' '#1076#1086#1082#1091#1084#1077#1085#1090#1072'"'
      OnClick = N1Click
    end
    object N5: TMenuItem
      Caption = #1055#1086#1084#1077#1090#1080#1090#1100' '#1074' '#1072#1088#1093#1080#1074
      OnClick = N5Click
    end
    object N6: TMenuItem
      Caption = #1054#1087#1083#1072#1090#1099
      OnClick = N6Click
    end
    object N7: TMenuItem
      Caption = #1055#1088#1080#1074#1103#1079#1072#1090#1100' '#1082' '#1093#1086#1076#1082#1077
      OnClick = N7Click
    end
    object N8: TMenuItem
      Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1090#1100' '#1074' '#1088#1072#1089#1093#1086#1076#1085#1091#1102
      OnClick = N8Click
    end
    object N9: TMenuItem
      Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1090#1100' '#1074' '#1072#1082#1090' '#1089#1087#1080#1089#1072#1085#1080#1103
      OnClick = N9Click
    end
    object N10: TMenuItem
      Caption = #1060#1086#1090#1086' '#1076#1086#1082#1091#1084#1077#1085#1090#1086#1074
      ShortCut = 123
      OnClick = N10Click
    end
    object N11: TMenuItem
      Action = fmNaklR.acCreateNaklPTara
    end
  end
  object quExpeditors: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'Select * '
      'from Expeditors'
      'order by ExpeditorName')
    Left = 438
    Top = 214
    object quExpeditorsExpeditorNo: TSmallintField
      FieldName = 'ExpeditorNo'
      Origin = 'BASE.Expeditors.ExpeditorNo'
    end
    object quExpeditorsExpeditorName: TStringField
      FieldName = 'ExpeditorName'
      Origin = 'BASE.Expeditors.ExpeditorName'
      FixedChar = True
      Size = 50
    end
    object quExpeditorsPhone: TStringField
      FieldName = 'Phone'
      Origin = 'BASE.Expeditors.Phone'
      FixedChar = True
    end
    object quExpeditorsDescription: TStringField
      FieldName = 'Description'
      Origin = 'BASE.Expeditors.Description'
      FixedChar = True
      Size = 50
    end
  end
  object quDeleteDocToDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'DELETE FROM DocToDoc '
      'WHERE DocDNo = :NaklNo and'
      '            TipDocMNo = 8 and'
      '            TipDocDNo = 1')
    Left = 88
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
  end
  object quInsertDocToDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'INSERT INTO DocToDoc(DocMNo, TipDocMNo, DocDNo, TipDocDNo)'
      'VALUES(:HodkaNo, 8, :NaklNo ,1)')
    Left = 88
    Top = 176
    ParamData = <
      item
        DataType = ftInteger
        Name = 'HodkaNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
  end
  object quAddressPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select AddressNo,Address'
      'from AddressPost'
      'where PostNo=:PostNo'
      'order by AddressNo')
    Left = 436
    Top = 329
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
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object spCopyNaklPToActTovarM: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.CopyNaklPToActTovarM'
    Left = 616
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftInteger
        Name = '@NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = '@Tip'
        ParamType = ptInput
        Value = '2'
      end>
  end
end
