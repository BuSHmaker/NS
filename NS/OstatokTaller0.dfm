object fmOstatokTaller: TfmOstatokTaller
  Left = 80
  Top = 37
  Width = 671
  Height = 487
  Caption = 'Сводные остатки'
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
    Width = 663
    Height = 419
    Align = alClient
    DataSource = dsOstatokTaller
    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    Columns = <
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = 'Производитель'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = 'Наименование'
        Width = 230
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OstNS'
        Title.Caption = 'Кол-во НС'
        Width = 89
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'OstTaller'
        Title.Caption = 'Кол-во Магазин'
        Width = 89
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolSaleTaller'
        Title.Caption = 'Продано Магазин'
        Width = 89
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 419
    Width = 663
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 536
      Top = 8
      Width = 75
      Height = 25
      Cancel = True
      Caption = 'Выход'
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
      Left = 392
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Печать'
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
  object dsOstatokTaller: TDataSource
    DataSet = spOstatokTaller
    Left = 152
    Top = 80
  end
  object spOstatokTaller: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.OstatokTaller'
    Left = 152
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftDateTime
        Name = '@DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateEnd'
        ParamType = ptInput
      end>
    object spOstatokTallerTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object spOstatokTallerOstNS: TBCDField
      FieldName = 'OstNS'
      Precision = 18
      Size = 3
    end
    object spOstatokTallerOstTaller: TBCDField
      FieldName = 'OstTaller'
      Precision = 18
      Size = 3
    end
    object spOstatokTallerKolSaleTaller: TBCDField
      FieldName = 'KolSaleTaller'
      Precision = 18
      Size = 3
    end
    object spOstatokTallerNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 30
    end
    object spOstatokTallerCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object spOstatokTallerPrice: TBCDField
      FieldName = 'Price'
      Precision = 18
      Size = 3
    end
    object spOstatokTallerKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
  end
end
