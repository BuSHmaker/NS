object fmSelectVidTov: TfmSelectVidTov
  Left = 181
  Top = 67
  ActiveControl = RxDBGrid1
  BorderStyle = bsSingle
  Caption = 'Выбор видов товара'
  ClientHeight = 298
  ClientWidth = 327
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
  object Panel1: TPanel
    Left = 0
    Top = 257
    Width = 327
    Height = 41
    Align = alBottom
    TabOrder = 0
    object bbOk: TBitBtn
      Left = 104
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
      Left = 192
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 327
    Height = 257
    Align = alClient
    DataSource = dsVidTov
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'VidNo'
        Title.Caption = 'Код'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VidName'
        Title.Caption = 'Наименование'
        Width = 188
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OrderColn'
        Title.Caption = 'Прайс'
        Width = 35
        Visible = True
      end>
  end
  object quVidTov: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select VidNo,VidName,OrderColn'
      'from VidTov'
      'where PrintToPrice=1'
      'order by %_order'
      ' '
      ' ')
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'VidName'
      end>
    Left = 104
    Top = 56
    object quVidTovVidNo: TSmallintField
      FieldName = 'VidNo'
      Origin = 'BASE.VidTov.VidNo'
    end
    object quVidTovVidName: TStringField
      FieldName = 'VidName'
      Origin = 'BASE.VidTov.VidName'
      FixedChar = True
      Size = 30
    end
    object quVidTovOrderColn: TSmallintField
      FieldName = 'OrderColn'
      Origin = 'BASE.VidTov.OrderColn'
    end
  end
  object dsVidTov: TDataSource
    DataSet = quVidTov
    Left = 104
    Top = 104
  end
end
