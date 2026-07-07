object fmEditItogDiscountCard: TfmEditItogDiscountCard
  Left = 205
  Top = 103
  Width = 526
  Height = 375
  ActiveControl = RxDBGrid1
  Caption = 'Движение по карточке'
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
    Width = 518
    Height = 307
    Align = alClient
    DataSource = dsEditItogDiscountCard
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = 'Код'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = '№'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = 'Дата'
        Width = 71
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = 'Получатель'
        Width = 203
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = 'Сумма'
        Width = 73
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 307
    Width = 518
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbExit: TBitBtn
      Left = 392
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
  end
  object spEditItogDiscountCard: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.EditItogDiscountCard'
    Left = 120
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end
      item
        DataType = ftString
        Name = '@DiscountCardNo'
        ParamType = ptInput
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
    object spEditItogDiscountCardNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object spEditItogDiscountCardNom: TIntegerField
      FieldName = 'Nom'
    end
    object spEditItogDiscountCardDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object spEditItogDiscountCardSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object spEditItogDiscountCardName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spEditItogDiscountCardPointNo: TSmallintField
      FieldName = 'PointNo'
    end
  end
  object dsEditItogDiscountCard: TDataSource
    DataSet = spEditItogDiscountCard
    Left = 120
    Top = 216
  end
end
