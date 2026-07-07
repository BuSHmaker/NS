object fmCorrectPostNo: TfmCorrectPostNo
  Left = 190
  Top = 147
  Width = 547
  Height = 342
  Caption = 'Корректировка покупателя в накладной'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 521
    Height = 201
    Caption = 'Накладная'
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 22
      Width = 34
      Height = 13
      Caption = 'Номер'
    end
    object Label2: TLabel
      Left = 169
      Top = 23
      Width = 26
      Height = 13
      Caption = 'Дата'
    end
    object edNum: TEdit
      Left = 56
      Top = 20
      Width = 107
      Height = 21
      TabOrder = 0
    end
    object dtpDateNakl: TDateTimePicker
      Left = 206
      Top = 19
      Width = 122
      Height = 21
      CalAlignment = dtaLeft
      Date = 38282
      Time = 38282
      DateFormat = dfShort
      DateMode = dmComboBox
      Kind = dtkDate
      ParseInput = False
      TabOrder = 1
    end
    object DBGridEh1: TDBGridEh
      Left = 8
      Top = 64
      Width = 505
      Height = 129
      DataSource = dsNakl
      Flat = True
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -11
      FooterFont.Name = 'MS Sans Serif'
      FooterFont.Style = []
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      UseMultiTitle = True
      Columns = <
        item
          EditButtons = <>
          FieldName = 'NaklNo'
          Footer.FieldName = 'NaklNo'
          Footers = <>
          Title.Caption = 'Код'
        end
        item
          EditButtons = <>
          FieldName = 'Nom'
          Footer.FieldName = 'Nom'
          Footers = <>
          Title.Caption = '№'
        end
        item
          EditButtons = <>
          FieldName = 'DateNakl'
          Footer.FieldName = 'DateNakl'
          Footers = <>
          Title.Caption = 'Дата'
          Width = 83
        end
        item
          EditButtons = <>
          FieldName = 'Name'
          Footer.FieldName = 'Name'
          Footers = <>
          Title.Caption = 'Покупатель'
          Width = 172
        end
        item
          EditButtons = <>
          FieldName = 'Summa'
          Footer.FieldName = 'Summa'
          Footers = <>
          Title.Caption = 'Сумма'
          Width = 90
        end>
    end
    object BitBtn1: TBitBtn
      Left = 384
      Top = 16
      Width = 97
      Height = 25
      Caption = '&Показать'
      TabOrder = 3
      OnClick = BitBtn1Click
      Glyph.Data = {
        F2010000424DF201000000000000760000002800000024000000130000000100
        0400000000007C01000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333334433333
        3333333333388F3333333333000033334224333333333333338338F333333333
        0000333422224333333333333833338F33333333000033422222243333333333
        83333338F3333333000034222A22224333333338F33F33338F33333300003222
        A2A2224333333338F383F3338F33333300003A2A222A222433333338F8333F33
        38F33333000034A22222A22243333338833333F3338F333300004222A2222A22
        2433338F338F333F3338F3330000222A3A2224A22243338F3838F338F3338F33
        0000A2A333A2224A2224338F83338F338F3338F300003A33333A2224A2224338
        333338F338F3338F000033333333A2224A2243333333338F338F338F00003333
        33333A2224A2233333333338F338F83300003333333333A2224A333333333333
        8F338F33000033333333333A222433333333333338F338F30000333333333333
        A224333333333333338F38F300003333333333333A223333333333333338F8F3
        000033333333333333A3333333333333333383330000}
      NumGlyphs = 2
    end
  end
  object GroupBox2: TGroupBox
    Left = 8
    Top = 216
    Width = 521
    Height = 89
    Caption = 'Новый покупатель'
    TabOrder = 1
    object Label3: TLabel
      Left = 25
      Top = 50
      Width = 60
      Height = 13
      Caption = 'Покупатель'
    end
    object Label4: TLabel
      Left = 24
      Top = 24
      Width = 151
      Height = 13
      Caption = 'Код для уточнения накладной'
    end
    object edPost: TEdit
      Left = 104
      Top = 48
      Width = 281
      Height = 21
      TabOrder = 0
      OnEnter = edPostEnter
    end
    object BitBtn2: TBitBtn
      Left = 392
      Top = 45
      Width = 107
      Height = 25
      Caption = '&Изменить'
      TabOrder = 1
      OnClick = BitBtn2Click
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333444444
        33333333333F8888883F33330000324334222222443333388F3833333388F333
        000032244222222222433338F8833FFFFF338F3300003222222AAAAA22243338
        F333F88888F338F30000322222A33333A2224338F33F8333338F338F00003222
        223333333A224338F33833333338F38F00003222222333333A444338FFFF8F33
        3338888300003AAAAAAA33333333333888888833333333330000333333333333
        333333333333333333FFFFFF000033333333333344444433FFFF333333888888
        00003A444333333A22222438888F333338F3333800003A2243333333A2222438
        F38F333333833338000033A224333334422224338338FFFFF8833338000033A2
        22444442222224338F3388888333FF380000333A2222222222AA243338FF3333
        33FF88F800003333AA222222AA33A3333388FFFFFF8833830000333333AAAAAA
        3333333333338888883333330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
    object edNaklNo: TEdit
      Left = 184
      Top = 20
      Width = 121
      Height = 21
      TabOrder = 2
    end
  end
  object dsNakl: TDataSource
    DataSet = quNakl
    Left = 144
    Top = 64
  end
  object quNakl: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklR.NaklNo,NaklR.PostNo,'
      '           NaklR.Summa,NaklR.Nom,'
      '           NaklR.DateNakl, Post.Name '
      'from NaklR,Post '
      'where Post.PostNo = NaklR.PostNo and '
      '           NaklR.Nom = :Nom and '
      '           NaklR.DateNakl = :DateNakl and'
      '           %_where')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 208
    Top = 64
    ParamData = <
      item
        DataType = ftString
        Name = 'Nom'
        ParamType = ptInput
        Value = ''
      end
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
        Value = 0d
      end>
    object quNaklNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quNaklPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklR.PostNo'
    end
    object quNaklSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklR.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quNaklDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quNaklName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object quReplace: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'update NaklR set PostNo = :PostNo '
      'from NaklR '
      'where Nom = :Nom and DateNakl = :DateNakl  and'
      '           %_where')
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end>
    Left = 360
    Top = 216
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftString
        Name = 'Nom'
        ParamType = ptInput
        Value = ''
      end
      item
        DataType = ftDate
        Name = 'DateNakl'
        ParamType = ptInput
        Value = 0d
      end>
  end
end
