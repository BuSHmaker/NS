object fmOborot: TfmOborot
  Left = 15
  Top = 33
  Width = 621
  Height = 394
  Caption = 'Сальдовка'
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
    Width = 613
    Height = 326
    Align = alClient
    DataSource = dsTMP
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
        ReadOnly = True
        Title.Caption = 'Партнер'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SaldoIn'
        ReadOnly = True
        Title.Caption = 'Вх. сальдо'
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaPrih'
        ReadOnly = True
        Title.Caption = 'Приход товар'
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaRas'
        ReadOnly = True
        Title.Caption = 'Расход товар'
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaPrihPlat'
        ReadOnly = True
        Title.Caption = 'Приход денег'
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaRasPlat'
        ReadOnly = True
        Title.Caption = 'Расход денег'
        Width = 65
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SaldoOut'
        Title.Caption = 'Исх. сальдо'
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 326
    Width = 613
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 456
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
  end
  object quWork: TQuery
    Left = 72
    Top = 32
  end
  object quTMP: TRxQuery
    CachedUpdates = True
    SQL.Strings = (
      
        'select Tmp.PostNo,Sum(Tmp.SaldoIn) SaldoIn,Sum(Tmp.SummaPrih) Su' +
        'mmaPrih,'
      
        '       Sum(Tmp.SummaRas) SummaRas,Sum(Tmp.SummaRasPlat) SummaRas' +
        'Plat,'
      '       Sum(Tmp.SummaPrihPlat) SummaPrihPlat,Sum(Tmp.SaldoIn-'
      '                                                Tmp.SummaPrih+'
      '                                                Tmp.SummaRas-'
      
        '                                                Tmp.SummaPrihPla' +
        't+'
      
        '                                                Tmp.SummaRasPlat' +
        ') SaldoOut,'
      '       Post.Name'
      'from %NameTmpTable Tmp join Post on (Post.PostNo=Tmp.PostNo)'
      'group by Tmp.PostNo,Name'
      'order by Name'
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateSQL1
    Macros = <
      item
        DataType = ftString
        Name = 'NameTmpTable'
        ParamType = ptInput
        Value = #39'd:\SaldoTmp'#39
      end>
    Left = 176
    Top = 32
    object quTMPPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quTMPSaldoIn: TFloatField
      FieldName = 'SaldoIn'
      DisplayFormat = '#,##0.00'
    end
    object quTMPSummaPrih: TFloatField
      FieldName = 'SummaPrih'
      DisplayFormat = '#,##0.00'
    end
    object quTMPSummaRas: TFloatField
      FieldName = 'SummaRas'
      DisplayFormat = '#,##0.00'
    end
    object quTMPSummaRasPlat: TFloatField
      FieldName = 'SummaRasPlat'
      DisplayFormat = '#,##0.00'
    end
    object quTMPSummaPrihPlat: TFloatField
      FieldName = 'SummaPrihPlat'
      DisplayFormat = '#,##0.00'
    end
    object quTMPSaldoOut: TFloatField
      FieldName = 'SaldoOut'
      DisplayFormat = '#,##0.00'
    end
    object quTMPName: TStringField
      FieldName = 'Name'
      Size = 30
    end
  end
  object dsTMP: TDataSource
    DataSet = quTMP
    Left = 176
    Top = 96
  end
  object UpdateSQL1: TUpdateSQL
    Left = 176
    Top = 160
  end
end
