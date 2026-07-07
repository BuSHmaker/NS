object fmEditNalogNakl: TfmEditNalogNakl
  Left = 127
  Top = 188
  BorderStyle = bsSingle
  Caption = #1053#1072#1083#1086#1075#1086#1074#1072#1103' '#1085#1072#1082#1083#1072#1076#1085#1072#1103
  ClientHeight = 322
  ClientWidth = 502
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 502
    Height = 91
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 15
      Top = 8
      Width = 26
      Height = 13
      Caption = #1044#1072#1090#1072
    end
    object Label2: TLabel
      Left = 98
      Top = 8
      Width = 67
      Height = 13
      Caption = #8470' '#1085#1072#1083#1086#1075#1086#1074#1086#1081
    end
    object Label3: TLabel
      Left = 15
      Top = 45
      Width = 43
      Height = 13
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object Label4: TLabel
      Left = 249
      Top = 45
      Width = 34
      Height = 13
      Caption = #1057#1091#1084#1084#1072
    end
    object Label5: TLabel
      Left = 369
      Top = 45
      Width = 61
      Height = 13
      Caption = #1057#1091#1084#1084#1072' '#1053#1044#1057
    end
    object deDateReestr: TDBEdit
      Left = 15
      Top = 23
      Width = 69
      Height = 21
      AutoSelect = False
      DataField = 'DateReestr'
      DataSource = fmNalogNakl.dsNalogNaklM
      TabOrder = 0
    end
    object deNalogNakl: TDBEdit
      Left = 98
      Top = 23
      Width = 76
      Height = 21
      TabStop = False
      DataField = 'NalogNom'
      DataSource = fmNalogNakl.dsNalogNaklM
      ReadOnly = True
      TabOrder = 1
    end
    object deNamePost: TDBEdit
      Left = 15
      Top = 60
      Width = 212
      Height = 21
      DataField = 'Name'
      DataSource = fmNalogNakl.dsNalogNaklM
      TabOrder = 2
      OnDblClick = deNamePostDblClick
      OnEnter = deNamePostEnter
    end
    object deSumma: TDBEdit
      Left = 249
      Top = 60
      Width = 98
      Height = 21
      TabStop = False
      DataField = 'Summa'
      DataSource = fmNalogNakl.dsNalogNaklM
      ReadOnly = True
      TabOrder = 3
    end
    object deSummaNDS: TDBEdit
      Left = 369
      Top = 60
      Width = 99
      Height = 21
      TabStop = False
      DataField = 'SummaNDS'
      DataSource = fmNalogNakl.dsNalogNaklM
      ReadOnly = True
      TabOrder = 4
    end
    object DBCheckBox1: TDBCheckBox
      Left = 249
      Top = 23
      Width = 91
      Height = 15
      Caption = #1057#1074#1086#1076#1085#1072#1103
      DataField = 'IsSvod'
      DataSource = fmNalogNakl.dsNalogNaklM
      TabOrder = 5
      ValueChecked = 'True'
      ValueUnchecked = 'False'
      OnEnter = DBCheckBox1Enter
    end
    object deDateRetBegin: TDBEdit
      Left = 317
      Top = 23
      Width = 68
      Height = 21
      AutoSelect = False
      DataField = 'DateSvodBegin'
      DataSource = fmNalogNakl.dsNalogNaklM
      TabOrder = 6
      OnEnter = deDateRetBeginEnter
    end
    object deDateRetEnd: TDBEdit
      Left = 399
      Top = 23
      Width = 69
      Height = 21
      AutoSelect = False
      DataField = 'DateSvodEnd'
      DataSource = fmNalogNakl.dsNalogNaklM
      TabOrder = 7
      OnEnter = deDateRetEndEnter
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 283
    Width = 502
    Height = 39
    Align = alBottom
    TabOrder = 2
    object bbPrint: TBitBtn
      Left = 106
      Top = 8
      Width = 70
      Height = 23
      Caption = #1055#1077#1095#1072#1090#1100
      TabOrder = 1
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
    object BitBtn1: TBitBtn
      Left = 211
      Top = 8
      Width = 70
      Height = 23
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
      Left = 294
      Top = 8
      Width = 70
      Height = 23
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 2
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 91
    Width = 502
    Height = 192
    Align = alClient
    DataSource = dsNalogNaklD
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'DateNakl'
        ReadOnly = True
        Title.Caption = #1044#1072#1090#1072
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DocNo'
        ReadOnly = True
        Title.Caption = #1050#1086#1076
        Width = 100
        Visible = True
      end
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'Nom'
        ReadOnly = True
        Title.Caption = #8470' '
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        ReadOnly = True
        Title.Caption = #1057#1091#1084#1084#1072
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
      
        'select ReestrNo, DocNo, DateNakl,Nom,SUM(Summa) Summa, SUM(Summa' +
        'NDS) SummaNDS'
      'from'
      ' ('
      
        #9' select D.ReestrNo, D.DocNo, NaklR.DateNakl, cast(NaklR.Nom as ' +
        'VarChar(10)) Nom,'
      '      CASE WHEN M.DateReestr >= dbo.[DayChangeCalcSumNaklR]()'
      #9#9#9#9' THEN SUM(Rashod.KolFull*Rashod.PriceOut)'
      #9#9#9#9' ELSE SUM(Rashod.Kol    *Rashod.PriceOut)'
      #9#9#9'END Summa,   '
      #9#9#9'CASE WHEN M.DateReestr >= dbo.[DayChangeCalcSumNaklR]()'
      
        #9#9#9#9' THEN SUM(Rashod.KolFull* (Rashod.PriceOut-cast(Rashod.Price' +
        'Out/(100+TipNDS.TipNDSValue)*100 as float)) )'
      
        #9#9#9#9' ELSE SUM(Rashod.Kol    * (Rashod.PriceOut-cast(Rashod.Price' +
        'Out/(100+TipNDS.TipNDSValue)*100 as float)) )'
      #9#9#9'END SummaNDS   '
      
        #9' from  ReestrNalogNaklD D ,NaklR,  ReestrNalogNaklM M, TipNDS, ' +
        'Rashod'
      #9' where M.ReestrNo= :ReestrNo                 '
      #9'  and  M.ReestrNo=D.ReestrNo '
      #9'  and  M.TipDocNo=2                         '
      #9'  and  NaklR.NaklNo=D.DocNo                 '
      #9'  and  M.TipReestr=1                        '
      #9'  and  NaklR.NaklNo = Rashod.NaklNo                        '
      #9'  and  Rashod.TipNds = TipNDS.TipNDS'
      #9'  and  M.IsSvod = 0'
      
        #9' group by  M.IsSvod, M.DateReestr, D.ReestrNo, D.DocNo, NaklR.D' +
        'ateNakl, NaklR.Nom'
      #9' union all'
      
        #9' select D.ReestrNo, D.DocNo, NaklR.DateNakl, cast(NaklR.Nom as ' +
        'VarChar(10)) Nom,'
      '         CASE WHEN RashodTara.TipTara = 3'
      
        #9'             THEN CASE WHEN M.DateReestr >= dbo.[DayChangeCalcS' +
        'umNaklR]()'
      #9#9#9#9'           THEN SUM(RashodTara.KolFull*RashodTara.Price)'
      #9#9#9#9'           ELSE SUM(RashodTara.Kol    *RashodTara.Price)'
      #9#9#9#9'       END'
      #9#9#9#9' ELSE SUM(RashodTara.KolFull*RashodTara.Price)'
      #9#9#9'END Summa,'
      #9#9#9'CASE WHEN RashodTara.TipTara = 3'
      
        #9#9#9#9' THEN CASE WHEN M.DateReestr >= dbo.[DayChangeCalcSumNaklR](' +
        ')'
      
        #9#9#9#9#9#9'   THEN SUM(RashodTara.KolFull * (Price-cast(Price/(100+Ti' +
        'pNDS.TipNDSValue)*100 as float)))'
      
        #9#9#9#9#9#9'   ELSE SUM(RashodTara.Kol     * (Price-cast(Price/(100+Ti' +
        'pNDS.TipNDSValue)*100 as float)))'
      #9#9#9#9#9'   END'
      #9#9#9#9' ELSE 0'
      #9#9#9' END SummaNDS'
      
        #9' from   ReestrNalogNaklD D,NaklR, RashodTara, ReestrNalogNaklM ' +
        'M, TipNDS'
      #9' where M.ReestrNo=:ReestrNo'
      #9'  and  M.ReestrNo=D.ReestrNo'
      #9'  and  M.TipDocNo=2'
      #9'  and  NaklR.NaklNo=D.DocNo'
      #9'  and  M.TipReestr=1'
      #9'  and  NaklR.NaklNo = RashodTara.NaklNo'
      #9'  and  RashodTara.TipNds = TipNDS.TipNDS'
      #9'  and  M.IsSvod = 0'
      
        #9' group by M.IsSvod, M.DateReestr, RashodTara.TipTara,D.ReestrNo' +
        ', D.DocNo, NaklR.DateNakl, NaklR.Nom'
      ''
      '   union all     /*'#1089#1074#1086#1076#1085#1099#1077' '#1085#1072#1083#1086#1075#1086#1074#1099#1077' '#1088#1072#1089#1093#1086#1076' '#1090#1086#1074#1072#1088#1072'*/'
      
        '   select D.ReestrNo, D.DocNo, NaklR.DateNakl, cast(NaklR.Nom as' +
        ' VarChar(10)) Nom,'
      '          SUM(Rashod.KolFull * Rashod.PriceOut) Summa,'
      
        '          SUM(Rashod.KolFull *(Rashod.PriceOut-cast(Rashod.Price' +
        'Out/(100+TipNDS.TipNDSValue)*100 as float))) SummaNDS'
      
        '   from   ReestrNalogNaklD D ,NaklR,  ReestrNalogNaklM M, TipNDS' +
        ', Rashod'
      '   where M.ReestrNo=:ReestrNo'
      '    and  M.ReestrNo=D.ReestrNo'
      '    and  M.TipDocNo=2'
      '    and  NaklR.NaklNo=D.DocNo'
      '    and  M.TipReestr=1'
      '    and  NaklR.NaklNo = Rashod.NaklNo'
      '    and  Rashod.TipNds = TipNDS.TipNDS'
      '    and  M.IsSvod = 1'
      
        '   group by  M.IsSvod, NaklR.DateNakl,D.ReestrNo, D.DocNo,  Nakl' +
        'R.Nom'
      ''
      '   union all   '
      
        '   select D.ReestrNo, D.DocNo, NaklR.DateNakl, cast(NaklR.Nom as' +
        ' VarChar(10)) Nom,'
      '          -SUM(RashodRet.Kol *  RashodRet.PriceOut) Summa,'
      
        '          -SUM(RashodRet.Kol * (RashodRet.PriceOut-cast(RashodRe' +
        't.PriceOut/(100+TipNDS.TipNDSValue)*100 as float))) SummaNDS'
      
        '   from NaklR join Rashod             on NaklR.NaklNo = Rashod.N' +
        'aklNo'
      '              join ReestrNalogNaklD D on NaklR.NaklNo = D.DocNo'
      '              join ReestrNalogNaklM M on M.ReestrNo = D.ReestrNo'
      
        '              join RashodRet          on (RashodRet.Rashod_NaklN' +
        'o = Rashod.NaklNo and RashodRet.Rashod_RasNo = Rashod.RasNo)'
      
        '              join NaklRRet           on (RashodRet.NaklNo = Nak' +
        'lRRet.NaklNo and NaklRRet.DateNakl between DateSvodBegin and Dat' +
        'eSvodEnd)'
      
        '              join TipNDS             on RashodRet.TipNds = TipN' +
        'DS.TipNDS'
      '   where M.ReestrNo=:ReestrNo'
      '    and  M.TipDocNo=2'
      '    and  M.TipReestr=1'
      '    and  M.IsSvod = 1'
      
        '   group by  M.IsSvod, NaklR.DateNakl,D.ReestrNo, D.DocNo,  Nakl' +
        'R.Nom'
      ''
      #9' union all   '
      
        #9' select D.ReestrNo, D.DocNo, NaklR.DateNakl, cast(NaklR.Nom as ' +
        'VarChar(10)) Nom,'
      '          SUM(RashodTara.KolFull * RashodTara.Price) Summa,'
      
        '   '#9#9#9'  SUM(RashodTara.KolFull* (RashodTara.Price-cast(RashodTar' +
        'a.Price/(100+TipNDS.TipNDSValue)*100 as float)))'#9' SummaNDS'
      
        #9' from   ReestrNalogNaklD D,NaklR, ReestrNalogNaklM M, TipNDS, R' +
        'ashodTara'
      #9' where M.ReestrNo=:ReestrNo'
      #9'  and  M.ReestrNo=D.ReestrNo'
      #9'  and  M.TipDocNo=2'
      #9'  and  NaklR.NaklNo=D.DocNo'
      #9'  and  M.TipReestr=1'
      #9'  and  NaklR.NaklNo = RashodTara.NaklNo'
      #9'  and  RashodTara.TipNds = TipNDS.TipNDS   '
      #9'  and  M.IsSvod = 1  '
      #9'  and  RashodTara.TipTara = 3'
      
        #9' group by M.IsSvod, NaklR.DateNakl, RashodTara.TipTara, D.Reest' +
        'rNo, D.DocNo,NaklR.Nom'
      ''
      '   union all  '
      
        '   select D.ReestrNo, D.DocNo, NaklR.DateNakl, cast(NaklR.Nom as' +
        ' VarChar(10)) Nom,'
      '          -SUM(RashodTaraRet.Kol *  RashodTaraRet.Price) Summa,'
      
        '          -SUM(RashodTaraRet.Kol * (RashodTaraRet.Price-cast(Ras' +
        'hodTaraRet.Price/(100+TipNDS.TipNDSValue)*100 as float))) SummaN' +
        'DS'
      
        '   from NaklR join RashodTara         on NaklR.NaklNo = RashodTa' +
        'ra.NaklNo'
      '              join ReestrNalogNaklD D on NaklR.NaklNo = D.DocNo'
      '              join ReestrNalogNaklM M on M.ReestrNo = D.ReestrNo'
      
        '              join RashodTaraRet      on (RashodTaraRet.RashodTa' +
        'ra_NaklNo = RashodTara.NaklNo and RashodTaraRet.RashodTara_RasNo' +
        ' = RashodTara.RasNo)'
      
        '              join NaklRRet           on (RashodTaraRet.NaklNo =' +
        ' NaklRRet.NaklNo and NaklRRet.DateNakl between DateSvodBegin and' +
        ' DateSvodEnd)'
      
        '              join TipNDS             on RashodTaraRet.TipNds = ' +
        'TipNDS.TipNDS'
      '   where M.ReestrNo=:ReestrNo'
      #9'   and  M.TipDocNo=2'
      #9'   and  M.TipReestr=1'
      #9'   and  M.IsSvod = 1'
      '     and  RashodTaraRet.TipTara = 3'
      
        #9' group by  M.IsSvod, NaklR.DateNakl,D.ReestrNo, D.DocNo,  NaklR' +
        '.Nom'
      ''
      ''
      ' ) as Q'
      ' group by ReestrNo, DocNo, DateNakl,Nom'
      ' order by ReestrNo, DocNo, DateNakl,Nom')
    UpdateObject = UpdateNalogNaklD
    Macros = <>
    Left = 152
    Top = 144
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
    object quNalogNaklDReestrNo: TIntegerField
      FieldName = 'ReestrNo'
    end
    object quNalogNaklDDocNo: TIntegerField
      FieldName = 'DocNo'
    end
    object quNalogNaklDDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNalogNaklDNom: TStringField
      FieldName = 'Nom'
      FixedChar = True
      Size = 10
    end
    object quNalogNaklDSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 5
    end
    object quNalogNaklDSummaNDS: TFloatField
      FieldName = 'SummaNDS'
    end
  end
  object dsNalogNaklD: TDataSource
    DataSet = quNalogNaklD
    Left = 152
    Top = 200
  end
  object UpdateNalogNaklD: TUpdateSQL
    ModifySQL.Strings = (
      'update ReestrNalogNaklD'
      'set'
      '  ReestrNo = :ReestrNo,'
      '  DocNo = :DocNo'
      'where'
      '  ReestrNo = :OLD_ReestrNo and'
      '  DocNo = :OLD_DocNo')
    InsertSQL.Strings = (
      'insert into ReestrNalogNaklD'
      '  (ReestrNo, DocNo)'
      'values'
      '  (:ReestrNo, :DocNo)')
    DeleteSQL.Strings = (
      'delete from ReestrNalogNaklD'
      'where'
      '  ReestrNo = :OLD_ReestrNo and'
      '  DocNo = :OLD_DocNo')
    Left = 152
    Top = 256
  end
  object ActionList1: TActionList
    Left = 488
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
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 256
    Top = 144
  end
  object PopupMenu1: TPopupMenu
    Left = 488
    Top = 248
    object N1: TMenuItem
      Action = acAddDoc
    end
    object N2: TMenuItem
      Action = acDelDoc
    end
  end
  object quSummaReestr: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select SUM(Summa) Summa, SUM(SummaNDS) SummaNDS'
      'from'
      ' ('
      
        #9' select  CASE WHEN ReestrNalogNaklM.DateReestr >= dbo.[DayChang' +
        'eCalcSumNaklR]()'
      #9#9#9#9' THEN SUM(Rashod.KolFull*Rashod.PriceOut)'
      #9#9#9#9' ELSE SUM(Rashod.Kol    *Rashod.PriceOut)'
      #9#9#9'END Summa,   '
      
        #9#9#9'CASE WHEN ReestrNalogNaklM.DateReestr >= dbo.[DayChangeCalcSu' +
        'mNaklR]()'
      
        #9#9#9#9' THEN SUM(Rashod.KolFull* (Rashod.PriceOut-cast(Rashod.Price' +
        'Out/(100+TipNDS.TipNDSValue)*100 as float)) )'
      
        #9#9#9#9' ELSE SUM(Rashod.Kol    * (Rashod.PriceOut-cast(Rashod.Price' +
        'Out/(100+TipNDS.TipNDSValue)*100 as float)) )'
      #9#9#9'END SummaNDS   '
      
        #9' from   ReestrNalogNaklD ,NaklR,  ReestrNalogNaklM, TipNDS, Ras' +
        'hod'
      #9' where ReestrNalogNaklM.ReestrNo=:ReestrNo                 '
      #9'  and  ReestrNalogNaklM.ReestrNo=ReestrNalogNaklD.ReestrNo '
      #9'  and  ReestrNalogNaklM.TipDocNo=2                         '
      #9'  and  NaklR.NaklNo=ReestrNalogNaklD.DocNo                 '
      #9'  and  ReestrNalogNaklM.TipReestr=1                        '
      #9'  and  NaklR.NaklNo = Rashod.NaklNo                        '
      #9'  and  Rashod.TipNds = TipNDS.TipNDS'
      #9'  and  ReestrNalogNaklM.IsSvod = 0'
      #9' group by  ReestrNalogNaklM.IsSvod, ReestrNalogNaklM.DateReestr'
      #9' union all'
      #9' select CASE WHEN RashodTara.TipTara = 3'
      
        #9'             THEN CASE WHEN ReestrNalogNaklM.DateReestr >= dbo.' +
        '[DayChangeCalcSumNaklR]()'
      #9#9#9#9'           THEN SUM(RashodTara.KolFull*RashodTara.Price)'
      #9#9#9#9'           ELSE SUM(RashodTara.Kol    *RashodTara.Price)'
      #9#9#9#9'       END'
      #9#9#9#9' ELSE SUM(RashodTara.KolFull*RashodTara.Price)          '
      #9#9#9'END Summa,'
      #9#9#9'CASE WHEN RashodTara.TipTara = 3 '
      
        #9#9#9#9' THEN CASE WHEN ReestrNalogNaklM.DateReestr >= dbo.[DayChang' +
        'eCalcSumNaklR]()'
      
        #9#9#9#9#9#9'   THEN SUM(RashodTara.KolFull * (Price-cast(Price/(100+Ti' +
        'pNDS.TipNDSValue)*100 as float)))'
      
        #9#9#9#9#9#9'   ELSE SUM(RashodTara.Kol     * (Price-cast(Price/(100+Ti' +
        'pNDS.TipNDSValue)*100 as float)))'
      #9#9#9#9#9'   END    '
      #9#9#9#9' ELSE 0'
      #9#9#9' END SummaNDS        '
      
        #9' from   ReestrNalogNaklD ,NaklR, RashodTara, ReestrNalogNaklM, ' +
        'TipNDS'
      #9' where ReestrNalogNaklM.ReestrNo=:ReestrNo                 '
      #9'  and  ReestrNalogNaklM.ReestrNo=ReestrNalogNaklD.ReestrNo '
      #9'  and  ReestrNalogNaklM.TipDocNo=2                         '
      #9'  and  NaklR.NaklNo=ReestrNalogNaklD.DocNo                 '
      #9'  and  ReestrNalogNaklM.TipReestr=1                        '
      #9'  and  NaklR.NaklNo = RashodTara.NaklNo                    '
      #9'  and  RashodTara.TipNds = TipNDS.TipNDS   '
      #9'  and  ReestrNalogNaklM.IsSvod = 0                '
      
        #9' group by ReestrNalogNaklM.IsSvod, ReestrNalogNaklM.DateReestr,' +
        ' RashodTara.TipTara'
      ''
      ''
      '   union all'
      ' '#9' select SUM(Rashod.KolFull * Rashod.PriceOut) Summa,'
      
        '          SUM(Rashod.KolFull *(Rashod.PriceOut-cast(Rashod.Price' +
        'Out/(100+TipNDS.TipNDSValue)*100 as float))) SummaNDS'
      
        #9' from   ReestrNalogNaklD ,NaklR,  ReestrNalogNaklM, TipNDS, Ras' +
        'hod'
      #9' where ReestrNalogNaklM.ReestrNo=:ReestrNo'
      #9'  and  ReestrNalogNaklM.ReestrNo=ReestrNalogNaklD.ReestrNo'
      #9'  and  ReestrNalogNaklM.TipDocNo=2'
      #9'  and  NaklR.NaklNo=ReestrNalogNaklD.DocNo'
      #9'  and  ReestrNalogNaklM.TipReestr=1'
      #9'  and  NaklR.NaklNo = Rashod.NaklNo'
      #9'  and  Rashod.TipNds = TipNDS.TipNDS'
      #9'  and  ReestrNalogNaklM.IsSvod = 1'
      ''
      #9' union all'
      #9' select SUM(RashodTara.KolFull *  RashodTara.Price)'#9' Summa,'
      
        #9#9#9'    SUM(RashodTara.KolFull * (RashodTara.Price-cast(RashodTar' +
        'a.Price/(100+TipNDS.TipNDSValue)*100 as float)))'#9' SummaNDS'
      
        #9' from   ReestrNalogNaklD ,NaklR, ReestrNalogNaklM, TipNDS, Rash' +
        'odTara'
      #9' where ReestrNalogNaklM.ReestrNo=:ReestrNo'
      #9'  and  ReestrNalogNaklM.ReestrNo=ReestrNalogNaklD.ReestrNo'
      #9'  and  ReestrNalogNaklM.TipDocNo=2'
      #9'  and  NaklR.NaklNo=ReestrNalogNaklD.DocNo'
      #9'  and  ReestrNalogNaklM.TipReestr=1'
      #9'  and  NaklR.NaklNo = RashodTara.NaklNo'
      #9'  and  RashodTara.TipNds = TipNDS.TipNDS'
      #9'  and  ReestrNalogNaklM.IsSvod = 1'
      #9'  and  RashodTara.TipTara = 3'
      ''
      '   union all'
      '   select -SUM(RashodRet.Kol *  RashodRet.PriceOut) Summa,'
      
        '          -SUM(RashodRet.Kol * (RashodRet.PriceOut-cast(RashodRe' +
        't.PriceOut/(100+TipNDS.TipNDSValue)*100 as float))) SummaNDS'
      
        '   from NaklR join Rashod             on NaklR.NaklNo = Rashod.N' +
        'aklNo'
      '              join ReestrNalogNaklD D on NaklR.NaklNo = D.DocNo'
      '              join ReestrNalogNaklM M on M.ReestrNo = D.ReestrNo'
      
        '              join RashodRet          on (RashodRet.Rashod_NaklN' +
        'o = Rashod.NaklNo and RashodRet.Rashod_RasNo = Rashod.RasNo)'
      
        '              join NaklRRet           on (RashodRet.NaklNo = Nak' +
        'lRRet.NaklNo and NaklRRet.DateNakl between DateSvodBegin and Dat' +
        'eSvodEnd)'
      
        '              join TipNDS             on RashodRet.TipNds = TipN' +
        'DS.TipNDS'
      '   where M.ReestrNo=:ReestrNo'
      '    and  M.TipDocNo=2'
      '    and  M.TipReestr=1'
      '    and  M.IsSvod = 1'
      ''
      '   union all  '
      '   select -SUM(RashodTaraRet.Kol *  RashodTaraRet.Price) Summa,'
      
        '          -SUM(RashodTaraRet.Kol * (RashodTaraRet.Price-cast(Ras' +
        'hodTaraRet.Price/(100+TipNDS.TipNDSValue)*100 as float))) SummaN' +
        'DS'
      
        '   from NaklR join RashodTara         on NaklR.NaklNo = RashodTa' +
        'ra.NaklNo'
      '              join ReestrNalogNaklD D on NaklR.NaklNo = D.DocNo'
      '              join ReestrNalogNaklM M on M.ReestrNo = D.ReestrNo'
      
        '              join RashodTaraRet      on (RashodTaraRet.RashodTa' +
        'ra_NaklNo = RashodTara.NaklNo and RashodTaraRet.RashodTara_RasNo' +
        ' = RashodTara.RasNo)'
      
        '              join NaklRRet           on (RashodTaraRet.NaklNo =' +
        ' NaklRRet.NaklNo and NaklRRet.DateNakl between DateSvodBegin and' +
        ' DateSvodEnd)'
      
        '              join TipNDS             on RashodTaraRet.TipNds = ' +
        'TipNDS.TipNDS'
      '   where M.ReestrNo=:ReestrNo'
      #9'   and  M.TipDocNo=2'
      #9'   and  M.TipReestr=1'
      #9'   and  M.IsSvod = 1'
      '     and  RashodTaraRet.TipTara = 3'
      ''
      ''
      ' ) as Q')
    Left = 48
    Top = 144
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
  object frxDBReestrNaklM: TfrxDBDataset
    UserName = 'frxDBReestrNaklM'
    CloseDataSource = False
    FieldAliases.Strings = (
      'ReestrNo=ReestrNo'
      'NalogNom=NalogNom'
      'DateReestr=DateReestr'
      'PostNo=PostNo'
      'Name=Name'
      'TipDocNo=TipDocNo'
      'Summa=Summa'
      'SummaNDS=SummaNDS'
      'IsExport=IsExport'
      'IsCorrect=IsCorrect'
      'TipReestr=TipReestr'
      'UserNo=UserNo'
      'DateInsert=DateInsert')
    DataSource = fmNalogNakl.dsNalogNaklM
    Left = 368
    Top = 240
  end
  object frxDBReestrNaklD: TfrxDBDataset
    UserName = 'frxDBReestrNalogNaklD'
    CloseDataSource = False
    DataSet = quNalogNaklD
    Left = 368
    Top = 296
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38734.648817870400000000
    ReportOptions.LastChange = 41033.481901666680000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 368
    Top = 184
    Datasets = <
      item
        DataSet = frxDBReestrNaklD
        DataSetName = 'frxDBReestrNalogNaklD'
      end
      item
        DataSet = frxDBReestrNaklM
        DataSetName = 'frxDBReestrNaklM'
      end>
    Variables = <>
    Style = <>
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object ReportTitle1: TfrxReportTitle
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 3.779530000000001000
          Width = 706.772110000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8 = (
            
              #1056#1119#1056#181#1057#1026#1056#181#1056#187#1057#8211#1056#1108' '#1056#1169#1056#1109#1056#1108#1057#1107#1056#1112#1056#181#1056#1029#1057#8218#1057#8211#1056#1030' '#1056#1169#1056#1109' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1056#1109#1057#8212' '#1056#1029 +
              #1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1056#1109#1057#8212' '#1074#8222#8211'  [frxDBReestrNaklM."NalogNom"]  '#1056#1030#1057#8211#1056#1169'  [fr' +
              'xDBReestrNaklM."DateReestr"]')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 11.338590000000000000
          Top = 34.015770000000010000
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#1030#1056#181#1057#8224#1057#1034':  [FirmName]')
        end
        object Memo4: TfrxMemoView
          Left = 11.338590000000000000
          Top = 60.472479999999990000
          Width = 699.213050000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034':  [NamePost]')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        DataSet = frxDBReestrNaklD
        DataSetName = 'frxDBReestrNalogNaklD'
        RowCount = 0
        object Memo9: TfrxMemoView
          Left = 3.779530000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[Line#]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBReestrNalogNaklD."Nom"]')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 147.401670000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            '[frxDBReestrNalogNaklD."DateNakl"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 249.448980000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBReestrNalogNaklD."Summa"]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 351.496290000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[frxDBReestrNalogNaklD."SummaNDS"]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        Height = 18.897650000000000000
        Top = 143.622140000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Width = 49.133890000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1111'/'#1056#1111)
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Left = 52.913420000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1074#8222#8211' '#1056#1169#1056#1109#1056#1108'.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 147.401670000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#8221#1056#176#1057#8218#1056#176)
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 249.448980000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#176)
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 351.496290000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8 = (
            #1056#1038#1057#1107#1056#1112#1056#176' '#1056#1119#1056#8221#1056#8217)
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        Height = 117.165430000000000000
        Top = 302.362400000000000000
        Width = 718.110700000000000000
        object Memo14: TfrxMemoView
          Left = 3.779530000000000000
          Width = 245.669450000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          Memo.UTF8 = (
            #1056#160#1056#176#1056#183#1056#1109#1056#1112':')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 249.448980000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMMA]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 351.496290000000000000
          Width = 102.047310000000000000
          Height = 18.897650000000000000
          DisplayFormat.DecimalSeparator = ','
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SUMMANDS]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 7.559060000000000000
          Top = 34.015769999999970000
          Width = 362.834880000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            
              #1056#1119#1057#8211#1056#1169#1056#1111#1056#1105#1057#1027' '#1057#8211' '#1056#1111#1057#1026#1057#8211#1056#183#1056#1030#1057#8240#1056#1105#1056#181' '#1056#1109#1057#1027#1056#1109#1056#177#1056#1105', '#1057#1039#1056#1108#1056#176' '#1057#1027#1056#1108#1056#187#1056#176#1056#187#1056#176 +
              ' '#1056#1111#1056#1109#1056#1169#1056#176#1057#8218#1056#1108#1056#1109#1056#1030#1057#1107' '#1056#1029#1056#176#1056#1108#1056#187#1056#176#1056#1169#1056#1029#1057#1107)
        end
        object Memo18: TfrxMemoView
          Left = 377.953000000000000000
          Top = 34.015769999999970000
          Width = 283.464750000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8 = (
            '[SotrudName]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 22.677180000000000000
          Top = 79.370130000000010000
          Width = 34.015770000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1114'.'#1056#1119'.')
        end
      end
    end
  end
end
