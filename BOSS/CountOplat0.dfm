object fmCountOplat: TfmCountOplat
  Left = 166
  Top = 25
  Width = 415
  Height = 488
  ActiveControl = RxDBGrid1
  Caption = 'Расчет оплат'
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
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 57
    Width = 407
    Height = 295
    Align = alClient
    DataSource = dsNaklR
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    FooterRowCount = 1
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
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
        Footer.Value = 'Итого:'
        Footer.ValueType = fvtStaticText
        Footers = <>
        Title.Caption = '№'
        Width = 50
      end
      item
        EditButtons = <>
        FieldName = 'DateNakl'
        Footers = <>
        Title.Caption = 'Дата'
        Width = 63
      end
      item
        EditButtons = <>
        FieldName = 'SummaIn'
        Footers = <>
        Title.Caption = 'Сумма'
        Width = 83
      end
      item
        EditButtons = <>
        FieldName = 'SummaKOplat'
        Footer.FieldName = 'SummaKOplat'
        Footer.ValueType = fvtSum
        Footers = <>
        Title.Caption = 'К оплате'
      end
      item
        EditButtons = <>
        FieldName = 'PointName'
        Footers = <>
        Title.Caption = ' '
        Width = 101
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 420
    Width = 407
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbExit: TBitBtn
      Left = 280
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 407
    Height = 57
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object Label1: TLabel
      Left = 8
      Top = 24
      Width = 95
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Отсрочка :'
    end
    object Label2: TLabel
      Left = 8
      Top = 40
      Width = 95
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Товарный кредит :'
    end
    object Label3: TLabel
      Left = 8
      Top = 0
      Width = 393
      Height = 16
      Alignment = taCenter
      AutoSize = False
      Caption = 'Label3'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 112
      Top = 24
      Width = 32
      Height = 13
      Caption = 'Label4'
    end
    object Label5: TLabel
      Left = 112
      Top = 40
      Width = 32
      Height = 13
      Caption = 'Label5'
    end
  end
  object RxDBGrid2: TRxDBGrid
    Left = 0
    Top = 352
    Width = 407
    Height = 68
    Align = alBottom
    Color = clBtnFace
    DataSource = dsFooter
    Options = [dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PointName'
        Width = 269
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaKOplat'
        Width = 101
        Visible = True
      end>
  end
  object quNaklP: TQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklP.Nom,NaklP.SummaIn,NaklP.SummaDolg SummaDolg,NaklP.D' +
        'ateNakl,'
      '       CONVERT(Decimal(10,2),0) SummaKOplat,Points.PointName'
      'from NaklP,PostGroup Post,Points'
      'where NaklP.OKPO=:OKPO and'
      '      Post.OKPO=NaklP.OKPO and'
      
        '      NaklP.NaklNo in (select top 100 NaklNo from NaklP where OK' +
        'PO=:OKPO order by DateNakl desc) and'
      '      NaklP.PointNo=Points.PointNo'
      'order by DateNakl'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL1
    Left = 88
    Top = 120
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'OKPO'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'OKPO'
        ParamType = ptUnknown
      end>
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklPSummaIn: TBCDField
      FieldName = 'SummaIn'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklPSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      DisplayFormat = '#,##0.00'
      Precision = 10
      Size = 2
    end
    object quNaklPPointName: TStringField
      FieldName = 'PointName'
      FixedChar = True
      Size = 50
    end
  end
  object dsNaklR: TDataSource
    DataSet = quNaklP
    Left = 88
    Top = 168
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 160
    Top = 96
  end
  object UpdateSQL1: TUpdateSQL
    Left = 88
    Top = 216
  end
  object spGetSaldoPost: TStoredProc
    DatabaseName = 'Base'
    StoredProcName = 'dbo.GetSaldoPost'
    Left = 200
    Top = 184
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Result'
        ParamType = ptResult
      end
      item
        DataType = ftString
        Name = '@OKPO'
        ParamType = ptInput
      end
      item
        DataType = ftDateTime
        Name = '@DateSaldo'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Points'
        ParamType = ptInput
      end
      item
        DataType = ftString
        Name = '@Buhs'
        ParamType = ptInput
      end>
    object spGetSaldoPostSumma: TBCDField
      FieldName = 'Summa'
      Precision = 18
      Size = 2
    end
  end
  object quSummaDo: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(SummaIn) Summa'
      'from NaklP'
      'where DateNakl>:DateToPlat and'
      '      OKPO=:OKPO '
      ' '
      ' '
      ' ')
    Left = 240
    Top = 88
    ParamData = <
      item
        DataType = ftDateTime
        Name = 'DateToPlat'
        ParamType = ptInput
        Value = '01.01.2003'
      end
      item
        DataType = ftUnknown
        Name = 'OKPO'
        ParamType = ptUnknown
      end>
    object quSummaDoSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.NaklP.SummaDolg'
      Precision = 32
      Size = 2
    end
  end
  object mdFooter: TRxMemoryData
    FieldDefs = <>
    Left = 152
    Top = 368
    object mdFooterPointName: TStringField
      FieldName = 'PointName'
    end
    object mdFooterSummaKOplat: TBCDField
      FieldName = 'SummaKOplat'
      DisplayFormat = '#,##0.00'
      Size = 2
    end
  end
  object dsFooter: TDataSource
    DataSet = mdFooter
    Left = 224
    Top = 368
  end
end
