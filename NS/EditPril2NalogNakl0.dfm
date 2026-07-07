object fmEditPril2NalogNakl: TfmEditPril2NalogNakl
  Left = 76
  Top = 207
  Width = 706
  Height = 459
  Caption = #1050#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1072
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 698
    Height = 119
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 34
      Height = 17
      Caption = #1044#1072#1090#1072
    end
    object Label2: TLabel
      Left = 128
      Top = 10
      Width = 117
      Height = 17
      Caption = #8470' '#1082#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080
    end
    object Label3: TLabel
      Left = 20
      Top = 59
      Width = 57
      Height = 17
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object Label4: TLabel
      Left = 325
      Top = 59
      Width = 42
      Height = 17
      Caption = #1057#1091#1084#1084#1072
    end
    object Label5: TLabel
      Left = 502
      Top = 59
      Width = 76
      Height = 17
      Caption = #1057#1091#1084#1084#1072' '#1053#1044#1057
    end
    object Label6: TLabel
      Left = 325
      Top = 10
      Width = 99
      Height = 17
      Caption = #1058#1080#1087' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
    end
    object deDateReestr: TDBEdit
      Left = 20
      Top = 30
      Width = 90
      Height = 25
      AutoSelect = False
      DataField = 'DateReestr'
      DataSource = fmPril2NalogNakl.dsNalogNaklM
      TabOrder = 0
    end
    object deNalogNakl: TDBEdit
      Left = 128
      Top = 30
      Width = 100
      Height = 25
      TabStop = False
      DataField = 'NalogNom'
      DataSource = fmPril2NalogNakl.dsNalogNaklM
      ReadOnly = True
      TabOrder = 1
    end
    object deNamePost: TDBEdit
      Left = 20
      Top = 79
      Width = 277
      Height = 25
      DataField = 'Name'
      DataSource = fmPril2NalogNakl.dsNalogNaklM
      TabOrder = 3
      OnDblClick = deNamePostDblClick
      OnEnter = deNamePostEnter
    end
    object deSumma: TDBEdit
      Left = 325
      Top = 79
      Width = 129
      Height = 25
      TabStop = False
      DataField = 'Summa'
      DataSource = fmPril2NalogNakl.dsNalogNaklM
      ReadOnly = True
      TabOrder = 4
    end
    object deSummaNDS: TDBEdit
      Left = 502
      Top = 79
      Width = 129
      Height = 25
      TabStop = False
      DataField = 'SummaNDS'
      DataSource = fmPril2NalogNakl.dsNalogNaklM
      ReadOnly = True
      TabOrder = 5
    end
    object lcTipDoc: TDBLookupComboBox
      Left = 325
      Top = 30
      Width = 208
      Height = 25
      DataField = 'TipDocName'
      DataSource = fmPril2NalogNakl.dsNalogNaklM
      TabOrder = 2
      OnEnter = lcTipDocEnter
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 376
    Width = 698
    Height = 50
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 276
      Top = 10
      Width = 92
      Height = 31
      Caption = 'OK'
      ModalResult = 1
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
    object BitBtn2: TBitBtn
      Left = 384
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbPrint: TBitBtn
      Left = 138
      Top = 10
      Width = 92
      Height = 31
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 2
      OnClick = bbPrintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0777777777777770888888888888888F077777777777
        7770888888888888888F0000000000000000FFFFFFFFFFFFFFFF0F7F7F7F7F7F
        7F70888888888888888F07F7F7F7F7F7F9F0888888888888888F0F7F7F7F7F7F
        7F708888888888888F8F0000000000000000888888888888888F3330FFFFFFFF
        03333338F3FFFF3F8F333330F0000F0F03333338F88883838F333330FFFFFFFF
        03333338F3FF3FFF8F333330F00F000003333338F883888883333330FFFF0FF0
        33333338F3FF8F3833333330F07F0F0333333338F8838F8333333330FFFF0033
        33333338FFFF8833333333300000033333333338888883333333}
      NumGlyphs = 2
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 119
    Width = 698
    Height = 257
    Align = alClient
    DataSource = dsNalogNaklD
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'NalogNom'
        Title.Caption = #8470' '#1085#1072#1083#1086#1075#1086#1074#1086#1081
        Width = 75
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'DateReestrNalog'
        ReadOnly = True
        Title.Caption = #1044#1072#1090#1072' '#1085#1072#1083#1086#1075#1086#1074#1086#1081
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RetNom'
        Title.Caption = #8470' '#1074#1086#1079#1074#1088#1072#1090#1072
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'DateRet'
        Title.Caption = #1044#1072#1090#1072' '#1074#1086#1079#1074#1088#1072#1090#1072
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        ReadOnly = True
        Title.Caption = #1053#1086#1084#1077#1088' '#1088'/'#1085
        Width = 80
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072' '#1088'/'#1085
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072' '#1082#1086#1088#1088#1077#1082#1090'.'
        Width = 110
        Visible = True
      end>
  end
  object quNalogNaklD: TRxQuery
    CachedUpdates = True
    AfterOpen = quNalogNaklDAfterPost
    BeforePost = quNalogNaklDBeforePost
    AfterPost = quNalogNaklDAfterPost
    BeforeDelete = quNalogNaklDBeforeDelete
    AfterDelete = quNalogNaklDAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select ReestrNo, NaklNo DocNo, NalogNom, DateReestrNalog, Nom, D' +
        'ateNakl, '
      '       '#39#39' RetNom, null DateRet, '#39#39' DocNo2,'
      '       SUM(Summa) Summa'
      'from '
      ' (select M.ReestrNo, NaklR.NaklNo, NaklR.Nom, NaklR.DateNakl,'
      
        '        SUM((-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAdd,' +
        '0))*PriceOut) Summa'
      ' from  ReestrNalogNaklM M,  ReestrNalogNaklD D, Rashod, NaklR'
      ' where M.ReestrNo = D.ReestrNo'
      '  and  M.ReestrNo = :ReestrNo'
      '  and  M.TipReestr = 2'
      '  and  M.TipDocNo = 2'
      '  and  D.DocNo = Rashod.NaklNo'
      '  and  NaklR.NaklNo = Rashod.NaklNo'
      ' group by M.ReestrNo, NaklR.NaklNo, NaklR.Nom, NaklR.DateNakl'
      ' union all'
      ' select M.ReestrNo, NaklR.NaklNo, NaklR.Nom, NaklR.DateNakl,'
      
        '        SUM((-ISNULL(KolBreak,0)-ISNULL(KolSub,0)+ISNULL(KolAdd,' +
        '0))*Price) Summa'
      
        ' from  ReestrNalogNaklM M,  ReestrNalogNaklD D, RashodTara, Nakl' +
        'R'
      ' where M.ReestrNo = D.ReestrNo'
      '  and  M.ReestrNo = :ReestrNo'
      '  and  M.TipReestr = 2'
      '  and  M.TipDocNo = 2'
      '  and  D.DocNo = RashodTara.NaklNo'
      '  and  NaklR.NaklNo = RashodTara.NaklNo'
      '  and  RashodTara.TipTara > 2'
      
        ' group by M.ReestrNo, NaklR.NaklNo, NaklR.Nom, NaklR.DateNakl) a' +
        's Q '
      '  left outer join '
      
        ' (select M.NalogNom, M.DateReestr DateReestrNalog, D.DocNo from ' +
        'ReestrNalogNaklM M,  ReestrNalogNaklD D where  M.ReestrNo = D.Re' +
        'estrNo and M.TipReestr=1) as W'
      '  on (Q.NaklNo = W.DocNo)    '
      
        'group by ReestrNo, NaklNo, NalogNom, DateReestrNalog, Nom,DateNa' +
        'kl'
      ''
      '----------------'
      'union all'
      
        'select ReestrNo, R.DocNo, NalogNom, DateReestrNalog, NaklRNom, N' +
        'aklRDate, '
      '       RetNom, DateRet, DocNo2,'
      '       SUM(Summa) Summa'
      'from'
      
        ' (select M.ReestrNo, NaklRRet.NaklNo DocNo, NaklR.Nom NaklRNom, ' +
        'NaklR.DateNakl NaklRDate,'
      
        '        NaklRRet.Nom RetNom, NaklRRet.DateNakl DateRet, NaklR.Na' +
        'klNo DocNo2,'
      '        -SUM(RashodRet.Kol*RashodRet.PriceOut) Summa'
      
        ' from ReestrNalogNaklM M,  ReestrNalogNaklD D, NaklRRet, RashodR' +
        'et, NaklR'
      ' where  M.ReestrNo = D.ReestrNo'
      '   and  M.ReestrNo = :ReestrNo'
      '   and  M.TipReestr = 2'
      '   and  M.TipDocNo = 11'
      '   and  D.DocNo = NaklRRet.NaklNo'
      '   and  NaklRRet.NaklNo = RashodRet.NaklNo'
      '   and  RashodRet.Rashod_NaklNo = NaklR.NaklNo'
      '   and  D.DocNo2 = NaklR.NaklNo'
      
        ' group by M.ReestrNo, NaklRRet.NaklNo , NaklR.Nom, NaklR.DateNak' +
        'l,'
      '        NaklRRet.Nom, NaklRRet.DateNakl, NaklR.NaklNo '
      ' union all'
      
        ' select M.ReestrNo, NaklRRet.NaklNo DocNo, NaklR.Nom NaklRNom, N' +
        'aklR.DateNakl NaklRDate,'
      
        '        NaklRRet.Nom RetNom, NaklRRet.DateNakl DateRet, NaklR.Na' +
        'klNo DocNo2,'
      '        -SUM(RashodTaraRet.Kol*RashodTaraRet.Price) Summa'
      
        ' from ReestrNalogNaklM M,  ReestrNalogNaklD D, NaklRRet, RashodT' +
        'araRet, NaklR'
      ' where  M.ReestrNo = D.ReestrNo'
      '   and  M.ReestrNo = :ReestrNo'
      '   and  M.TipReestr = 2'
      '   and  M.TipDocNo = 11'
      '   and  D.DocNo = NaklRRet.NaklNo'
      '   and  NaklRRet.NaklNo = RashodTaraRet.NaklNo'
      '   and  RashodTaraRet.RashodTara_NaklNo = NaklR.NaklNo'
      '   and  D.DocNo2 = NaklR.NaklNo'
      
        ' group by M.ReestrNo, NaklRRet.NaklNo , NaklR.Nom, NaklR.DateNak' +
        'l,'
      '        NaklRRet.Nom, NaklRRet.DateNakl, NaklR.NaklNo ) as R'
      ' left outer join '
      
        ' (select M.NalogNom, M.DateReestr DateReestrNalog, DocNo  from R' +
        'eestrNalogNaklM M,  ReestrNalogNaklD D where  M.ReestrNo = D.Ree' +
        'strNo and M.TipReestr=1) as T'
      '  on (R.DocNo2 = T.DocNo)    '
      
        'group by ReestrNo, R.DocNo, NalogNom, DateReestrNalog, NaklRNom,' +
        ' NaklRDate, '
      '       RetNom, DateRet, R.DocNo2'
      ''
      
        '----- '#1076#1083#1103' '#1089#1086#1074#1084#1077#1089#1090#1080#1084#1086#1089#1090#1080' '#1089' '#1087#1088#1077#1076#1099#1076#1091#1097#1080#1084#1080' '#1082#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1072#1084#1080' '#1082' '#1074#1086#1079#1074#1088#1072#1090#1072 +
        #1084
      'union all'
      'select M.ReestrNo, D.DocNo, '#39#39', null, null, null,'
      '       cast(NaklRRet.Nom as VarChar(10)), NaklRRet.DateNakl, '#39#39','
      '       -NaklRRet.SummaOut Summa'
      'from ReestrNalogNaklD D,NaklRRet,ReestrNalogNaklM M'
      'where M.ReestrNo=:ReestrNo'
      '   and  M.ReestrNo=D.ReestrNo'
      '   and  M.TipReestr = 2'
      '   and  M.TipDocNo=11'
      '   and  NaklRRet.NaklNo=D.DocNo'
      '   and  D.DocNo2 = 0'
      ''
      'order by DocNo, DocNo2'
      '')
    UpdateObject = UpdateNalogNaklD
    Macros = <>
    Left = 160
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end>
    object quNalogNaklDReestrNo: TIntegerField
      FieldName = 'ReestrNo'
    end
    object quNalogNaklDDocNo: TIntegerField
      FieldName = 'DocNo'
    end
    object quNalogNaklDNalogNom: TStringField
      FieldName = 'NalogNom'
      FixedChar = True
      Size = 10
    end
    object quNalogNaklDDateReestrNalog: TDateTimeField
      FieldName = 'DateReestrNalog'
    end
    object quNalogNaklDNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNalogNaklDDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNalogNaklDRetNom: TStringField
      FieldName = 'RetNom'
      FixedChar = True
      Size = 10
    end
    object quNalogNaklDDateRet: TDateTimeField
      FieldName = 'DateRet'
    end
    object quNalogNaklDDocNo2: TIntegerField
      FieldName = 'DocNo2'
    end
    object quNalogNaklDSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 5
    end
  end
  object dsNalogNaklD: TDataSource
    DataSet = quNalogNaklD
    Left = 160
    Top = 208
  end
  object UpdateNalogNaklD: TUpdateSQL
    ModifySQL.Strings = (
      'update ReestrNalogNaklD'
      'set'
      '  ReestrNo = :ReestrNo,'
      '  DocNo = :DocNo,'
      '  DocNo2 = :DocNo2'
      'where'
      '  ReestrNo = :OLD_ReestrNo and'
      '  DocNo = :OLD_DocNo and'
      '  DocNo2 = :OLD_DocNo2')
    InsertSQL.Strings = (
      'insert into ReestrNalogNaklD'
      '  (ReestrNo, DocNo, DocNo2)'
      'values'
      '  (:ReestrNo, :DocNo, :DocNo2)')
    DeleteSQL.Strings = (
      'delete from ReestrNalogNaklD'
      'where'
      '  ReestrNo = :OLD_ReestrNo and'
      '  DocNo = :OLD_DocNo and'
      '  DocNo2 = :OLD_DocNo2')
    Left = 160
    Top = 264
  end
  object ActionList1: TActionList
    Left = 472
    Top = 184
    object acAddDoc: TAction
      Caption = #1044#1086#1073#1072#1074#1080#1090#1100
      OnExecute = acAddDocExecute
    end
    object acDelDoc: TAction
      Caption = #1059#1076#1072#1083#1080#1090#1100
      OnExecute = acDelDocExecute
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 472
    Top = 248
    object N1: TMenuItem
      Action = acAddDoc
    end
    object N2: TMenuItem
      Action = acDelDoc
    end
  end
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 344
    Top = 168
  end
  object quSummaReestr: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(Summa) Summa, SUM(SummaNDS) SummaNDS'
      'from'
      ' ('
      
        ' select  -SUM((ISNULL(KolSub,0)+ISNULL(KolBreak,0)-ISNULL(KolAdd' +
        ',0))*  PriceOut) Summa,'
      
        '         -SUM((ISNULL(KolSub,0)+ISNULL(KolBreak,0)-ISNULL(KolAdd' +
        ',0))* (PriceOut-cast(PriceOut/(100+TipNDS.TipNDSValue)*100 as fl' +
        'oat))) SummaNDS'
      
        ' from   ReestrNalogNaklD ,NaklR, Rashod, ReestrNalogNaklM, TipND' +
        'S'
      ' where ReestrNalogNaklM.ReestrNo=:ReestrNo'
      '  and  ReestrNalogNaklM.ReestrNo=ReestrNalogNaklD.ReestrNo'
      '  and  ReestrNalogNaklM.TipDocNo=2'
      '  and  NaklR.NaklNo=ReestrNalogNaklD.DocNo'
      '  and  ReestrNalogNaklM.TipReestr=2'
      '  and  NaklR.NaklNo = Rashod.NaklNo'
      '  and  Rashod.TipNds = TipNDS.TipNDS'
      ' union all'
      
        ' select  -SUM((ISNULL(KolSub,0)+ISNULL(KolBreak,0)-ISNULL(KolAdd' +
        ',0))*  Price) Summa,'
      
        '         -SUM((ISNULL(KolSub,0)+ISNULL(KolBreak,0)-ISNULL(KolAdd' +
        ',0))* (Price-cast(Price/(100+TipNDS.TipNDSValue)*100 as float)))' +
        ' SummaNDS'
      
        ' from   ReestrNalogNaklD ,NaklR, RashodTara, ReestrNalogNaklM, T' +
        'ipNDS'
      ' where ReestrNalogNaklM.ReestrNo=:ReestrNo'
      '  and  ReestrNalogNaklM.ReestrNo=ReestrNalogNaklD.ReestrNo'
      '  and  ReestrNalogNaklM.TipDocNo=2'
      '  and  NaklR.NaklNo=ReestrNalogNaklD.DocNo'
      '  and  ReestrNalogNaklM.TipReestr=2'
      '  and  NaklR.NaklNo = RashodTara.NaklNo'
      '  and  RashodTara.TipNds = TipNDS.TipNDS'
      '  and  RashodTara.TipTara > 2'
      'union all'
      ' select -ISNULL(SUM(Kol*PriceOut),0) Summa,'
      
        '        -ISNULL(SUM(Kol* (PriceOut-cast(PriceOut/(100+TipNDS.Tip' +
        'NDSValue)*100 as float))),0) SummaNDS'
      ' from ReestrNalogNaklD D ,RashodRet, ReestrNalogNaklM M, TipNDS'
      ' where M.ReestrNo=:ReestrNo'
      '  and  M.ReestrNo=D.ReestrNo'
      '  and  M.TipDocNo=11'
      '  and  M.TipReestr=2'
      '  and  RashodRet.NaklNo=D.DocNo'
      '  and  RashodRet.Rashod_NaklNo = D.DocNo2'
      '  and  RashodRet.TipNds = TipNDS.TipNDS'
      ' union all'
      ' select -ISNULL(SUM(Kol*Price),0) Summa,'
      
        '        -ISNULL(SUM(Kol* (Price-cast(Price/(100+TipNDS.TipNDSVal' +
        'ue)*100 as float))),0) SummaNDS'
      
        ' from ReestrNalogNaklD D ,RashodTaraRet, ReestrNalogNaklM M, Tip' +
        'NDS'
      ' where M.ReestrNo=:ReestrNo'
      '  and  M.ReestrNo=D.ReestrNo'
      '  and  M.TipDocNo=11'
      '  and  M.TipReestr=2'
      '  and  RashodTaraRet.NaklNo=D.DocNo'
      '  and  RashodTaraRet.RashodTara_NaklNo = D.DocNo2'
      '  and  RashodTaraRet.TipNds = TipNDS.TipNDS'
      ' union all'
      ' select -ISNULL(SUM(Kol*PriceOut),0) Summa,'
      
        '        -ISNULL(SUM(Kol* (PriceOut-cast(PriceOut/(100+TipNDS.Tip' +
        'NDSValue)*100 as float))),0) SummaNDS'
      ' from ReestrNalogNaklD D ,RashodRet, ReestrNalogNaklM M, TipNDS'
      ' where M.ReestrNo=:ReestrNo'
      '  and  M.ReestrNo=D.ReestrNo'
      '  and  M.TipDocNo=11'
      '  and  M.TipReestr=2'
      '  and  RashodRet.NaklNo=D.DocNo'
      '  and  D.DocNo2 = 0'
      '  and  RashodRet.TipNds = TipNDS.TipNDS'
      ' union all'
      ' select -ISNULL(SUM(Kol*Price),0) Summa,'
      
        '        -ISNULL(SUM(Kol* (Price-cast(Price/(100+TipNDS.TipNDSVal' +
        'ue)*100 as float))),0) SummaNDS'
      
        ' from ReestrNalogNaklD D ,RashodTaraRet, ReestrNalogNaklM M, Tip' +
        'NDS'
      ' where M.ReestrNo=:ReestrNo'
      '  and  M.ReestrNo=D.ReestrNo'
      '  and  M.TipDocNo=11'
      '  and  M.TipReestr=2'
      '  and  RashodTaraRet.NaklNo=D.DocNo'
      '  and  D.DocNo2=0'
      '  and  RashodTaraRet.TipNds = TipNDS.TipNDS'
      ') as Q')
    Left = 48
    Top = 152
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptInput
      end>
    object quSummaReestrSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 5
    end
    object quSummaReestrSummaNDS: TFloatField
      FieldName = 'SummaNDS'
    end
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 40921.680677766210000000
    ReportOptions.LastChange = 40921.680677766210000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 320
    Top = 296
    Datasets = <>
    Variables = <>
    Style = <>
  end
end
