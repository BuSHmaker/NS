object fmDolgNashMoney: TfmDolgNashMoney
  Left = 128
  Top = 217
  Width = 436
  Height = 483
  ActiveControl = RxDBGrid1
  Caption = #1053#1077#1079#1072#1082#1088#1099#1090#1099#1077' '#1087#1088#1077#1076#1086#1087#1083#1072#1090#1099' '#1085#1072#1084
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
    Width = 428
    Height = 400
    Align = alClient
    DataSource = dsPlatP
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 270
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaDolg'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 120
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 400
    Width = 428
    Height = 50
    Align = alBottom
    TabOrder = 1
    object bbOk: TBitBtn
      Left = 197
      Top = 10
      Width = 92
      Height = 31
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 315
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quPlatP: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.Name,SUM(SummaDolg) SummaDolg,PlatP.PostNo'
      'from PlatP_ PlatP,Post'
      'where (SummaDolg>0) and'
      '      (Post.PostNo=PlatP.PostNo)'
      'group by Post.Name,PlatP.PostNo'
      'order by Post.Name'
      ' '
      ' ')
    Left = 152
    Top = 48
    object quPlatPName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quPlatPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.PlatR.SummaDolg'
      DisplayFormat = '#,##0.00'
      Precision = 32
      Size = 2
    end
    object quPlatPPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.PlatR.PostNo'
    end
  end
  object dsPlatP: TDataSource
    DataSet = quPlatP
    Left = 152
    Top = 112
  end
end
