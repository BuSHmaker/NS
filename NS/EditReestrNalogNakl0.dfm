object fmEditReestrNalogNakl: TfmEditReestrNalogNakl
  Left = 155
  Top = 115
  Width = 429
  Height = 375
  Caption = #1056#1077#1077#1089#1090#1088
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 137
    Width = 421
    Height = 170
    Align = alClient
    DataSource = dsReestrNalogNaklD
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    PopupMenu = PopupMenu1
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 206
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 175
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 421
    Height = 137
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 0
    OnEnter = Panel1Enter
    OnExit = Panel1Exit
    object Label1: TLabel
      Left = 16
      Top = 8
      Width = 26
      Height = 13
      Caption = #1044#1072#1090#1072
    end
    object Label2: TLabel
      Left = 104
      Top = 8
      Width = 68
      Height = 13
      Caption = #8470' '#1085#1072#1082#1083#1072#1076#1085#1086#1081
    end
    object Label3: TLabel
      Left = 16
      Top = 48
      Width = 43
      Height = 13
      Caption = #1055#1072#1088#1090#1085#1077#1088
    end
    object Label4: TLabel
      Left = 200
      Top = 8
      Width = 76
      Height = 13
      Caption = #1058#1080#1087' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
    end
    object Label5: TLabel
      Left = 248
      Top = 48
      Width = 34
      Height = 13
      Caption = #1057#1091#1084#1084#1072
    end
    object Label6: TLabel
      Left = 336
      Top = 48
      Width = 61
      Height = 13
      Caption = #1057#1091#1084#1084#1072' '#1053#1044#1057
    end
    object Label7: TLabel
      Left = 16
      Top = 88
      Width = 19
      Height = 13
      Caption = #1058#1080#1087
    end
    object deDateReestr: TDBEdit
      Left = 16
      Top = 24
      Width = 73
      Height = 21
      AutoSelect = False
      DataField = 'DateReestr'
      DataSource = fmReestrNalogNakl.dsReestrNaklM
      TabOrder = 0
      OnExit = deDateReestrExit
    end
    object deNalogNakl: TDBEdit
      Left = 104
      Top = 24
      Width = 81
      Height = 21
      DataField = 'NalogNom'
      DataSource = fmReestrNalogNakl.dsReestrNaklM
      TabOrder = 1
    end
    object deNamePost: TDBEdit
      Left = 16
      Top = 64
      Width = 217
      Height = 21
      DataField = 'Name'
      DataSource = fmReestrNalogNakl.dsReestrNaklM
      ReadOnly = True
      TabOrder = 3
      OnDblClick = deNamePostDblClick
      OnEnter = deNamePostEnter
    end
    object lcTipDoc: TDBLookupComboBox
      Left = 200
      Top = 24
      Width = 169
      Height = 21
      DataField = 'TipDocName'
      DataSource = fmReestrNalogNakl.dsReestrNaklM
      TabOrder = 2
      OnExit = lcTipDocExit
    end
    object deSumma: TDBEdit
      Left = 248
      Top = 64
      Width = 73
      Height = 21
      TabStop = False
      DataField = 'Summa'
      DataSource = fmReestrNalogNakl.dsReestrNaklM
      ReadOnly = True
      TabOrder = 4
    end
    object deSummaNDS: TDBEdit
      Left = 336
      Top = 64
      Width = 73
      Height = 21
      TabStop = False
      DataField = 'SummaNDS'
      DataSource = fmReestrNalogNakl.dsReestrNaklM
      ReadOnly = True
      TabOrder = 5
    end
    object cbTipReestr: TRxDBComboBox
      Left = 16
      Top = 104
      Width = 145
      Height = 21
      Style = csDropDownList
      DataField = 'TipReestr'
      DataSource = fmReestrNalogNakl.dsReestrNaklM
      EnableValues = True
      ItemHeight = 13
      Items.Strings = (
        #1053#1072#1083#1086#1075#1086#1074#1072#1103
        #1050#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1072)
      TabOrder = 6
      Values.Strings = (
        '1'
        '2')
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 307
    Width = 421
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 224
      Top = 8
      Width = 75
      Height = 25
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
      Left = 312
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbPrint: TBitBtn
      Left = 112
      Top = 8
      Width = 75
      Height = 25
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
  object quReestrNalogNaklD: TRxQuery
    CachedUpdates = True
    AfterOpen = quReestrNalogNaklDAfterPost
    BeforePost = quReestrNalogNaklDBeforePost
    AfterPost = quReestrNalogNaklDAfterPost
    BeforeDelete = quReestrNalogNaklDBeforeDelete
    AfterDelete = quReestrNalogNaklDAfterPost
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select R.ReestrNo,R.DocNo,NaklP.DateNakl,(-NaklP.Summa) Summa,-C' +
        'ONVERT(Decimal(18,2),NaklP.Summa/6) SummaNDS,cast(NaklP.Nom as V' +
        'arChar(10)) Nom'
      'from ReestrNalogNaklD R,NaklP,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=1)          and'
      '      (NaklP.NaklNo=R.DocNo)                 and'
      '      (ReestrNalogNaklM.TipReestr=2)'
      'union all'
      
        'select R.ReestrNo,R.DocNo,NaklR.DateNakl,(NaklR.Summa+ISNULL(Nak' +
        'lR.SummaSaleTara,0)) Summa,CONVERT(Decimal(18,2),NaklR.Summa/6) ' +
        'SummaNDS,cast(NaklR.Nom as VarChar(10)) Nom'
      'from ReestrNalogNaklD R,NaklR,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=2)          and'
      '      (NaklR.NaklNo=R.DocNo)                 and'
      '      (ReestrNalogNaklM.TipReestr=1)       '
      'union all'
      
        'select R.ReestrNo,R.DocNo,NaklR.DateNakl,(-ISNULL(NaklR.SummaBre' +
        'ak,0)+ISNULL(NaklR.SummaAdd,0)-ISNULL(NaklR.SummaSub,0)) Summa,C' +
        'ONVERT(Decimal(18,2),(-ISNULL(NaklR.SummaBreak,0)+ISNULL(NaklR.S' +
        'ummaAdd,0)-ISNULL(NaklR.SummaSub,0))/6) SummaNDS,cast(NaklR.Nom ' +
        'as VarChar(10)) Nom'
      'from ReestrNalogNaklD R,NaklR,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=2)          and'
      '      (NaklR.NaklNo=R.DocNo)                 and'
      '      (ReestrNalogNaklM.TipReestr=2)'
      'union all'
      
        'select R.ReestrNo,R.DocNo,PlatP.DatePlat DateNakl,PlatP.Summa,CO' +
        'NVERT(Decimal(18,2),PlatP.Summa/6) SummaNDS,cast(PlatP.Nom as Va' +
        'rChar(10)) Nom'
      'from ReestrNalogNaklD R,PlatP,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=5)          and'
      '      (PlatP.Buh=2)                          and'
      '      (PlatP.PlatNo=R.DocNo)'
      'union all'
      
        'select R.ReestrNo,R.DocNo,PlatP.DatePlat DateNakl,PlatP.Summa,CO' +
        'NVERT(Decimal(18,2),PlatP.Summa/6) SummaNDS,cast(PlatP.Nom as Va' +
        'rChar(10)) Nom'
      'from ReestrNalogNaklD R,PlatP,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=3)          and'
      '      (PlatP.Buh=1)                          and'
      '      (PlatP.PlatNo=R.DocNo)'
      'union all'
      
        'select R.ReestrNo,R.DocNo,NaklRRet.DateNakl,-NaklRRet.SummaOut S' +
        'umma,-CONVERT(Decimal(18,2),NaklRRet.SummaOut/6) SummaNDS,cast(N' +
        'aklRRet.Nom as VarChar(10)) Nom'
      'from ReestrNalogNaklD R,NaklRRet,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (ReestrNalogNaklM.TipDocNo=11)         and'
      '      (NaklRRet.Buh<>3)                      and'
      '      (NaklRRet.NaklNo=R.DocNo)'
      ''
      ' '
      ' '
      ' '
      ' '
      ' '
      ' '
      ' ')
    UpdateObject = UpdateReestrNalogNaklD
    Macros = <>
    Left = 152
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
        Value = 10
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end>
    object quReestrNalogNaklDReestrNo: TIntegerField
      FieldName = 'ReestrNo'
    end
    object quReestrNalogNaklDNom: TStringField
      FieldName = 'Nom'
      Size = 10
    end
    object quReestrNalogNaklDDocNo: TIntegerField
      FieldName = 'DocNo'
    end
    object quReestrNalogNaklDDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quReestrNalogNaklDSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quReestrNalogNaklDSummaNDS: TBCDField
      FieldName = 'SummaNDS'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsReestrNalogNaklD: TDataSource
    DataSet = quReestrNalogNaklD
    Left = 152
    Top = 152
  end
  object UpdateReestrNalogNaklD: TUpdateSQL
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
    Top = 208
  end
  object frxDBReestrNalogNaklD: TfrxDBDataset
    UserName = 'frxDBReestrNalogNaklD'
    CloseDataSource = False
    DataSource = dsReestrNalogNaklD
    Left = 152
    Top = 256
  end
  object frxReport1: TfrxReport
    Version = '3.20'
    DotMatrixReport = False
    EngineOptions.MaxMemSize = 10000000
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    ReportOptions.CreateDate = 38734.648817870400000000
    ReportOptions.LastChange = 38811.525683460600000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    OnGetValue = frxReport1GetValue
    Left = 272
    Top = 144
    Datasets = <
      item
        DataSet = frxDBReestrNalogNaklD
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
          Width = 317.480520000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1057#1026#1056#1109#1056#1169#1056#176#1056#1030#1056#181#1057#8224#1057#1034':  [FirmName]')
        end
        object Memo4: TfrxMemoView
          Left = 351.496290000000000000
          Top = 34.015770000000010000
          Width = 359.055350000000000000
          Height = 18.897650000000000000
          Memo.UTF8 = (
            #1056#1119#1056#1109#1056#1108#1057#1107#1056#1111#1056#181#1057#8224#1057#1034':  [NamePost]')
        end
      end
      object MasterData1: TfrxMasterData
        Height = 18.897650000000000000
        Top = 222.992270000000000000
        Width = 718.110700000000000000
        DataSet = frxDBReestrNalogNaklD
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
  object quWork: TQuery
    DatabaseName = 'Base'
    Left = 344
    Top = 136
  end
  object quSummaReestr: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Summa,SummaNDS'
      'from  ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.TipDocNo=-1)'
      'union'
      
        'select -SUM(NaklP.Summa+CASE NaklP.TipTara WHEN 3 THEN ISNULL(Su' +
        'mmaTara,0) ELSE 0 END) Summa,-SUM((NaklP.Summa+CASE NaklP.TipTar' +
        'a WHEN 3 THEN ISNULL(SummaTara,0) ELSE 0 END)/6) SummaNDS'
      'from  ReestrNalogNaklD R,NaklP,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.TipDocNo=1)          and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (NaklP.NaklNo=R.DocNo)'
      'union'
      
        'select SUM(NaklR.Summa)+ISNULL(SUM(SummaSaleTara),0) Summa,SUM((' +
        'NaklR.Summa+ISNULL(SummaSaleTara,0))/6) SummaNDS'
      'from  ReestrNalogNaklD R,NaklR,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.TipDocNo=2)          and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (NaklR.NaklNo=R.DocNo)                 and'
      '      (ReestrNalogNaklM.TipReestr=1)'
      'union'
      
        'select SUM(ISNULL(NaklR.SummaAdd,0)-ISNULL(NaklR.SummaBreak,0)-I' +
        'SNULL(NaklR.SummaSub,0)) Summa,'
      
        '      SUM((ISNULL(NaklR.SummaAdd,0)-ISNULL(NaklR.SummaBreak,0)-I' +
        'SNULL(NaklR.SummaSub,0))/6) SummaNDS'
      'from  ReestrNalogNaklD R,NaklR,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.TipDocNo=2)          and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (NaklR.NaklNo=R.DocNo)                 and'
      '      (ReestrNalogNaklM.TipReestr=2)'
      'union'
      'select SUM(PlatP.Summa) Summa,SUM(PlatP.Summa/6) SummaNDS'
      'from  ReestrNalogNaklD R,PlatP,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.TipDocNo=5)          and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (PlatP.Buh=2)                          and'
      '      (PlatP.PlatNo=R.DocNo)'
      'union'
      'select SUM(PlatP.Summa) Summa,SUM(PlatP.Summa/6) SummaNDS'
      'from  ReestrNalogNaklD R,PlatP,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.TipDocNo=3)          and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (PlatP.Buh=1)                          and'
      '      (PlatP.PlatNo=R.DocNo)'
      'union'
      
        'select -SUM(NaklRRet.SummaOut) Summa,-SUM(NaklRRet.SummaOut/6) S' +
        'ummaNDS'
      'from  ReestrNalogNaklD R,NaklRRet,ReestrNalogNaklM'
      'where (ReestrNalogNaklM.ReestrNo=:ReestrNo)  and'
      '      (ReestrNalogNaklM.TipDocNo=11)         and'
      '      (ReestrNalogNaklM.ReestrNo=R.ReestrNo) and'
      '      (NaklRRet.Buh<>3)                      and'
      '      (NaklRRet.NaklNo=R.DocNo)'
      ''
      ' '
      ' '
      ' '
      ' ')
    Left = 48
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end
      item
        DataType = ftInteger
        Name = 'ReestrNo'
        ParamType = ptUnknown
      end>
    object quSummaReestrSumma: TBCDField
      FieldName = 'Summa'
      Precision = 32
      Size = 2
    end
    object quSummaReestrSummaNDS: TBCDField
      FieldName = 'SummaNDS'
      Precision = 32
      Size = 6
    end
  end
  object ActionList1: TActionList
    Left = 360
    Top = 208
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
    Left = 264
    Top = 256
    object N1: TMenuItem
      Action = acAddDoc
    end
    object N2: TMenuItem
      Action = acDelDoc
    end
  end
  object frxDBReestrNaklM: TfrxDBDataset
    UserName = 'frxDBReestrNaklM'
    CloseDataSource = False
    DataSet = fmReestrNalogNakl.quReestrNaklM
    Left = 48
    Top = 200
  end
end
