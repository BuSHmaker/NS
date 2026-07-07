object fmSvodOrderTovar: TfmSvodOrderTovar
  Left = 34
  Top = 31
  Width = 621
  Height = 401
  Caption = #1056#1072#1089#1093#1086#1076#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 25
    Width = 613
    Height = 305
    Align = alClient
    DataSource = dsOrderD
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    SumList.Active = True
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        EditButtons = <>
        FieldName = 'Nom'
        Footers = <>
        ReadOnly = True
        Title.Caption = #8470
      end
      item
        EditButtons = <>
        FieldName = 'CategorName'
        Footers = <>
        Title.Caption = #1050#1072#1090#1077#1075#1086#1088
        Width = 49
      end
      item
        EditButtons = <>
        FieldName = 'Name'
        Footers = <>
        ReadOnly = True
        Title.Caption = #1055#1086#1083#1091#1095#1072#1090#1077#1083#1100
        Width = 218
      end
      item
        EditButtons = <>
        FieldName = 'Kol'
        Footer.ValueType = fvtSum
        Footers = <>
        ReadOnly = True
        Title.Caption = #1047#1072#1082#1072#1079
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'KolToNakl'
        Footer.FieldName = 'KolToNakl'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1042' '#1085#1072#1082#1083
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'KolB'
        Footer.FieldName = 'KolB'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1047#1072#1082#1072#1079' 2'
        Width = 60
      end
      item
        EditButtons = <>
        FieldName = 'KolToNaklB'
        Footer.FieldName = 'KolToNaklB'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = #1042' '#1085#1072#1082#1083' 2'
        Width = 60
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 330
    Width = 613
    Height = 44
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      613
      44)
    object BitBtn1: TBitBtn
      Left = 514
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 613
    Height = 25
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 48
      Height = 16
      Caption = 'Label1'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object quOrderD: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select OrderM.NaklNo,OrderD.RasNo,OrderM.Nom,OrderD.KolToNakl,Or' +
        'derD.Kol,Post.Name,'
      '       CategorPost.CategorName,OrderD.KolB,OrderD.KolToNaklB'
      
        'from OrderM,OrderD,Post left outer join CategorPost on Post.Cate' +
        'gorNo=CategorPost.CategorNo'
      'where OrderM.DateNakl=:DateNakl   and'
      '      OrderM.PostNo=Post.PostNo   and'
      '      OrderM.NaklNo=OrderD.NaklNo and'
      '      OrderD.TovarNo=:TovarNo     and'
      '      OrderM.Closed=0'
      'order by CategorPost.CategorName,OrderM.Nom'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateOrderD
    Left = 112
    Top = 80
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TovarNo'
        ParamType = ptInput
      end>
    object quOrderDNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.OrderM.NaklNo'
    end
    object quOrderDRasNo: TSmallintField
      FieldName = 'RasNo'
      Origin = 'BASE.OrderD.RasNo'
    end
    object quOrderDNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.OrderM.Nom'
      FixedChar = True
      Size = 10
    end
    object quOrderDKolToNakl: TBCDField
      FieldName = 'KolToNakl'
      Origin = 'BASE.OrderD.KolToNakl'
      Precision = 18
      Size = 3
    end
    object quOrderDKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.OrderD.Kol'
      Precision = 18
      Size = 3
    end
    object quOrderDName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quOrderDCategorName: TStringField
      FieldName = 'CategorName'
      Origin = 'BASE.CategorPost.CategorName'
      FixedChar = True
      Size = 50
    end
    object quOrderDKolB: TBCDField
      FieldName = 'KolB'
      Origin = 'BASE.OrderD.KolB'
      Precision = 18
      Size = 3
    end
    object quOrderDKolToNaklB: TBCDField
      FieldName = 'KolToNaklB'
      Origin = 'BASE.OrderD.KolToNaklB'
      Precision = 18
      Size = 3
    end
  end
  object dsOrderD: TDataSource
    DataSet = quOrderD
    Left = 112
    Top = 144
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 208
    Top = 80
  end
  object UpdateOrderD: TUpdateSQL
    ModifySQL.Strings = (
      'update OrderD'
      'set'
      '  KolToNakl = :KolToNakl,'
      '  KolToNaklB = :KolToNaklB'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    InsertSQL.Strings = (
      'insert into OrderD'
      '  (KolToNakl, KolToNaklB)'
      'values'
      '  (:KolToNakl, :KolToNaklB)')
    DeleteSQL.Strings = (
      'delete from OrderD'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    Left = 112
    Top = 200
  end
end
