object fmPostWithDolg: TfmPostWithDolg
  Left = 233
  Top = 272
  Width = 470
  Height = 547
  Caption = #1057#1087#1080#1089#1086#1082' '#1087#1072#1088#1090#1085#1077#1088#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 462
    Height = 42
    AutoSize = True
    ButtonHeight = 40
    ButtonWidth = 48
    Caption = 'ToolBar1'
    Flat = True
    Images = dmDataModule.ImageList1
    ShowCaptions = True
    TabOrder = 0
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Action = acExit
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 42
    Width = 462
    Height = 472
    Align = alClient
    DataSource = dsPostWithDolg
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'PostNo'
        Title.Alignment = taCenter
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Alignment = taCenter
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Width = 250
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaDolga'
        Title.Alignment = taCenter
        Title.Caption = #1057#1091#1084#1084#1072' '#1076#1086#1083#1075#1072
        Width = 89
        Visible = True
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 320
    Top = 88
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 16472
      OnExecute = acExitExecute
    end
    object acEnter: TAction
      Caption = #1042#1099#1073#1086#1088
      ShortCut = 13
      OnExecute = acEnterExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 136
    Top = 136
    object N1: TMenuItem
      Action = acEnter
    end
    object N2: TMenuItem
      Action = acExit
    end
  end
  object dsPostWithDolg: TDataSource
    DataSet = spPostWithDolg
    Left = 112
    Top = 80
  end
  object spPostWithDolg: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT Post.PostNo ,Post.Name,  SUM(NaklR.SummaDolg) SummaDolga '
      'FROM Post, NaklR '
      'WHERE NaklR.SummaDolg > 0 and '
      '    Post.PostNo = NaklR.PostNo  '
      'GROUP BY Post.PostNo, Post.Name  '
      'ORDER BY %_OrderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'Post.Name'
      end>
    Left = 232
    Top = 128
    object spPostWithDolgPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'Post.PostNo'
    end
    object spPostWithDolgName: TStringField
      FieldName = 'Name'
      Origin = 'Post.Name'
      FixedChar = True
      Size = 30
    end
    object spPostWithDolgSummaDolga: TBCDField
      FieldName = 'SummaDolga'
      Origin = 'SummaDolga DESC'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 2
    end
  end
end
