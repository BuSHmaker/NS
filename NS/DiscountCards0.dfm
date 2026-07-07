object fmDiscountCards: TfmDiscountCards
  Left = 166
  Top = 63
  BorderStyle = bsSingle
  Caption = 'Дисконтные карточки'
  ClientHeight = 347
  ClientWidth = 412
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
    Width = 412
    Height = 306
    Align = alClient
    DataSource = dsDiscountCards
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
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
        FieldName = 'DiscountCardNo'
        Title.Caption = '№ карточки'
        Width = 111
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DiscountCardName'
        Title.Caption = 'Владелец'
        Width = 263
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 306
    Width = 412
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 168
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = bbOkClick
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
      Left = 256
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quDiscountCards: TRxQuery
    CachedUpdates = True
    BeforePost = quDiscountCardsBeforePost
    BeforeDelete = quDiscountCardsBeforeDelete
    OnNewRecord = quDiscountCardsNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select DiscountCardNo,DiscountCardName,NameFirm,Address,DateCard' +
        ',Description,'
      '       Locked'
      'from DiscountCards'
      'order by %_order'
      ' '
      ' '
      ' ')
    UpdateObject = UpdateDiscountCards
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'DiscountCardName'
      end>
    Left = 280
    Top = 16
    object quDiscountCardsDiscountCardNo: TStringField
      FieldName = 'DiscountCardNo'
      Origin = 'BASE.DiscountCards.DiscountCardNo'
      EditMask = '!00000;1;_'
      FixedChar = True
    end
    object quDiscountCardsDiscountCardName: TStringField
      FieldName = 'DiscountCardName'
      Origin = 'BASE.DiscountCards.DiscountCardName'
      FixedChar = True
      Size = 50
    end
    object quDiscountCardsNameFirm: TStringField
      FieldName = 'NameFirm'
      Origin = 'BASE.DiscountCards.NameFirm'
      FixedChar = True
      Size = 50
    end
    object quDiscountCardsAddress: TStringField
      FieldName = 'Address'
      Origin = 'BASE.DiscountCards.Address'
      FixedChar = True
      Size = 50
    end
    object quDiscountCardsDateCard: TDateTimeField
      FieldName = 'DateCard'
      Origin = 'BASE.DiscountCards.DateCard'
      EditMask = '!99/99/0099;1;_'
    end
    object quDiscountCardsDescription: TStringField
      FieldName = 'Description'
      Origin = 'BASE.DiscountCards.Description'
      FixedChar = True
      Size = 200
    end
    object quDiscountCardsLocked: TBooleanField
      FieldName = 'Locked'
      Origin = 'BASE.DiscountCards.Locked'
    end
  end
  object dsDiscountCards: TDataSource
    DataSet = quDiscountCards
    Left = 280
    Top = 64
  end
  object UpdateDiscountCards: TUpdateSQL
    ModifySQL.Strings = (
      'update DiscountCards'
      'set'
      '  DiscountCardNo = :DiscountCardNo,'
      '  DiscountCardName = :DiscountCardName,'
      '  NameFirm = :NameFirm,'
      '  Address = :Address,'
      '  DateCard = :DateCard,'
      '  Description = :Description,'
      '  Locked = :Locked'
      'where'
      '  DiscountCardNo = :OLD_DiscountCardNo')
    InsertSQL.Strings = (
      'insert into DiscountCards'
      
        '  (DiscountCardNo, DiscountCardName, NameFirm, Address, DateCard' +
        ', Description, '
      '   Locked)'
      'values'
      
        '  (:DiscountCardNo, :DiscountCardName, :NameFirm, :Address, :Dat' +
        'eCard, '
      '   :Description, :Locked)')
    DeleteSQL.Strings = (
      'delete from DiscountCards'
      'where'
      '  DiscountCardNo = :OLD_DiscountCardNo')
    Left = 280
    Top = 120
  end
end
