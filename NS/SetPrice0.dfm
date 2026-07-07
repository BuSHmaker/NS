object fmSetPrice: TfmSetPrice
  Left = 126
  Top = 128
  Width = 696
  Height = 480
  Caption = #1059#1089#1090#1072#1085#1086#1074#1082#1080' '#1094#1077#1085
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object StatusBar1: TStatusBar
    Left = 0
    Top = 428
    Width = 688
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
    Width = 688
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
    Width = 688
    Height = 374
    Align = alClient
    AllowedOperations = [alopInsertEh, alopUpdateEh, alopAppendEh]
    ColumnDefValues.Title.TitleButton = True
    DataSource = dsSetPrice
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
        FieldName = 'DocNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Width = 91
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'IsReady'
        Footers = <>
        Title.Caption = #1040#1082#1090#1080#1074#1085#1072
        Width = 62
      end
      item
        EditButtons = <>
        FieldName = 'DateDoc'
        Footers = <>
        Title.Caption = #1044#1072#1090#1072' '#1087#1077#1088#1077#1086#1094#1077#1085#1082#1080
        Width = 160
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        Title.Caption = #1055#1086#1089#1090#1072#1074#1097#1080#1082
        Width = 263
      end
      item
        EditButtons = <>
        FieldName = 'UserName'
        Footers = <>
        Title.Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
        Width = 172
      end
      item
        EditButtons = <>
        FieldName = 'DateSetPrice'
        Footers = <>
        Title.Caption = #1055#1077#1088#1077#1086#1094#1077#1085#1082#1072' '#1087#1088#1080#1084#1077#1085#1077#1085#1072
        Width = 160
      end
      item
        EditButtons = <>
        FieldName = 'Spravka'
        Footers = <>
        Title.Caption = #1050#1086#1084#1084#1077#1085#1090#1072#1088#1080#1081
        Width = 357
      end>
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
    object N3: TMenuItem
      Caption = #1048#1089#1090#1086#1088#1080#1103' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    OnUpdate = ActionList1Update
    Left = 464
    Top = 96
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
    end
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
    end
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acAddExecute
    end
    object acDel: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDelExecute
    end
  end
  object quSetPrice: TRxQuery
    CachedUpdates = True
    BeforePost = quSetPriceBeforePost
    BeforeDelete = quSetPriceBeforeDelete
    OnNewRecord = quSetPriceNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select SP.DocNo,SP.ContractNo,SP.AppendixNo,SP.DateDoc,SP.UserNo' +
        ','
      
        '       SP.DateInsert,SP.UserSetPriceNo,SP.DateSetPrice,SP.Spravk' +
        'a,Sp.IsReady,'
      '       Post.Name,Post.PostNo, BCA.DateAppendix, '
      '       Users.UserName, Users2.UserName UserName1'
      'from   SetPriceM SP  '
      
        '       left outer join BossContracts BC on SP.ContractNo = BC.Co' +
        'ntractNo'
      
        '       left outer join BossContractAppendix BCA on BC.ContractNo' +
        '=BCA.ContractNo and SP.AppendixNo = BCA.AppendixNo'
      '       left outer join Users   on SP.UserNo = Users.UserNo'
      
        '       left outer join Users Users2   on SP.UserSetPriceNo = Use' +
        'rs2.UserNo'
      '       left outer join Post on Post.OKPO=BC.OKPO'
      
        '                                                                ' +
        '     '
      'where (%_where)'
      'order by  %_OrderBy'
      ' '
      ''
      ' ')
    UpdateObject = UpSetPrice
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
        Value = 'DocNo'
      end>
    Left = 80
    Top = 64
    object quSetPriceDocNo: TIntegerField
      FieldName = 'DocNo'
      Origin = 'DocNo'
    end
    object quSetPriceContractNo: TSmallintField
      FieldName = 'ContractNo'
    end
    object quSetPriceAppendixNo: TSmallintField
      FieldName = 'AppendixNo'
    end
    object quSetPriceDateDoc: TDateTimeField
      FieldName = 'DateDoc'
      Origin = 'DateDoc'
      EditMask = '!99/99/0099;1;_'
    end
    object quSetPriceUserNo: TSmallintField
      FieldName = 'UserNo'
    end
    object quSetPriceDateInsert: TDateTimeField
      FieldName = 'DateInsert'
    end
    object quSetPriceUserSetPriceNo: TSmallintField
      FieldName = 'UserSetPriceNo'
    end
    object quSetPriceDateSetPrice: TDateTimeField
      FieldName = 'DateSetPrice'
      Origin = 'DateSetPrice'
    end
    object quSetPriceSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'Spravka'
      FixedChar = True
      Size = 150
    end
    object quSetPriceIsReady: TBooleanField
      FieldName = 'IsReady'
      Origin = 'IsReady'
    end
    object quSetPriceName: TStringField
      FieldName = 'Name'
      Origin = 'Name'
      FixedChar = True
      Size = 30
    end
    object quSetPricePostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quSetPriceDateAppendix: TDateTimeField
      FieldName = 'DateAppendix'
    end
    object quSetPriceUserName: TStringField
      FieldName = 'UserName'
      Origin = 'Users.UserName'
      FixedChar = True
    end
    object quSetPriceUserName1: TStringField
      FieldName = 'UserName1'
      FixedChar = True
    end
  end
  object dsSetPrice: TDataSource
    DataSet = quSetPrice
    Left = 80
    Top = 128
  end
  object UpSetPrice: TUpdateSQL
    ModifySQL.Strings = (
      'update SetPriceM'
      'set'
      '  DocNo = :DocNo,'
      '  ContractNo = :ContractNo,'
      '  AppendixNo = :AppendixNo,'
      '  DateDoc = :DateDoc,'
      '  UserNo = :UserNo,'
      '  DateInsert = :DateInsert,'
      '  UserSetPriceNo = :UserSetPriceNo,'
      '  DateSetPrice = :DateSetPrice,'
      '  Spravka = :Spravka,'
      '  IsReady = :IsReady'
      'where'
      '  DocNo = :OLD_DocNo')
    InsertSQL.Strings = (
      'insert into SetPriceM'
      
        '  (DocNo, ContractNo, AppendixNo, DateDoc, UserNo, DateInsert, U' +
        'serSetPriceNo, '
      '   DateSetPrice, Spravka, IsReady)'
      'values'
      
        '  (:DocNo, :ContractNo, :AppendixNo, :DateDoc, :UserNo, :DateIns' +
        'ert, '
      ':UserSetPriceNo, '
      '   :DateSetPrice, :Spravka, :IsReady)')
    DeleteSQL.Strings = (
      'delete from SetPriceM'
      'where'
      '  DocNo = :OLD_DocNo')
    Left = 80
    Top = 200
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 344
    Top = 136
  end
end
