object fmLimitDolgTara: TfmLimitDolgTara
  Left = 204
  Top = 91
  Width = 707
  Height = 381
  ActiveControl = RxDBGrid1
  Caption = #1051#1080#1084#1080#1090' '#1076#1086#1083#1075#1072' '#1087#1086' '#1090#1072#1088#1077
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 699
    Height = 306
    Align = alClient
    DataSource = dsLimitDolgTara
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'PostNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Width = 334
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Address'
        Title.Caption = #1040#1076#1088#1077#1089
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 306
    Width = 699
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      699
      41)
    object bbOk: TBitBtn
      Left = 531
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight]
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333377F3333333333000033334224333333333333
        337337F3333333330000333422224333333333333733337F3333333300003342
        222224333333333373333337F3333333000034222A22224333333337F337F333
        7F33333300003222A3A2224333333337F3737F337F33333300003A2A333A2224
        33333337F73337F337F33333000033A33333A222433333337333337F337F3333
        0000333333333A222433333333333337F337F33300003333333333A222433333
        333333337F337F33000033333333333A222433333333333337F337F300003333
        33333333A222433333333333337F337F00003333333333333A22433333333333
        3337F37F000033333333333333A223333333333333337F730000333333333333
        333A333333333333333337330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object bbPrint: TBitBtn
      Left = 448
      Top = 8
      Width = 75
      Height = 25
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
      OnClick = bbPrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object quLimitDolgTara: TRxQuery
    CachedUpdates = True
    BeforeDelete = quLimitDolgTaraBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select LimitDolgTara.PostNo,Post.Name, LimitDolgTara.AddressNo,A' +
        'ddressPost.Address'
      'from LimitDolgTara,Post,AddressPost'
      'where LimitDolgTara.PostNo    =Post.PostNo  AND'
      '          LimitDolgTara.AddressNo=AddressPost.AddressNo AND'
      '          LimitDolgTara.PostNo=AddressPost.PostNo'
      
        'group by LimitDolgTara.PostNo,Post.Name, LimitDolgTara.AddressNo' +
        ',AddressPost.Address'
      'order by %_order'
      ' ')
    UpdateObject = UpdateLimitDolgTara
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Post.Name'
      end>
    Left = 224
    Top = 40
    object quLimitDolgTaraPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.LimitDolgTara.PostNo'
    end
    object quLimitDolgTaraName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quLimitDolgTaraAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.LimitDolgTara.AddressNo'
    end
    object quLimitDolgTaraAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.AddressPost.Address'
      FixedChar = True
      Size = 50
    end
  end
  object dsLimitDolgTara: TDataSource
    DataSet = quLimitDolgTara
    Left = 224
    Top = 96
  end
  object UpdateLimitDolgTara: TUpdateSQL
    ModifySQL.Strings = (
      'update LimitDolgTara'
      'set'
      '  PostNo = :PostNo,'
      '  AddressNo = :AddressNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol'
      'where'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo')
    InsertSQL.Strings = (
      'insert into LimitDolgTara'
      '  (PostNo, AddressNo, TaraNo, Kol)'
      'values'
      '  (:PostNo, :AddressNo, :TaraNo, :Kol)')
    DeleteSQL.Strings = (
      'delete from LimitDolgTara'
      'where'
      '  PostNo = :OLD_PostNo and'
      '  AddressNo = :OLD_AddressNo')
    Left = 224
    Top = 144
  end
end
