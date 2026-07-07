object fmArticles: TfmArticles
  Left = 455
  Top = 295
  Width = 569
  Height = 443
  Caption = #1057#1090#1072#1090#1100#1080' '#1088#1072#1089#1093#1086#1076#1086#1074' '#1080' '#1076#1086#1093#1086#1076#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 561
    Height = 409
    Align = alClient
    TabOrder = 0
    object TreeView1: TTreeView
      Left = 1
      Top = 43
      Width = 559
      Height = 365
      Align = alClient
      Indent = 19
      TabOrder = 0
    end
    object CoolBar1: TCoolBar
      Left = 1
      Top = 1
      Width = 559
      Height = 42
      AutoSize = True
      Bands = <
        item
          Control = ToolBar1
          ImageIndex = -1
          MinHeight = 38
          Width = 555
        end>
      object ToolBar1: TToolBar
        Left = 9
        Top = 0
        Width = 542
        Height = 38
        AutoSize = True
        ButtonHeight = 36
        ButtonWidth = 58
        Caption = 'ToolBar1'
        Flat = True
        Images = dmDataModule.ImageList1
        ShowCaptions = True
        TabOrder = 0
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Action = acInsert
        end
        object ToolButton3: TToolButton
          Left = 58
          Top = 0
          Action = acEdit
        end
        object ToolButton4: TToolButton
          Left = 116
          Top = 0
          Action = acDelete
        end
        object ToolButton5: TToolButton
          Left = 174
          Top = 0
          Width = 30
          Caption = 'ToolButton5'
          ImageIndex = 3
          Style = tbsSeparator
        end
        object ToolButton2: TToolButton
          Left = 204
          Top = 0
          Action = acExit
        end
      end
    end
  end
  object quArticles: TQuery
    CachedUpdates = True
    BeforePost = quArticlesBeforePost
    BeforeDelete = quArticlesBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT OrderID, ROW_ID, ROW_PARENTID, ArticleName, ProfitID,'
      'MoneyID, BalansID, ExistChild, ProfitNom, MoneyNom, Nom  '
      'FROM Budget_Articles ')
    UpdateObject = UpdateSQL1
    Left = 280
    Top = 80
    object quArticlesOrderID: TSmallintField
      FieldName = 'OrderID'
    end
    object quArticlesROW_ID: TSmallintField
      FieldName = 'ROW_ID'
    end
    object quArticlesROW_PARENTID: TSmallintField
      FieldName = 'ROW_PARENTID'
    end
    object quArticlesArticleName: TStringField
      FieldName = 'ArticleName'
      FixedChar = True
      Size = 120
    end
    object quArticlesProfitID: TSmallintField
      FieldName = 'ProfitID'
    end
    object quArticlesMoneyID: TSmallintField
      FieldName = 'MoneyID'
    end
    object quArticlesBalansID: TSmallintField
      FieldName = 'BalansID'
    end
    object quArticlesProfitNom: TSmallintField
      FieldName = 'ProfitNom'
    end
    object quArticlesMoneyNom: TSmallintField
      FieldName = 'MoneyNom'
    end
    object quArticlesNom: TSmallintField
      FieldName = 'Nom'
    end
    object quArticlesExistChild: TBooleanField
      FieldName = 'ExistChild'
    end
    object quArticlesLCMoneyID: TStringField
      FieldKind = fkLookup
      FieldName = 'LCMoneyID'
      LookupDataSet = quMoney
      LookupKeyFields = 'TipID'
      LookupResultField = 'TipName'
      KeyFields = 'MoneyID'
      Size = 120
      Lookup = True
    end
    object quArticlesLCProfitID: TStringField
      FieldKind = fkLookup
      FieldName = 'LCProfitID'
      LookupDataSet = quProfit
      LookupKeyFields = 'TipID'
      LookupResultField = 'TipName'
      KeyFields = 'ProfitID'
      Size = 120
      Lookup = True
    end
    object quArticlesLCBalanceID: TStringField
      FieldKind = fkLookup
      FieldName = 'LCBalanceID'
      LookupDataSet = quBalanc
      LookupKeyFields = 'TipID'
      LookupResultField = 'TipName'
      KeyFields = 'BalansID'
      Size = 120
      Lookup = True
    end
  end
  object UpdateSQL1: TUpdateSQL
    ModifySQL.Strings = (
      'update Budget_Articles'
      'set'
      '  ROW_ID = :ROW_ID,'
      '  ROW_PARENTID = :ROW_PARENTID,'
      '  ArticleName = :ArticleName,'
      '  ProfitID = :ProfitID,'
      '  MoneyID = :MoneyID,'
      '  BalansID = :BalansID,'
      '  ExistChild = :ExistChild,'
      '  ProfitNom = :ProfitNom,'
      '  MoneyNom = :MoneyNom,'
      '  Nom = :Nom'
      'where'
      '  ROW_ID = :OLD_ROW_ID')
    InsertSQL.Strings = (
      'insert into Budget_Articles'
      
        '  (ROW_ID, ROW_PARENTID, ArticleName, ProfitID, MoneyID, BalansI' +
        'D, ExistChild, '
      '   ProfitNom, MoneyNom, Nom)'
      'values'
      
        '  (:ROW_ID, :ROW_PARENTID, :ArticleName, :ProfitID, :MoneyID, :B' +
        'alansID, '
      '   :ExistChild, :ProfitNom, :MoneyNom, :Nom)')
    DeleteSQL.Strings = (
      'delete from Budget_Articles'
      'where'
      '  ROW_ID = :OLD_ROW_ID')
    Left = 280
    Top = 168
  end
  object quGetROW_ID: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT MAX(ROW_ID) MAX_ID'
      'FROM Budget_Articles')
    Left = 160
    Top = 112
    object quGetROW_IDMAX_ID: TSmallintField
      FieldName = 'MAX_ID'
      Origin = 'BASE.Budget_Articles.ROW_ID'
    end
  end
  object quProfit: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT TipID, TipName'
      'FROM Budget_TipArticles'
      'WHERE TipReportNo=1')
    Left = 120
    Top = 48
    object quProfitTipID: TSmallintField
      FieldName = 'TipID'
      Origin = 'BASE.Budget_TipArticles.TipID'
    end
    object quProfitTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.Budget_TipArticles.TipName'
      FixedChar = True
      Size = 120
    end
  end
  object quMoney: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT TipID, TipName'
      'FROM Budget_TipArticles'
      'WHERE TipReportNo=2')
    Left = 88
    Top = 168
    object quMoneyTipID: TSmallintField
      FieldName = 'TipID'
      Origin = 'BASE.Budget_TipArticles.TipID'
    end
    object quMoneyTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.Budget_TipArticles.TipName'
      FixedChar = True
      Size = 120
    end
  end
  object quBalanc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT TipID, TipName'
      'FROM Budget_TipArticles'
      'WHERE TipReportNo=2')
    Left = 112
    Top = 240
    object SmallintField1: TSmallintField
      FieldName = 'TipID'
      Origin = 'BASE.Budget_TipArticles.TipID'
    end
    object StringField1: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.Budget_TipArticles.TipName'
      FixedChar = True
      Size = 120
    end
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 392
    Top = 88
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acInsert: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acInsertExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
    object acEdit: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acEditExecute
    end
  end
  object quFirstLevelArticles: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT ROW_ID, ArticleName'
      'FROM Budget_Articles '
      'WHERE ExistChild = 1'
      'UNION ALL'
      'SELECT 0 ROW_ID, '#39'*'#39' ArticleName'
      'ORDER BY ROW_ID')
    Left = 200
    Top = 184
    object quFirstLevelArticlesROW_ID: TSmallintField
      FieldName = 'ROW_ID'
      Origin = 'BASE.Budget_Articles.ROW_ID'
    end
    object quFirstLevelArticlesArticleName: TStringField
      FieldName = 'ArticleName'
      Origin = 'BASE.Budget_Articles.ArticleName'
      FixedChar = True
      Size = 120
    end
  end
  object dsArticles: TDataSource
    DataSet = quArticles
    Left = 344
    Top = 136
  end
end
