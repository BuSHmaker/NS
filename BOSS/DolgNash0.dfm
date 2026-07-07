object fmDolgNash: TfmDolgNash
  Left = 148
  Top = 62
  Width = 468
  Height = 375
  ActiveControl = RxDBGrid1
  Caption = 'Кредиторы'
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
    Top = 307
    Width = 460
    Height = 41
    Align = alBottom
    TabOrder = 0
    object bbExit: TBitBtn
      Left = 328
      Top = 8
      Width = 75
      Height = 25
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
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 460
    Height = 307
    ActivePage = tsDolg
    Align = alClient
    TabOrder = 1
    OnChange = PageControl1Change
    object tsDolg: TTabSheet
      Caption = 'Долг'
      object RxDBGrid1: TRxDBGrid
        Left = 0
        Top = 0
        Width = 452
        Height = 279
        Align = alClient
        DataSource = dsDolg
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnKeyDown = RxDBGrid1KeyDown
        OnKeyPress = RxDBGrid1KeyPress
        Columns = <
          item
            Expanded = False
            FieldName = 'NamePost'
            Title.Caption = 'Поставщик'
            Width = 251
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaDolg'
            Title.Caption = 'Долг'
            Width = 89
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateNeedOplat'
            Title.Caption = 'Дата опл.'
            Width = 73
            Visible = True
          end>
      end
    end
    object tsNakl: TTabSheet
      Caption = 'Накладные'
      ImageIndex = 1
      object RxDBGrid2: TRxDBGrid
        Left = 0
        Top = 0
        Width = 452
        Height = 279
        Align = alClient
        DataSource = dsNaklP
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnKeyDown = RxDBGrid2KeyDown
        Columns = <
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
            Width = 77
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaIn'
            Title.Caption = 'Сумма'
            Width = 88
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SummaDolg'
            Title.Caption = 'Долг'
            Width = 88
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PointName'
            Title.Caption = 'Подразделение'
            Width = 92
            Visible = True
          end>
      end
    end
  end
  object quDolg: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select SUM(NaklP.SummaDolg) SummaDolg,Min(NaklP.DateNeedOplat) D' +
        'ateNeedOplat,'
      '       NaklP.PostNo,Post.NamePost'
      'from NaklP,Post'
      'where NaklP.SummaDolg>0 and'
      '      NaklP.PostNo=Post.PostNo'
      'group by Post.NamePost,NaklP.PostNo'
      'order by Post.NamePost'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    Left = 32
    Top = 64
    object quDolgSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.NaklP.SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object quDolgNamePost: TStringField
      FieldName = 'NamePost'
      Origin = 'BASE.Post.NamePost'
      FixedChar = True
      Size = 30
    end
    object quDolgDateNeedOplat: TDateTimeField
      FieldName = 'DateNeedOplat'
    end
    object quDolgPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.NaklP.PostNo'
    end
  end
  object dsDolg: TDataSource
    DataSet = quDolg
    Left = 32
    Top = 112
  end
  object quNaklP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklP.DateNakl,NaklP.Nom,NaklP.SummaIn,NaklP.SummaDolg,'
      '       Points.PointName'
      'from NaklP,Points'
      'where NaklP.PostNo=:PostNo and'
      '      NaklP.PointNo=Points.PointNo and'
      '      NaklP.SummaDolg>0 '
      'order by DateNakl,Nom'
      ''
      ' '
      ' ')
    Left = 108
    Top = 80
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
      end>
    object quNaklPDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklP.DateNakl'
    end
    object quNaklPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklP.Nom'
    end
    object quNaklPSummaIn: TBCDField
      FieldName = 'SummaIn'
      Origin = 'BASE.NaklP.SummaIn'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.NaklP.SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 18
      Size = 2
    end
    object quNaklPPointName: TStringField
      FieldName = 'PointName'
      Origin = 'BASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
  end
  object dsNaklP: TDataSource
    DataSet = quNaklP
    Left = 108
    Top = 136
  end
end
