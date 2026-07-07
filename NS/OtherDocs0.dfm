object fmOtherDoc: TfmOtherDoc
  Left = 376
  Top = 122
  Width = 626
  Height = 426
  Caption = #1055#1088#1086#1095#1080#1077' '#1076#1086#1082#1091#1084#1077#1085#1090#1099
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
    Width = 618
    Height = 351
    Align = alClient
    DataSource = dsOtherDoc
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'DocNo'
        Title.Caption = #1050#1086#1076
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateDoc'
        Title.Caption = #1044#1072#1090#1072
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TipName'
        Title.Caption = #1058#1080#1087
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1072#1088#1090#1085#1077#1088
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTipOtherDoc'
        Title.Caption = #1042#1080#1076
        Width = 122
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 84
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 351
    Width = 618
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbExit: TBitBtn
      Left = 480
      Top = 8
      Width = 75
      Height = 25
      Cancel = True
      Caption = #1042#1099#1093#1086#1076
      ModalResult = 2
      TabOrder = 0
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
  object quOtherDoc: TRxQuery
    CachedUpdates = True
    BeforePost = quOtherDocBeforePost
    BeforeDelete = quOtherDocBeforeDelete
    OnNewRecord = quOtherDocNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select OtherDoc.DocNo,OtherDoc.DateDoc,OtherDoc.Tip,OtherDoc.Tip' +
        'OtherDoc,'
      
        '       OtherDoc.Summa,OtherDoc.Spravka,OtherDoc.PostNo,OtherDoc.' +
        'Buh,'
      '       Post.Name'
      'from OtherDoc join Post on (Post.PostNo=OtherDoc.PostNo)'
      'where %_where'
      'order by %_order'
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateOtherDoc
    Macros = <
      item
        DataType = ftString
        Name = '_where'
        ParamType = ptInput
        Value = '0=0'
      end
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'DocNo'
      end>
    Left = 240
    Top = 72
    object quOtherDocDocNo: TIntegerField
      FieldName = 'DocNo'
      Origin = 'BASE.OtherDoc.DocNo'
    end
    object quOtherDocDateDoc: TDateTimeField
      FieldName = 'DateDoc'
      Origin = 'BASE.OtherDoc.DateDoc'
      EditMask = '!99/99/0099;1;_'
    end
    object quOtherDocTip: TSmallintField
      FieldName = 'Tip'
      Origin = 'BASE.OtherDoc.Tip'
    end
    object quOtherDocTipOtherDoc: TSmallintField
      FieldName = 'TipOtherDoc'
      Origin = 'BASE.OtherDoc.TipOtherDoc'
    end
    object quOtherDocSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.OtherDoc.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOtherDocSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.OtherDoc.Spravka'
      FixedChar = True
      Size = 50
    end
    object quOtherDocNameTipOtherDoc: TStringField
      FieldKind = fkLookup
      FieldName = 'NameTipOtherDoc'
      LookupDataSet = quTipsOtherDoc
      LookupKeyFields = 'TipOtherDoc'
      LookupResultField = 'NameTipOtherDoc'
      KeyFields = 'TipOtherDoc'
      Lookup = True
    end
    object quOtherDocTipName: TStringField
      FieldKind = fkLookup
      FieldName = 'TipName'
      LookupDataSet = quTip
      LookupKeyFields = 'Tip'
      LookupResultField = 'TipName'
      KeyFields = 'Tip'
      Size = 10
      Lookup = True
    end
    object quOtherDocName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
    object quOtherDocPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.OtherDoc.PostNo'
    end
    object quOtherDocBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.OtherDoc.Buh'
    end
    object quOtherDocNameBuh: TStringField
      FieldKind = fkLookup
      FieldName = 'NameBuh'
      LookupDataSet = quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Size = 10
      Lookup = True
    end
  end
  object dsOtherDoc: TDataSource
    DataSet = quOtherDoc
    Left = 240
    Top = 120
  end
  object quTipsOtherDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipOtherDoc,NameTipOtherDoc'
      'from TipsOtherDoc'
      'order by TipOtherDoc'
      ' ')
    Left = 392
    Top = 64
    object quTipsOtherDocTipOtherDoc: TSmallintField
      FieldName = 'TipOtherDoc'
      Origin = 'BASE.TipsOtherDoc.TipOtherDoc'
    end
    object quTipsOtherDocNameTipOtherDoc: TStringField
      FieldName = 'NameTipOtherDoc'
      Origin = 'BASE.TipsOtherDoc.NameTipOtherDoc'
      FixedChar = True
    end
  end
  object quTip: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select cast(1 as SmallInt) as Tip,cast('#39#1055#1088#1080#1093#1086#1076#39' as VarChar(10)) ' +
        'as TipName'
      'union'
      
        'select cast(2 as SmallInt) as Tip,cast('#39#1056#1072#1089#1093#1086#1076#39' as VarChar(10)) ' +
        'as TipName')
    Left = 320
    Top = 64
  end
  object UpdateOtherDoc: TUpdateSQL
    ModifySQL.Strings = (
      'update OtherDoc'
      'set'
      '  DocNo = :DocNo,'
      '  DateDoc = :DateDoc,'
      '  Tip = :Tip,'
      '  TipOtherDoc = :TipOtherDoc,'
      '  Summa = :Summa,'
      '  Spravka = :Spravka,'
      '  PostNo = :PostNo,'
      '  Buh = :Buh'
      'where'
      '  DocNo = :OLD_DocNo')
    InsertSQL.Strings = (
      'insert into OtherDoc'
      
        '  (DocNo, DateDoc, Tip, TipOtherDoc, Summa, Spravka, PostNo, Buh' +
        ')'
      'values'
      
        '  (:DocNo, :DateDoc, :Tip, :TipOtherDoc, :Summa, :Spravka, :Post' +
        'No, :Buh)')
    DeleteSQL.Strings = (
      'delete from OtherDoc'
      'where'
      '  DocNo = :OLD_DocNo')
    Left = 240
    Top = 184
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 368
    Top = 192
  end
  object quTipNakl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipNo,TipName'
      'from TipNakl'
      'order by TipNo')
    Left = 432
    Top = 176
    object quTipNaklTipNo: TSmallintField
      FieldName = 'TipNo'
      Origin = 'BASE.TipNakl.TipNo'
    end
    object quTipNaklTipName: TStringField
      FieldName = 'TipName'
      Origin = 'BASE.TipNakl.TipName'
      FixedChar = True
      Size = 6
    end
  end
end
