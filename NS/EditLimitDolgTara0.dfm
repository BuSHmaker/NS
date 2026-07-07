object fmEditLimitDolgTara: TfmEditLimitDolgTara
  Left = 280
  Top = 207
  ActiveControl = RxDBGrid1
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1051#1080#1084#1080#1090' '#1076#1086#1083#1075#1072' '#1087#1086' '#1090#1072#1088#1077
  ClientHeight = 344
  ClientWidth = 348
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
    Top = 0
    Width = 348
    Height = 105
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 43
      Height = 13
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object Label2: TLabel
      Left = 17
      Top = 50
      Width = 31
      Height = 13
      Caption = #1040#1076#1088#1077#1089
    end
    object deNamePost: TDBEdit
      Left = 16
      Top = 24
      Width = 313
      Height = 21
      DataField = 'Name'
      DataSource = fmLimitDolgTara.dsLimitDolgTara
      ReadOnly = True
      TabOrder = 0
      OnEnter = deNamePostEnter
    end
    object deAddress: TDBEdit
      Left = 17
      Top = 66
      Width = 313
      Height = 21
      DataField = 'Address'
      DataSource = fmLimitDolgTara.dsLimitDolgTara
      TabOrder = 1
      OnEnter = deNamePostEnter
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 303
    Width = 348
    Height = 41
    Align = alBottom
    TabOrder = 2
    object bbOk: TBitBtn
      Left = 160
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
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
    object bbCancel: TBitBtn
      Left = 248
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 105
    Width = 348
    Height = 198
    Align = alClient
    DataSource = dsLimitDolgTara
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyUp = RxDBGrid1KeyUp
    Columns = <
      item
        Expanded = False
        FieldName = 'NameTara'
        ReadOnly = True
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 240
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Visible = True
      end>
  end
  object quLimitDolgTara: TRxQuery
    CachedUpdates = True
    BeforePost = quLimitDolgTaraBeforePost
    BeforeDelete = quLimitDolgTaraBeforeDelete
    OnNewRecord = quLimitDolgTaraNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select LimitDolgTara.PostNo,LimitDolgTara.TaraNo,LimitDolgTara.K' +
        'ol,'
      '       Tara.NameTara,LimitDolgTara.AddressNo'
      'from LimitDolgTara,Tara'
      'where LimitDolgTara.PostNo=:PostNo and'
      '           LimitDolgTara.AddressNo=:AddressNo and'
      '      LimitDolgTara.TaraNo=Tara.TaraNo'
      'order by NameTara               ')
    UpdateObject = UpdateLimitDolgTara
    Macros = <>
    Left = 240
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'AddressNo'
        ParamType = ptInput
      end>
    object quLimitDolgTaraPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.LimitDolgTara.PostNo'
    end
    object quLimitDolgTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.LimitDolgTara.TaraNo'
    end
    object quLimitDolgTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.LimitDolgTara.Kol'
      Precision = 10
      Size = 0
    end
    object quLimitDolgTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quLimitDolgTaraAddressNo: TSmallintField
      FieldName = 'AddressNo'
      Origin = 'BASE.LimitDolgTara.AddressNo'
    end
  end
  object dsLimitDolgTara: TDataSource
    DataSet = quLimitDolgTara
    Left = 240
    Top = 136
  end
  object UpdateLimitDolgTara: TUpdateSQL
    ModifySQL.Strings = (
      'update LimitDolgTara'
      'set'
      '  PostNo = :PostNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol,'
      '  AddressNo = :AddressNo'
      'where'
      '  PostNo = :OLD_PostNo and'
      '  TaraNo = :OLD_TaraNo and'
      '  AddressNo = :OLD_AddressNo')
    InsertSQL.Strings = (
      'insert into LimitDolgTara'
      '  (PostNo, TaraNo, Kol, AddressNo)'
      'values'
      '  (:PostNo, :TaraNo, :Kol, :AddressNo)')
    DeleteSQL.Strings = (
      'delete from LimitDolgTara'
      'where'
      '  PostNo = :OLD_PostNo and'
      '  TaraNo = :OLD_TaraNo and'
      '  AddressNo = :OLD_AddressNo')
    Left = 240
    Top = 184
  end
end
