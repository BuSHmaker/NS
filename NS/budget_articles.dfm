object fmArticles: TfmArticles
  Left = 182
  Top = 185
  Width = 818
  Height = 443
  Caption = #1057#1090#1072#1090#1100#1080' '#1088#1072#1089#1093#1086#1076#1086#1074' '#1080' '#1076#1086#1093#1086#1076#1086#1074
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
  object Panel1: TPanel
    Left = 662
    Top = 0
    Width = 148
    Height = 410
    Align = alRight
    TabOrder = 0
    object BitBtn1: TBitBtn
      Left = 30
      Top = 39
      Width = 92
      Height = 31
      Caption = 'OK'
      Default = True
      TabOrder = 0
      OnClick = BitBtn1Click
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
    object BitBtn2: TBitBtn
      Left = 30
      Top = 98
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 662
    Height = 410
    Align = alClient
    TabOrder = 1
    object TreeView1: TTreeView
      Left = 1
      Top = 1
      Width = 660
      Height = 408
      Align = alClient
      Indent = 19
      TabOrder = 0
    end
  end
  object quArticles: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Budget_Articles.*, CASE WHEN EXISTS(SELECT * FROM Budget_' +
        'Articles BA WHERE Budget_Articles.ROW_ID = BA.ROW_PARENTID) THEN' +
        ' 1 ELSE 0 END ExistChild'
      'from Budget_Articles ')
    Left = 280
    Top = 80
    object quArticlesROW_ID: TAutoIncField
      FieldName = 'ROW_ID'
      Origin = 'BASENS.Budget_Articles.ROW_ID'
    end
    object quArticlesDESCR: TStringField
      FieldName = 'DESCR'
      Origin = 'BASENS.Budget_Articles.DESCR'
      FixedChar = True
      Size = 100
    end
    object quArticlesROW_PARENTID: TIntegerField
      FieldName = 'ROW_PARENTID'
      Origin = 'BASENS.Budget_Articles.ROW_PARENTID'
    end
    object quArticlesExistChild: TIntegerField
      FieldName = 'ExistChild'
    end
  end
end
