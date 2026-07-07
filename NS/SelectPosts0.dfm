object fmSelectPosts: TfmSelectPosts
  Left = 209
  Top = 103
  Width = 544
  Height = 375
  ActiveControl = RxDBGrid1
  Caption = 'Справочник партнеров'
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
    Width = 536
    Height = 307
    Align = alClient
    DataSource = dsPost
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ParentShowHint = False
    ReadOnly = True
    ShowHint = False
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
    TitleButtons = True
    Columns = <
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = 'Наименование'
        Width = 209
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameLong'
        Title.Caption = 'Полное наименование'
        Width = 234
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PostNo'
        Title.Caption = 'Код'
        Width = 52
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 307
    Width = 536
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbOK: TBitBtn
      Left = 320
      Top = 8
      Width = 75
      Height = 25
      TabOrder = 0
      Kind = bkOK
    end
    object bbCancel: TBitBtn
      Left = 408
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Отмена'
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quPost: TRxQuery
    AfterOpen = quPostAfterOpen
    BeforeClose = quPostBeforeClose
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Post.PostNo,Post.Name,Post.NameLong'
      'from Post'
      'order by %_order'
      'option (fast 100)')
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'Name'
      end>
    Left = 208
    Top = 144
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostNameLong: TStringField
      FieldName = 'NameLong'
      FixedChar = True
      Size = 100
    end
  end
  object dsPost: TDataSource
    DataSet = quPost
    Left = 208
    Top = 200
  end
end
