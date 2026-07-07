object fmDiscountGroupMonth: TfmDiscountGroupMonth
  Left = 277
  Top = 185
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Группа скидок'
  ClientHeight = 221
  ClientWidth = 379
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
  object Label2: TLabel
    Left = 8
    Top = 0
    Width = 89
    Height = 13
    Caption = 'Название группы'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object deDiscountGroupName: TDBEdit
    Left = 8
    Top = 16
    Width = 265
    Height = 21
    DataField = 'DiscountGroupName'
    DataSource = fmDiscountGroup.dsDiscountGroup
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object bbOk: TBitBtn
    Left = 288
    Top = 16
    Width = 73
    Height = 25
    Caption = 'OK'
    Default = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ModalResult = 1
    ParentFont = False
    TabOrder = 1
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
    Left = 288
    Top = 48
    Width = 73
    Height = 25
    Cancel = True
    Caption = 'Отмена'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnClick = bbCancelClick
    Glyph.Data = {
      DE010000424DDE01000000000000760000002800000024000000120000000100
      0400000000006801000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333000033338833333333333333333F333333333333
      0000333911833333983333333388F333333F3333000033391118333911833333
      38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
      911118111118333338F3338F833338F3000033333911111111833333338F3338
      3333F8330000333333911111183333333338F333333F83330000333333311111
      8333333333338F3333383333000033333339111183333333333338F333833333
      00003333339111118333333333333833338F3333000033333911181118333333
      33338333338F333300003333911183911183333333383338F338F33300003333
      9118333911183333338F33838F338F33000033333913333391113333338FF833
      38F338F300003333333333333919333333388333338FFF830000333333333333
      3333333333333333333888330000333333333333333333333333333333333333
      0000}
    NumGlyphs = 2
  end
  object RxDBGrid1: TRxDBGrid
    Left = 8
    Top = 48
    Width = 265
    Height = 161
    DataSource = dsDiscountGroupSum
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = 'Сумма'
        Width = 123
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DiscountPercent'
        Title.Caption = 'Процент'
        Width = 107
        Visible = True
      end>
  end
  object quDiscountGroupSum: TRxQuery
    CachedUpdates = True
    BeforePost = quDiscountGroupSumBeforePost
    BeforeDelete = quDiscountGroupSumBeforeDelete
    OnNewRecord = quDiscountGroupSumNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'Select DiscountForCardSD.DateBegin, DiscountForCardSD.DiscountGr' +
        'oupNo, DiscountForCardSD.ItemNo, '
      'DiscountForCardSD.Summa, DiscountForCardSD.DiscountPercent'
      'from DiscountForCardSD'
      'where DateBegin = :DateBegin and'
      '          DiscountGroupNo = :DiscountGroupNo'
      'order by ItemNo')
    UpdateObject = UpdateDiscountGroupSum
    Macros = <>
    Left = 136
    Top = 72
    ParamData = <
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'DiscountGroupNo'
        ParamType = ptInput
      end>
    object quDiscountGroupSumDateBegin: TDateTimeField
      FieldName = 'DateBegin'
      Origin = 'BASE.DiscountForCardSD.DateBegin'
    end
    object quDiscountGroupSumDiscountGroupNo: TSmallintField
      FieldName = 'DiscountGroupNo'
      Origin = 'BASE.DiscountForCardSD.DiscountGroupNo'
    end
    object quDiscountGroupSumItemNo: TSmallintField
      FieldName = 'ItemNo'
      Origin = 'BASE.DiscountForCardSD.ItemNo'
    end
    object quDiscountGroupSumSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.DiscountForCardSD.Summa'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quDiscountGroupSumDiscountPercent: TBCDField
      FieldName = 'DiscountPercent'
      Origin = 'BASE.DiscountForCardSD.DiscountPercent'
      DisplayFormat = '0.00'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsDiscountGroupSum: TDataSource
    DataSet = quDiscountGroupSum
    Left = 72
    Top = 128
  end
  object UpdateDiscountGroupSum: TUpdateSQL
    ModifySQL.Strings = (
      'update DiscountForCardSD'
      'set'
      '  DateBegin = :DateBegin,'
      '  DiscountGroupNo = :DiscountGroupNo,'
      '  ItemNo = :ItemNo,'
      '  Summa = :Summa,'
      '  DiscountPercent = :DiscountPercent'
      'where'
      '  DateBegin = :OLD_DateBegin and'
      '  DiscountGroupNo = :OLD_DiscountGroupNo and'
      '  ItemNo = :OLD_ItemNo ')
    InsertSQL.Strings = (
      'insert into DiscountForCardSD'
      '  (DateBegin, DiscountGroupNo, ItemNo, Summa, DiscountPercent)'
      'values'
      
        '  (:DateBegin, :DiscountGroupNo, :ItemNo, :Summa, :DiscountPerce' +
        'nt)')
    DeleteSQL.Strings = (
      'delete from DiscountForCardSD'
      'where'
      '  DateBegin = :OLD_DateBegin and'
      '  DiscountGroupNo = :OLD_DiscountGroupNo and'
      '  ItemNo = :OLD_ItemNo'
      '')
    Left = 200
    Top = 120
  end
end
