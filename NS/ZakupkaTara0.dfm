object fmZakupkaTara: TfmZakupkaTara
  Left = 13
  Top = 30
  Width = 630
  Height = 375
  Caption = 'Закупка тары'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 622
    Height = 65
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 5
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 88
      Top = 8
      Width = 26
      Height = 13
      Caption = 'Дата'
    end
    object Label2: TLabel
      Left = 168
      Top = 8
      Width = 43
      Height = 13
      Caption = 'Партнер'
    end
    object Label3: TLabel
      Left = 504
      Top = 8
      Width = 34
      Height = 13
      Caption = 'Сумма'
    end
    object Label4: TLabel
      Left = 16
      Top = 8
      Width = 11
      Height = 13
      Caption = '№'
    end
    object Label5: TLabel
      Left = 384
      Top = 8
      Width = 72
      Height = 13
      Caption = 'Тарный склад'
    end
    object deDateNakl: TDBEdit
      Left = 88
      Top = 24
      Width = 65
      Height = 21
      DataField = 'DateNakl'
      DataSource = dsNaklZakTara
      TabOrder = 1
    end
    object lcPost: TDBLookupComboBox
      Left = 168
      Top = 24
      Width = 209
      Height = 21
      DataField = 'Name'
      DataSource = dsNaklZakTara
      TabOrder = 2
    end
    object deSumma: TDBEdit
      Left = 504
      Top = 24
      Width = 97
      Height = 21
      TabStop = False
      DataField = 'Summa'
      DataSource = dsNaklZakTara
      ReadOnly = True
      TabOrder = 4
    end
    object deNom: TDBEdit
      Left = 16
      Top = 24
      Width = 57
      Height = 21
      DataField = 'Nom'
      DataSource = dsNaklZakTara
      TabOrder = 0
    end
    object cbOtdelNo: TRxDBComboBox
      Left = 384
      Top = 24
      Width = 113
      Height = 21
      Style = csDropDownList
      DataField = 'OtdelNo'
      DataSource = dsNaklZakTara
      EnableValues = True
      ItemHeight = 13
      Items.Strings = (
        '№1'
        '№2')
      TabOrder = 3
      Values.Strings = (
        '1'
        '2')
      OnEnter = cbOtdelNoEnter
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 65
    Width = 622
    Height = 211
    Align = alClient
    DataSource = dsZakTara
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
        FieldName = 'PrihNo'
        Title.Caption = '№'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTara'
        Title.Caption = 'Наименование'
        Width = 296
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = 'Кол-во'
        Width = 101
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        Title.Caption = 'Цена'
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 307
    Width = 622
    Height = 41
    Align = alBottom
    TabOrder = 2
    object bbOK: TBitBtn
      Left = 320
      Top = 8
      Width = 75
      Height = 25
      Caption = 'ОК'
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
    object bbcancel: TBitBtn
      Left = 424
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 276
    Width = 622
    Height = 31
    Align = alBottom
    TabOrder = 3
    object bbPrihodDel: TBitBtn
      Left = 73
      Top = 4
      Width = 80
      Height = 25
      Caption = 'Удалить'
      TabOrder = 0
      OnClick = bbPrihodDelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333FF33333333333330003333333333333777333333333333
        300033FFFFFF3333377739999993333333333777777F3333333F399999933333
        3300377777733333337733333333333333003333333333333377333333333333
        3333333333333333333F333333333333330033333F33333333773333C3333333
        330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
        333333377F33333333FF3333C333333330003333733333333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object bbPrihodInsert: TBitBtn
      Left = 385
      Top = 4
      Width = 80
      Height = 25
      Caption = 'Добавить'
      TabOrder = 1
      OnClick = bbPrihodInsertClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object quNom: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Max(cast (Nom as integer)) Nom'
      'from NaklZakTara'
      'where (PostNo=:PostNo)'
      ' ')
    Left = 248
    Top = 120
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end>
    object quNomNom: TIntegerField
      FieldName = 'Nom'
    end
  end
  object quNaklZakTara: TQuery
    CachedUpdates = True
    BeforePost = quNaklZakTaraBeforePost
    OnNewRecord = quNaklZakTaraNewRecord
    AutoRefresh = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklZakTara.NaklNo,NaklZakTara.PostNo,NaklZakTara.Nom,'
      
        '       NaklZakTara.DateNakl,NaklZakTara.Summa,NaklZakTara.OtdelN' +
        'o,'
      '       NaklZakTara.Locked'
      'from NaklZakTara'
      'where 0=1'
      ' '
      ' ')
    UpdateObject = UpdateNaklZakTara
    Left = 48
    Top = 120
    object quNaklZakTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklZakTara.NaklNo'
    end
    object quNaklZakTaraPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklZakTara.PostNo'
    end
    object quNaklZakTaraNom: TStringField
      FieldName = 'Nom'
      Origin = 'BASE.NaklZakTara.Nom'
      FixedChar = True
      Size = 10
    end
    object quNaklZakTaraDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklZakTara.DateNakl'
      EditMask = '!99/99/0099;1;_'
    end
    object quNaklZakTaraSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklZakTara.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklZakTaraName: TStringField
      FieldKind = fkLookup
      FieldName = 'Name'
      LookupDataSet = quPost
      LookupKeyFields = 'PostNo'
      LookupResultField = 'Name'
      KeyFields = 'PostNo'
      Size = 30
      Lookup = True
    end
    object quNaklZakTaraOtdelNo: TSmallintField
      FieldName = 'OtdelNo'
      Origin = 'BASE.NaklZakTara.OtdelNo'
    end
    object quNaklZakTaraLocked: TBooleanField
      FieldName = 'Locked'
      Origin = 'BASE.NaklZakTara.Locked'
    end
  end
  object quPost: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select PostNo,Name,SotrudNo'
      'from Post'
      'order by Name')
    Left = 116
    Top = 121
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Post.PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPostSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.Post.SotrudNo'
    end
  end
  object dsNaklZakTara: TDataSource
    DataSet = quNaklZakTara
    Left = 48
    Top = 168
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 176
    Top = 112
  end
  object UpdateNaklZakTara: TUpdateSQL
    ModifySQL.Strings = (
      'update NaklZakTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  PostNo = :PostNo,'
      '  Nom = :Nom,'
      '  DateNakl = :DateNakl,'
      '  Summa = :Summa,'
      '  OtdelNo = :OtdelNo,'
      '  Locked = :Locked'
      'where'
      '  NaklNo = :OLD_NaklNo')
    InsertSQL.Strings = (
      'insert into NaklZakTara'
      '  (NaklNo, PostNo, Nom, DateNakl, Summa, OtdelNo, Locked)'
      'values'
      '  (:NaklNo, :PostNo, :Nom, :DateNakl, :Summa, :OtdelNo, :Locked)')
    DeleteSQL.Strings = (
      'delete from NaklZakTara'
      'where'
      '  NaklNo = :OLD_NaklNo')
    Left = 48
    Top = 224
  end
  object quZakTara: TQuery
    CachedUpdates = True
    BeforePost = quZakTaraBeforePost
    AfterPost = quZakTaraAfterPost
    BeforeDelete = quZakTaraBeforeDelete
    AfterDelete = quZakTaraAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      'select ZakTara.NaklNo,ZakTara.PrihNo,ZakTara.TaraNo,ZakTara.Kol,'
      '       ZakTara.Price,Tara.NameTara'
      'from ZakTara join Tara on (Tara.TaraNo=ZakTara.TaraNo)'
      'where (NaklNo=:NaklNo)'
      ' ')
    UpdateObject = UpdateZakTara
    Left = 320
    Top = 112
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quZakTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quZakTaraPrihNo: TSmallintField
      FieldName = 'PrihNo'
    end
    object quZakTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
    end
    object quZakTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.ZakTara.Kol'
      Precision = 18
      Size = 3
    end
    object quZakTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.ZakTara.Price'
      Precision = 18
      Size = 6
    end
    object quZakTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
  end
  object dsZakTara: TDataSource
    DataSet = quZakTara
    Left = 320
    Top = 160
  end
  object UpdateZakTara: TUpdateSQL
    ModifySQL.Strings = (
      'update ZakTara'
      'set'
      '  NaklNo = :NaklNo,'
      '  PrihNo = :PrihNo,'
      '  TaraNo = :TaraNo,'
      '  Kol = :Kol,'
      '  Price = :Price'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    InsertSQL.Strings = (
      'insert into ZakTara'
      '  (NaklNo, PrihNo, TaraNo, Kol, Price)'
      'values'
      '  (:NaklNo, :PrihNo, :TaraNo, :Kol, :Price)')
    DeleteSQL.Strings = (
      'delete from ZakTara'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  PrihNo = :OLD_PrihNo')
    Left = 320
    Top = 216
  end
end
