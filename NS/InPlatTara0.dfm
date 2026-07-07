object fmInPlatTara: TfmInPlatTara
  Left = 206
  Top = 96
  Width = 402
  Height = 375
  ActiveControl = RxDBGrid1
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'fmInPlatTara'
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
    Width = 394
    Height = 185
    Align = alClient
    DataSource = dsDolg
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnExit = RxDBGrid1Exit
    Columns = <
      item
        Expanded = False
        FieldName = 'Nom'
        ReadOnly = True
        Title.Caption = #8470
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        ReadOnly = True
        Title.Caption = #1044#1072#1090#1072
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaTara'
        ReadOnly = True
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaOplat'
        Title.Caption = #1054#1087#1083#1072#1090#1072
        Width = 92
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 185
    Width = 394
    Height = 115
    Align = alBottom
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 1
    object Label6: TLabel
      Left = 16
      Top = 54
      Width = 43
      Height = 13
      Caption = #1057#1087#1088#1072#1074#1082#1072
      FocusControl = EditSpravka
    end
    object Label5: TLabel
      Left = 264
      Top = 8
      Width = 34
      Height = 13
      Caption = #1057#1091#1084#1084#1072
      FocusControl = EditSumma
    end
    object Label1: TLabel
      Left = 200
      Top = 8
      Width = 34
      Height = 13
      Caption = #1053#1086#1084#1077#1088
    end
    object Label4: TLabel
      Left = 16
      Top = 8
      Width = 26
      Height = 13
      Caption = #1044#1072#1090#1072
      FocusControl = EditDate
    end
    object EditSumma: TDBEdit
      Left = 264
      Top = 24
      Width = 109
      Height = 21
      DataField = 'Summa'
      DataSource = dsPlatP
      ReadOnly = True
      TabOrder = 3
    end
    object lcTipNakl: TDBLookupComboBox
      Left = 96
      Top = 24
      Width = 89
      Height = 21
      DataField = 'BuhName'
      DataSource = dsPlatP
      TabOrder = 1
      OnExit = lcTipNaklExit
    end
    object deNom: TDBEdit
      Left = 200
      Top = 24
      Width = 49
      Height = 21
      DataField = 'Nom'
      DataSource = dsPlatP
      TabOrder = 2
    end
    object EditDate: TDBEdit
      Left = 16
      Top = 24
      Width = 68
      Height = 21
      DataField = 'DatePlat'
      DataSource = dsPlatP
      TabOrder = 0
    end
    object EditSpravka: TDBEdit
      Left = 16
      Top = 70
      Width = 361
      Height = 21
      DataField = 'Spravka'
      DataSource = dsPlatP
      TabOrder = 4
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 300
    Width = 394
    Height = 41
    Align = alBottom
    TabOrder = 2
    object bbOk: TBitBtn
      Left = 160
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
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
    object bbCancel: TBitBtn
      Left = 264
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object quDolg: TQuery
    CachedUpdates = True
    AfterInsert = quDolgAfterInsert
    AfterPost = quDolgAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.NaklNo,NaklR.SummaTara,NaklR.DateNakl,NaklR.Nom,cas' +
        't(0 as decimal(10,2)) SummaOplat'
      'from NaklR'
      'where (NaklR.PostNo=:PostNo)  and'
      '     ISNULL( NaklR.SummaSaleTara,0) > 0'
      'order by DateNakl'
      ' '
      ' ')
    UpdateObject = UpdateDolg
    Left = 152
    Top = 24
    ParamData = <
      item
        DataType = ftSmallint
        Name = 'PostNo'
        ParamType = ptInput
        Value = '1277'
      end>
    object quDolgNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.NaklR.NaklNo'
    end
    object quDolgSummaTara: TBCDField
      FieldName = 'SummaTara'
      Origin = 'BASE.NaklR.SummaTara'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quDolgDateNakl: TDateTimeField
      FieldName = 'DateNakl'
      Origin = 'BASE.NaklR.DateNakl'
    end
    object quDolgNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.NaklR.Nom'
    end
    object quDolgSummaOplat: TBCDField
      FieldName = 'SummaOplat'
      DisplayFormat = '0.00'
      Precision = 10
      Size = 2
    end
  end
  object dsDolg: TDataSource
    DataSet = quDolg
    Left = 152
    Top = 80
  end
  object quTipNakl: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select TipNo,TipName'
      'from TipNakl')
    Left = 96
    Top = 16
    object quTipNaklTipNo: TSmallintField
      FieldName = 'TipNo'
    end
    object quTipNaklTipName: TStringField
      FieldName = 'TipName'
      Size = 6
    end
  end
  object quPlatP: TQuery
    CachedUpdates = True
    BeforePost = quPlatPBeforePost
    OnNewRecord = quPlatPNewRecord
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select PlatP.PlatNo,PlatP.PostNo,PlatP.Nom,PlatP.Summa,PlatP.Sum' +
        'maDolg,'
      '       PlatP.DatePlat,PlatP.Buh,PlatP.TipPlat,PlatP.UserNo,'
      
        '       PlatP.ServiceNo,PlatP.Spravka,PlatP.SotrudNo,PlatP.FinCen' +
        'treNo'
      'from PlatP '
      'where 0=-1'
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdatePlatP
    Left = 48
    Top = 16
    object quPlatPPlatNo: TIntegerField
      FieldName = 'PlatNo'
      Origin = 'BASE.PlatP.PlatNo'
    end
    object quPlatPPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.PlatP.PostNo'
    end
    object quPlatPNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.PlatP.Nom'
    end
    object quPlatPSumma: TBCDField
      FieldName = 'Summa'
      Origin = 'BASE.PlatP.Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quPlatPSummaDolg: TBCDField
      FieldName = 'SummaDolg'
      Origin = 'BASE.PlatP.SummaDolg'
      Precision = 18
      Size = 2
    end
    object quPlatPDatePlat: TDateTimeField
      FieldName = 'DatePlat'
      Origin = 'BASE.PlatP.DatePlat'
      EditMask = '!99/99/0099;1;_'
    end
    object quPlatPBuh: TSmallintField
      FieldName = 'Buh'
      Origin = 'BASE.PlatP.Buh'
    end
    object quPlatPTipPlat: TSmallintField
      FieldName = 'TipPlat'
      Origin = 'BASE.PlatP.TipPlat'
    end
    object quPlatPUserNo: TSmallintField
      FieldName = 'UserNo'
      Origin = 'BASE.PlatP.UserNo'
    end
    object quPlatPServiceNo: TSmallintField
      FieldName = 'ServiceNo'
      Origin = 'BASE.PlatP.ServiceNo'
    end
    object quPlatPSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.PlatP.Spravka'
      FixedChar = True
      Size = 55
    end
    object quPlatPSotrudNo: TSmallintField
      FieldName = 'SotrudNo'
      Origin = 'BASE.PlatP.SotrudNo'
    end
    object quPlatPBuhName: TStringField
      FieldKind = fkLookup
      FieldName = 'BuhName'
      LookupDataSet = quTipNakl
      LookupKeyFields = 'TipNo'
      LookupResultField = 'TipName'
      KeyFields = 'Buh'
      Size = 10
      Lookup = True
    end
    object quPlatPFinCentreNo: TSmallintField
      FieldName = 'FinCentreNo'
      Origin = 'BASE.PlatP.FinCentreNo'
    end
  end
  object dsPlatP: TDataSource
    DataSet = quPlatP
    Left = 48
    Top = 64
  end
  object UpdatePlatP: TUpdateSQL
    ModifySQL.Strings = (
      'update PlatP'
      'set'
      '  PlatNo = :PlatNo,'
      '  PostNo = :PostNo,'
      '  Nom = :Nom,'
      '  Summa = :Summa,'
      '  SummaDolg = :SummaDolg,'
      '  DatePlat = :DatePlat,'
      '  Buh = :Buh,'
      '  TipPlat = :TipPlat,'
      '  UserNo = :UserNo,'
      '  ServiceNo = :ServiceNo,'
      '  Spravka = :Spravka,'
      '  SotrudNo = :SotrudNo,'
      '  FinCentreNo = :FinCentreNo'
      'where'
      '  PlatNo = :OLD_PlatNo')
    InsertSQL.Strings = (
      'insert into PlatP'
      
        '  (PlatNo, PostNo, Nom, Summa, SummaDolg, DatePlat, Buh, TipPlat' +
        ', UserNo, '
      '   ServiceNo, Spravka, SotrudNo, FinCentreNo)'
      'values'
      
        '  (:PlatNo, :PostNo, :Nom, :Summa, :SummaDolg, :DatePlat, :Buh, ' +
        ':TipPlat, '
      '   :UserNo, :ServiceNo, :Spravka, :SotrudNo, :FinCentreNo)')
    DeleteSQL.Strings = (
      'delete from PlatP'
      'where'
      '  PlatNo = :OLD_PlatNo')
    Left = 48
    Top = 112
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 232
    Top = 80
  end
  object quMaxNom: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select max(nom) Nom from PlatP'
      'where (Buh=:Buh) and'
      '      (Year(DatePlat)=Year(GetDate()))'
      ' '
      ' '
      ' '
      ' ')
    Left = 336
    Top = 24
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Buh'
        ParamType = ptUnknown
      end>
    object quMaxNomNom: TIntegerField
      FieldName = 'Nom'
    end
  end
  object UpdateDolg: TUpdateSQL
    Left = 152
    Top = 128
  end
  object quRashodTara: TQuery
    CachedUpdates = True
    BeforePost = quRashodTaraBeforePost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select RashodTara.NaklNo,RashodTara.RasNo,RashodTara.TaraNo,(Ras' +
        'hodTara.Kol-RashodTara.KolBreak) Kol,'
      '       RashodTara.Price,Tara.NameTara,RashodTara.KolOpl'
      'from RashodTara,Tara'
      'where RashodTara.NaklNo=:NaklNo and'
      '      RashodTara.TaraNo=Tara.TaraNo'
      'order by RasNo      '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateRashodTara
    Left = 336
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quRashodTaraKol: TBCDField
      FieldName = 'Kol'
      Origin = 'BASE.RashodTara.Kol'
      Precision = 19
      Size = 3
    end
    object quRashodTaraPrice: TBCDField
      FieldName = 'Price'
      Origin = 'BASE.RashodTara.Price'
      Precision = 18
      Size = 6
    end
    object quRashodTaraNameTara: TStringField
      FieldName = 'NameTara'
      Origin = 'BASE.Tara.NameTara'
      FixedChar = True
      Size = 30
    end
    object quRashodTaraNaklNo: TIntegerField
      FieldName = 'NaklNo'
      Origin = 'BASE.RashodTara.NaklNo'
    end
    object quRashodTaraTaraNo: TSmallintField
      FieldName = 'TaraNo'
      Origin = 'BASE.RashodTara.TaraNo'
    end
    object quRashodTaraRasNo: TSmallintField
      FieldName = 'RasNo'
      Origin = 'BASE.RashodTara.RasNo'
    end
    object quRashodTaraKolOpl: TBCDField
      FieldName = 'KolOpl'
      Origin = 'BASE.RashodTara.KolOpl'
      Precision = 18
      Size = 3
    end
  end
  object quInsertSaleCash: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'insert into SaleCash'
      ' (TovarNo,DateSale,Kol,Price,PostNoFirst,PostNo,NaklNo,Tip)'
      'values'
      ' (:TovarNo,:DateSale,:Kol,:Price,:PostNoFirst,:PostNo,:NaklNo,2)'
      ''
      ' '
      ' '
      ' ')
    Left = 230
    Top = 147
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'TovarNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'DateSale'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Kol'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'Price'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNoFirst'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'PostNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'NaklNo'
        ParamType = ptUnknown
      end>
  end
  object UpdateRashodTara: TUpdateSQL
    ModifySQL.Strings = (
      'update RashodTara'
      'set'
      '  KolOpl = :KolOpl'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    InsertSQL.Strings = (
      'insert into RashodTara'
      '  (KolOpl)'
      'values'
      '  (:KolOpl)')
    DeleteSQL.Strings = (
      'delete from RashodTara'
      'where'
      '  NaklNo = :OLD_NaklNo and'
      '  RasNo = :OLD_RasNo')
    Left = 336
    Top = 160
  end
end
