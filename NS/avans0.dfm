object fmAvans: TfmAvans
  Left = 126
  Top = 203
  Width = 784
  Height = 448
  Caption = #1040#1074#1072#1085#1089#1086#1074#1099#1077' '#1086#1090#1095#1077#1090#1099
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu1
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 395
    Width = 776
    Height = 19
    Panels = <>
  end
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 776
    Height = 45
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 41
        Width = 772
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 759
      Height = 41
      ButtonHeight = 36
      ButtonWidth = 58
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      ShowCaptions = True
      TabOrder = 0
      object ToolButton2: TToolButton
        Left = 0
        Top = 0
        Action = acAdd
      end
      object ToolButton4: TToolButton
        Left = 58
        Top = 0
        Action = acSelect
      end
      object ToolButton3: TToolButton
        Left = 116
        Top = 0
        Action = acDelete
      end
      object ToolButton6: TToolButton
        Left = 174
        Top = 0
        Action = acPrint
      end
      object ToolButton5: TToolButton
        Left = 232
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object ToolButton1: TToolButton
        Left = 240
        Top = 0
        Action = acExit
      end
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 45
    Width = 776
    Height = 350
    Align = alClient
    DataSource = dsAvansM
    Flat = True
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'MS Sans Serif'
    FooterFont.Style = []
    OptionsEh = [dghFixed3D, dghHighlightFocus, dghClearSelection, dghAutoSortMarking, dghDialogFind]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = acSelectExecute
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'AvansNo'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 46
      end
      item
        EditButtons = <>
        FieldName = 'DateAvans'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1044#1072#1090#1072
        Title.TitleButton = True
        Width = 82
      end
      item
        EditButtons = <>
        FieldName = 'NamePost'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 210
      end
      item
        EditButtons = <>
        FieldName = 'Saldo'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1057#1072#1083#1100#1076#1086', '#1075#1088#1085'.'
        Title.TitleButton = True
        Width = 75
      end
      item
        EditButtons = <>
        FieldName = 'TipNaklLC'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1058#1080#1087
        Title.TitleButton = True
        Width = 46
      end
      item
        EditButtons = <>
        FieldName = 'Spravka'
        Footers = <>
        Title.Alignment = taCenter
        Title.Caption = #1055#1088#1080#1084#1077#1095#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 271
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 408
    Top = 144
    object acExit: TAction
      Caption = #1042#1099#1093#1086#1076
      ImageIndex = 2
      ShortCut = 27
      OnExecute = acExitExecute
    end
    object acAdd: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      ImageIndex = 3
      ShortCut = 45
      OnExecute = acAddExecute
    end
    object acSelect: TAction
      Caption = #1048#1079#1084#1077#1085#1080#1090#1100
      ImageIndex = 6
      ShortCut = 13
      OnExecute = acSelectExecute
    end
    object acDelete: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      ImageIndex = 4
      ShortCut = 46
      OnExecute = acDeleteExecute
    end
    object acPrint: TAction
      Caption = #1055#1077#1095#1072#1090#1100
      ImageIndex = 0
      ShortCut = 16464
      OnExecute = acPrintExecute
    end
  end
  object quAvansM: TRxQuery
    CachedUpdates = True
    BeforePost = quAvansMBeforePost
    BeforeDelete = quAvansMBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT AvansM.AvansNo, AvansM.PostNo, AvansM.DateAvans,'
      'AvansM.Buh, AvansM.Saldo, AvansM.Spravka, AvansM.UserNo,'
      'PostKassa.NamePost, TipNakl.TipName, PostKassa.OKPO'
      'FROM AvansM, PostKassa, TipNakl'
      'WHERE AvansM.PostNo = PostKassa.PostNo     AND'
      '      AvansM.Buh    = TipNakl.TipNo   AND'
      '      %_where '
      'ORDER BY %_OrderBy')
    UpdateObject = UpdateSQLAvansM
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'AvansM.DateAvans, PostKassa.NamePost'
      end>
    Left = 328
    Top = 96
    object quAvansMAvansNo: TIntegerField
      FieldName = 'AvansNo'
      Origin = 'AvansM.AvansNo'
    end
    object quAvansMPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'AvansM.PostNo'
    end
    object quAvansMDateAvans: TDateTimeField
      FieldName = 'DateAvans'
      Origin = 'AvansM.DateAvans'
    end
    object quAvansMBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'AvansM.Buh'
    end
    object quAvansMSaldo: TBCDField
      FieldName = 'Saldo'
      Origin = 'AvansM.Saldo'
      Precision = 18
      Size = 2
    end
    object quAvansMSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'AvansM.Spravka'
      FixedChar = True
      Size = 100
    end
    object quAvansMUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'AvansM.UserNo'
    end
    object quAvansMNamePost: TStringField
      FieldName = 'NamePost'
      Origin = 'PostKassa.NamePost'
      FixedChar = True
      Size = 50
    end
    object quAvansMTipName: TStringField
      FieldName = 'TipName'
      Origin = 'TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
    object quAvansMTipNaklLC: TStringField
      FieldKind = fkLookup
      FieldName = 'TipNaklLC'
      LookupDataSet = dmDataModule.quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Origin = 'TipNakl.TipName'
      Size = 10
      Lookup = True
    end
    object quAvansMOKPO: TStringField
      FieldName = 'OKPO'
      Origin = 'BASE.PostKassa.OKPO'
      FixedChar = True
      Size = 10
    end
  end
  object dsAvansM: TDataSource
    DataSet = quAvansM
    Left = 328
    Top = 160
  end
  object UpdateSQLAvansM: TUpdateSQL
    ModifySQL.Strings = (
      'update AvansM'
      'set'
      '  AvansNo = :AvansNo,'
      '  PostNo = :PostNo,'
      '  DateAvans = :DateAvans,'
      '  Buh = :Buh,'
      '  Saldo = :Saldo,'
      '  Spravka = :Spravka,'
      '  UserNo = :UserNo'
      'where'
      '  AvansNo = :OLD_AvansNo')
    InsertSQL.Strings = (
      'insert into AvansM'
      '  (AvansNo, PostNo, DateAvans, Buh, Saldo, Spravka, UserNo)'
      'values'
      
        '  (:AvansNo, :PostNo, :DateAvans, :Buh, :Saldo, :Spravka, :UserN' +
        'o)')
    DeleteSQL.Strings = (
      'delete from AvansM'
      'where'
      '  AvansNo = :OLD_AvansNo')
    Left = 328
    Top = 216
  end
  object quAvansD: TRxQuery
    CachedUpdates = True
    BeforePost = quAvansDBeforePost
    BeforeDelete = quAvansDBeforeDelete
    OnCalcFields = quAvansDCalcFields
    OnNewRecord = quAvansDNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT AvansD.AvansNo, AvansD.DetailNo, AvansD.TipPlat,'
      '       AvansD.ArticleID, AvansD.Summa, AvansD.Spravka,'
      
        '       CASE WHEN AvansD.TipPlat=1 THEN AvansD.Summa ELSE 0 END S' +
        'ummaPrih,'
      
        '       CASE WHEN AvansD.TipPlat=2 THEN AvansD.Summa ELSE 0 END S' +
        'ummaRash,'
      '       Budget_Articles.DESCR'
      
        'FROM AvansD left outer join Budget_Articles ON (AvansD.ArticleID' +
        ' = Budget_Articles.ROW_ID)'
      'WHERE AvansD.AvansNo =:AvansNo'
      'ORDER BY %_OrderBy')
    UpdateObject = UpdateSQLAvansD
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'AvansD.DetailNo'
      end>
    Left = 568
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end>
    object quAvansDAvansNo: TIntegerField
      FieldName = 'AvansNo'
      Origin = 'BASE.AvansD.AvansNo'
    end
    object quAvansDDetailNo: TSmallintField
      FieldName = 'DetailNo'
      Origin = 'AvansD.DetailNo'
    end
    object quAvansDTipPlat: TSmallintField
      FieldName = 'TipPlat'
      Origin = 'BASE.AvansD.TipPlat'
    end
    object quAvansDArticleID: TIntegerField
      FieldName = 'ArticleID'
      Origin = 'BASE.AvansD.ArticleID'
    end
    object quAvansDSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.AvansD.Summa'
      Precision = 18
      Size = 2
    end
    object quAvansDSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'AvansD.Spravka'
      FixedChar = True
    end
    object quAvansDSummaPrih: TBCDField
      FieldName = 'SummaPrih'
      Origin = 'SummaPrih'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quAvansDSummaRash: TBCDField
      FieldName = 'SummaRash'
      Origin = 'SummaRash'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quAvansDSummaOst: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaOst'
      Calculated = True
    end
    object quAvansDArticleIDLC: TStringField
      FieldKind = fkLookup
      FieldName = 'ArticleIDLC'
      LookupDataSet = quArticle
      LookupKeyFields = 'ROW_ID'
      LookupResultField = 'DESCR'
      KeyFields = 'ArticleID'
      Size = 100
      Lookup = True
    end
    object quAvansDDESCR: TStringField
      FieldName = 'DESCR'
      Origin = 'Budget_Articles.DESCR'
      FixedChar = True
      Size = 100
    end
  end
  object quAvansR: TRxQuery
    BeforePost = quAvansRBeforePost
    BeforeDelete = quAvansRBeforeDelete
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT AvansNo, PlatNo, TipPlat '
      'FROM AvansR'
      'WHERE AvansNo = :AvansNo')
    UpdateObject = UpdateSQLAvansR
    Macros = <>
    Left = 680
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end>
    object quAvansRAvansNo: TIntegerField
      FieldName = 'AvansNo'
      Origin = 'BASE.AvansR.AvansNo'
    end
    object quAvansRPlatNo: TIntegerField
      FieldName = 'PlatNo'
      Origin = 'BASE.AvansR.PlatNo'
    end
    object quAvansRTipPlat: TSmallintField
      FieldName = 'TipPlat'
      Origin = 'BASE.AvansR.TipPlat'
    end
  end
  object UpdateSQLAvansD: TUpdateSQL
    ModifySQL.Strings = (
      'update AvansD'
      'set'
      '  AvansNo = :AvansNo,'
      '  DetailNo = :DetailNo,'
      '  TipPlat = :TipPlat,'
      '  ArticleID = :ArticleID,'
      '  Summa = :Summa,'
      '  Spravka = :Spravka'
      'where'
      '  AvansNo = :OLD_AvansNo and'
      '  DetailNo = :OLD_DetailNo')
    InsertSQL.Strings = (
      'insert into AvansD'
      '  (AvansNo, DetailNo, TipPlat, ArticleID, Summa, Spravka)'
      'values'
      '  (:AvansNo, :DetailNo, :TipPlat, :ArticleID, :Summa, :Spravka)')
    DeleteSQL.Strings = (
      'delete from AvansD'
      'where'
      '  AvansNo = :OLD_AvansNo and'
      '  DetailNo = :OLD_DetailNo')
    Left = 568
    Top = 216
  end
  object UpdateSQLAvansR: TUpdateSQL
    ModifySQL.Strings = (
      'update AvansR'
      'set'
      '  AvansNo = :AvansNo,'
      '  PlatNo = :PlatNo,'
      '  TipPlat = :TipPlat'
      'where'
      '  AvansNo = :OLD_AvansNo and'
      '  PlatNo = :OLD_PlatNo and'
      '  TipPlat = :OLD_TipPlat')
    InsertSQL.Strings = (
      'insert into AvansR'
      '  (AvansNo, PlatNo, TipPlat)'
      'values'
      '  (:AvansNo, :PlatNo, :TipPlat)')
    DeleteSQL.Strings = (
      'delete from AvansR'
      'where'
      '  AvansNo = :OLD_AvansNo and'
      '  PlatNo = :OLD_PlatNo and'
      '  TipPlat = :OLD_TipPlat')
    Left = 680
    Top = 216
  end
  object dsAvansD: TDataSource
    DataSet = quAvansD
    Left = 568
    Top = 160
  end
  object quArticle: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT ROW_ID, ROW_PARENTID, DESCR, OrderNo '
      'FROM Budget_Articles')
    Left = 464
    Top = 104
  end
  object quPlat: TRxQuery
    OnCalcFields = quPlatCalcFields
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT  PlatPKassa.PlatNo, convert(decimal(18,2), Summa) SummaPr' +
        'ih,'
      
        '        convert(decimal(18,2),0) SummaRash, DatePlat, Nom, Sprav' +
        'ka, AvansR.TipPlat'
      'FROM PlatPKassa, AvansR'
      'WHERE AvansR.PlatNo  = PlatPKassa.PlatNo  AND'
      '      AvansR.TipPlat = 1                  AND'
      '      AvansR.AvansNo = :AvansNo'
      'UNION ALL'
      'SELECT  PlatRKassa.PlatNo, convert(decimal(18,2),0) SummaPrih,'
      
        '        convert(decimal(18,2), Summa) SummaRash, DatePlat, Nom, ' +
        'Spravka, AvansR.TipPlat'
      'FROM PlatRKassa, AvansR'
      'WHERE AvansR.PlatNo  = PlatRKassa.PlatNo  AND'
      '      AvansR.TipPlat = 2                  AND'
      '      AvansR.AvansNo = :AvansNo'
      'ORDER BY %_OrderBy')
    Macros = <
      item
        DataType = ftString
        Name = '_OrderBy'
        ParamType = ptInput
        Value = 'DatePlat, Nom'
      end>
    Left = 264
    Top = 112
    ParamData = <
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end>
    object quPlatPlatNo: TIntegerField
      FieldName = 'PlatNo'
      Origin = 'PlatNo'
    end
    object quPlatSummaPrih: TBCDField
      FieldName = 'SummaPrih'
      Origin = 'SummaPrih'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quPlatSummaRash: TBCDField
      FieldName = 'SummaRash'
      Origin = 'SummaRash'
      EditFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quPlatDatePlat: TDateTimeField
      FieldName = 'DatePlat'
      Origin = 'DatePlat'
    end
    object quPlatNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'Nom'
    end
    object quPlatSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'Spravka'
      FixedChar = True
      Size = 250
    end
    object quPlatSummaOst: TFloatField
      FieldKind = fkCalculated
      FieldName = 'SummaOst'
      Calculated = True
    end
    object quPlatTipPlat: TSmallintField
      FieldName = 'TipPlat'
    end
  end
  object dsPlat: TDataSource
    DataSet = quPlat
    Left = 224
    Top = 112
  end
  object quInsertAvansR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'INSERT INTO AvansR(AvansNo, PlatNo, TipPlat)'
      'SELECT  AvansNo, PlatNo, TipPlat'
      'FROM'
      '(SELECT :AvansNo AvansNo, PlatNo, convert(smallint,1) TipPlat'
      'FROM PlatPKassa'
      'WHERE PostNo   =  :PostNo    AND'
      '      DatePlat >= :DateBegin AND'
      '      DatePlat <= :DateEnd   AND'
      '      Buh      =  :Buh       AND'
      '      (ArticleID = :ArticleIDPrih OR ArticleID IS NULL)'
      'UNION ALL'
      'SELECT  :AvansNo AvansNo, PlatNo, convert(smallint,2) TipPlat'
      'FROM PlatRKassa'
      'WHERE PostNo   =  :PostNo    AND'
      '      DatePlat >= :DateBegin AND'
      '      DatePlat <= :DateEnd   AND'
      '      Buh      =  :Buh       AND'
      '      (ArticleID = :ArticleIDRash OR ArticleID IS NULL))  AS TTT')
    Macros = <>
    Left = 256
    Top = 168
    ParamData = <
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ArticleIDPrih'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ArticleIDRash'
        ParamType = ptInput
      end>
  end
  object quExistsPlat: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT  PlatNo'
      'FROM PlatPKassa'
      'WHERE PostNo   =  :PostNo    AND'
      '      DatePlat >= :DateBegin AND'
      '      DatePlat <= :DateEnd   AND'
      '      Buh      =  :Buh       AND'
      '      ((ArticleID = :ArticleIDPrih) OR (ArticleID IS NULL))'
      'UNION ALL'
      'SELECT  PlatNo'
      'FROM PlatRKassa'
      'WHERE PostNo   =  :PostNo    AND'
      '      DatePlat >= :DateBegin AND'
      '      DatePlat <= :DateEnd   AND'
      '      Buh      =  :Buh       AND'
      '      ((ArticleID = :ArticleIDRash) OR (ArticleID IS NULL))')
    Macros = <>
    Left = 224
    Top = 232
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ArticleIDPrih'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateBegin'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'DateEnd'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'Buh'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ArticleIDRash'
        ParamType = ptInput
      end>
    object quExistsPlatPlatNo: TIntegerField
      FieldName = 'PlatNo'
    end
  end
  object quDeleteAvansR: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'delete from AvansR where AvansNo = :AvansNo'
      '')
    Left = 440
    Top = 264
    ParamData = <
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end>
  end
  object quDeleteAvansD: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'delete from AvansD where AvansNo = :AvansNo'
      '')
    Left = 440
    Top = 320
    ParamData = <
      item
        DataType = ftInteger
        Name = 'AvansNo'
        ParamType = ptInput
      end>
  end
  object PopupMenu1: TPopupMenu
    Left = 456
    Top = 192
    object N1: TMenuItem
      Action = acAdd
    end
    object N2: TMenuItem
      Action = acSelect
    end
    object N3: TMenuItem
      Action = acDelete
    end
    object N6: TMenuItem
      Action = acPrint
    end
    object N4: TMenuItem
      Caption = '-'
    end
    object N5: TMenuItem
      Action = acExit
    end
  end
  object quGetMaxAvansNo: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select isnull(max(AvansNo),0) AvansNo from AvansM')
    Left = 143
    Top = 153
    object quGetMaxAvansNoAvansNo: TIntegerField
      FieldName = 'AvansNo'
    end
  end
end
