object fmDolgSaldo: TfmDolgSaldo
  Left = 0
  Top = 83
  Width = 637
  Height = 376
  Caption = #1044#1086#1083#1075#1080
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
    Top = 17
    Width = 629
    Height = 291
    Align = alClient
    DataSource = dsDolgSaldo
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 170
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Saldo'
        Title.Caption = #1057#1072#1083#1100#1076#1086
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaPrih'
        Title.Caption = #1058#1086#1074#1072#1088
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaPrihTara'
        Title.Caption = #1058#1072#1088#1072
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaPrihPlat'
        Title.Caption = #1044#1077#1085#1100#1075#1080
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaRash'
        Title.Caption = #1058#1086#1074#1072#1088
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaRashTara'
        Title.Caption = #1058#1072#1088#1072
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaRashPlat'
        Title.Caption = #1044#1077#1085#1100#1075#1080
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SaldoTara'
        Title.Caption = #1057#1072#1083#1100#1076#1086' '#1090#1072#1088#1072
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 308
    Width = 629
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbExit: TBitBtn
      Left = 496
      Top = 8
      Width = 75
      Height = 25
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
      Left = 408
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
  object HeaderControl1: THeaderControl
    Left = 0
    Top = 0
    Width = 629
    Height = 17
    Sections = <
      item
        ImageIndex = -1
        MaxWidth = 246
        MinWidth = 246
        Width = 246
      end
      item
        ImageIndex = -1
        MaxWidth = 183
        MinWidth = 183
        Text = #1055#1088#1080#1093#1086#1076
        Width = 183
      end
      item
        ImageIndex = -1
        MaxWidth = 183
        MinWidth = 183
        Text = #1056#1072#1089#1093#1086#1076
        Width = 183
      end>
  end
  object spDolgSaldo: TStoredProc
    OnCalcFields = spDolgSaldoCalcFields
    DatabaseName = 'Base'
    StoredProcName = 'dbo.DolgSaldo'
    Left = 360
    Top = 96
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
        Value = 0
      end>
    object spDolgSaldoPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object spDolgSaldoSummaPrih: TBCDField
      FieldName = 'SummaPrih'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spDolgSaldoSummaPrihTara: TBCDField
      FieldName = 'SummaPrihTara'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spDolgSaldoSummaRash: TBCDField
      FieldName = 'SummaRash'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spDolgSaldoSummaRashTara: TBCDField
      FieldName = 'SummaRashTara'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spDolgSaldoSummaPrihPlat: TBCDField
      FieldName = 'SummaPrihPlat'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spDolgSaldoSummaRashPlat: TBCDField
      FieldName = 'SummaRashPlat'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
    object spDolgSaldoName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object spDolgSaldoSaldo: TBCDField
      FieldKind = fkCalculated
      FieldName = 'Saldo'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
    object spDolgSaldoSaldoTara: TBCDField
      FieldKind = fkCalculated
      FieldName = 'SaldoTara'
      DisplayFormat = '0.00'
      Size = 2
      Calculated = True
    end
  end
  object dsDolgSaldo: TDataSource
    DataSet = spDolgSaldo
    Left = 360
    Top = 152
  end
end
