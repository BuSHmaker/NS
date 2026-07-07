object fmOstatokTaraRashod: TfmOstatokTaraRashod
  Left = 142
  Top = 192
  Width = 533
  Height = 417
  Caption = #1054#1089#1090#1072#1090#1086#1082' '#1090#1072#1088#1072
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 525
    Height = 283
    Align = alClient
    DataSource = dsOstatokTara
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnExit = RxDBGrid1Exit
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'TaraNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTara'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086
        Width = 81
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Price'
        Title.Caption = #1062#1077#1085#1072
        Width = 81
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 334
    Width = 525
    Height = 50
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      525
      50)
    object bbOk: TBitBtn
      Left = 159
      Top = 10
      Width = 92
      Height = 31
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
    object bbCancel: TBitBtn
      Left = 323
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 283
    Width = 525
    Height = 51
    Align = alBottom
    BevelInner = bvLowered
    BorderWidth = 2
    TabOrder = 1
    object Label1: TLabel
      Left = 108
      Top = 17
      Width = 45
      Height = 17
      Caption = #1050#1086#1083'-'#1074#1086
    end
    object Label2: TLabel
      Left = 286
      Top = 17
      Width = 35
      Height = 17
      Caption = #1062#1077#1085#1072
    end
    object ceKol: TCurrencyEdit
      Left = 158
      Top = 12
      Width = 109
      Height = 26
      AutoSize = False
      DisplayFormat = '0.###'
      TabOrder = 0
    end
    object cePrice: TCurrencyEdit
      Left = 325
      Top = 12
      Width = 109
      Height = 26
      AutoSize = False
      DisplayFormat = '0.00'
      TabOrder = 1
    end
  end
  object quOstatokTara: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select OstatokTara.TaraNo,OstatokTara.Price,OstatokTara.Kol,'
      '       Tara.NameTara, Tara.TipNDS'
      'from OstatokTara join Tara on (OstatokTara.TaraNo=Tara.TaraNo)'
      'where (OtdelNo=:OtdelNo) '
      'order by NameTara'
      ' '
      ' '
      ' ')
    Macros = <>
    Left = 264
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'OtdelNo'
        ParamType = ptInput
        Value = '1'
      end>
    object quOstatokTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.OstatokTara.TaraNo'
    end
    object quOstatokTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.OstatokTara.Price'
      Precision = 18
      Size = 6
    end
    object quOstatokTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.OstatokTara.Kol'
      Precision = 18
      Size = 3
    end
    object quOstatokTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quOstatokTaraTipNDS: TSmallintField
      FieldName = 'TipNDS'
      Origin = 'BASE.Tara.TipNDS'
    end
  end
  object dsOstatokTara: TDataSource
    DataSet = quOstatokTara
    Left = 264
    Top = 160
  end
end
