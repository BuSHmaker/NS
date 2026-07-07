object fmDolgNamMoney: TfmDolgNamMoney
  Left = 193
  Top = 59
  ActiveControl = RxDBGrid1
  BorderStyle = bsSingle
  Caption = 'Наши незакрытые предоплаты'
  ClientHeight = 366
  ClientWidth = 374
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
    Width = 374
    Height = 325
    Align = alClient
    DataSource = dsPlatR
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
        FieldName = 'Name'
        Title.Caption = 'Партнер'
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaDolg'
        Title.Caption = 'Сумма'
        Width = 88
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 325
    Width = 374
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 160
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 256
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quPlatR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name,SUM(SummaDolg) SummaDolg,PlatR.PostNo'
      'from PlatR,Post'
      'where (SummaDolg>0.009) and'
      '      (Post.PostNo=PlatR.PostNo) and'
      '      (ISNULL(TipPlat,0)<>2) '
      'group by Post.Name,PlatR.PostNo'
      'order by Post.Name      '
      ' '
      ' ')
    Left = 160
    Top = 48
    object quPlatRName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPlatRSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.PlatR.SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object quPlatRPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.PlatR.PostNo'
    end
  end
  object dsPlatR: TDataSource
    DataSet = quPlatR
    Left = 152
    Top = 112
  end
end
