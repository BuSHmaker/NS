object fmSelNaklForReestrPril: TfmSelNaklForReestrPril
  Left = 84
  Top = 182
  Width = 749
  Height = 410
  Caption = #1050#1086#1088#1088#1077#1082#1090#1080#1088#1086#1074#1082#1080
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
    Top = 327
    Width = 741
    Height = 50
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      741
      50)
    object BitBtn1: TBitBtn
      Left = 238
      Top = 10
      Width = 93
      Height = 31
      Anchors = [akTop, akRight]
      Caption = 'OK'
      Default = True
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
      Left = 431
      Top = 10
      Width = 92
      Height = 31
      Anchors = [akTop, akRight]
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 741
    Height = 327
    Align = alClient
    DataSource = dsNaklR
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NalogNom'
        Title.Caption = #8470' '#1085#1072#1083#1086#1075'.'
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateReestr'
        Title.Caption = #1044#1072#1090#1072' '#1085#1072#1083#1086#1075'.'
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
        Expanded = False
        FieldName = 'DateRet'
        Title.Caption = #1044#1072#1090#1072' '#1074#1086#1079#1074#1088#1072#1090#1072
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470' '#1088#1072#1089#1093#1086#1076#1085#1086#1081
        Width = 90
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072' '#1088#1072#1089#1093#1086#1076#1085#1086#1081
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 100
        Visible = True
      end>
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select M.NalogNom, M.DateReestr, '#39#39' RetNom, null DateRet, '#39#39' Ret' +
        'No, NaklR.Nom, NaklR.DateNakl, NaklR.NaklNo,'
      '       NaklR.Summa+ISNULL(NaklR.SummaTara,0) Summa  '
      'from ReestrNalogNaklM M, ReestrNalogNaklD D, NaklR'
      'where M.ReestrNo = D.ReestrNo'
      ' and  M.PostNo = :PostNo'
      ' and  M.TipReestr = 1'
      ' and  :TipDoc = 2'
      ' and  D.DocNo = NaklR.NaklNo'
      ' and  M.DateReestr between :DateBegin and :DateEnd'
      ' and  M.DateReestr < dbo.[DayChangeCalcSumNaklR]()'
      
        ' and  ISNULL(NaklR.SummaBreak,0)+ISNULL(NaklR.SummaSub,0)+ISNULL' +
        '(NaklR.SummaAdd,0) <> 0'
      
        ' and  NaklR.NaklNo not in (select DocNo from ReestrNalogNaklM M,' +
        ' ReestrNalogNaklD D'
      
        '                                           where M.ReestrNo = D.' +
        'ReestrNo'
      
        '                                               and M.TipReestr =' +
        ' 2'
      
        '                                               and M.TipDocNo  =' +
        ' 2)'
      'union all'
      
        'select M.NalogNom, M.DateReestr, NaklRRet.Nom, NaklRRet.DateNakl' +
        ', NaklRRet.NaklNo, NaklR.Nom, NaklR.DateNakl, NaklR.NaklNo,'
      '       SUM(RashodRet.Kol*RashodRet.PriceOut) Summa  '
      
        'from ReestrNalogNaklM M, ReestrNalogNaklD D, NaklRRet, RashodRet' +
        ', NaklR'
      'where M.ReestrNo = D.ReestrNo'
      ' and  M.PostNo = :PostNo'
      ' and  M.TipReestr = 1'
      ' and  :TipDoc = 11'
      ' and  D.DocNo = NaklR.NaklNo'
      ' and  NaklR.NaklNo = RashodRet.Rashod_NaklNo'
      ' and  RashodRet.NaklNo = NaklRRet.NaklNo'
      ' and  NaklRRet.DateNakl between :DateBegin and :DateEnd'
      
        ' and  not EXISTS(select * from ReestrNalogNaklM M, ReestrNalogNa' +
        'klD D'
      '                 where M.ReestrNo = D.ReestrNo'
      '                  and  M.TipReestr = 2'
      '                  and  M.TipDocNo  = 11'
      '                  and  D.DocNo = NaklRRet.NaklNo'
      '                  and  D.DocNo2 = NaklR.NaklNo)'
      
        ' and  not EXISTS(select * from ReestrNalogNaklM M, ReestrNalogNa' +
        'klD D'
      '                 where M.ReestrNo = D.ReestrNo'
      '                  and  M.TipReestr = 2'
      '                  and  M.TipDocNo  = 11'
      '                  and  D.DocNo = NaklRRet.NaklNo'
      '                  and  D.DocNo2 = 0)'
      
        'group by M.NalogNom, M.DateReestr, NaklRRet.Nom, NaklRRet.DateNa' +
        'kl, NaklRRet.NaklNo, NaklR.Nom, NaklR.DateNakl, NaklR.NaklNo'
      'order by %_order')
    Macros = <
      item
        DataType = ftString
        Name = '_order'
        ParamType = ptInput
        Value = 'M.NalogNom, RetNo, NaklR.NaklNo '
      end>
    Left = 312
    Top = 72
    ParamData = <
      item
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TipDoc'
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
        DataType = ftInteger
        Name = 'PostNo'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TipDoc'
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
      end>
    object quNaklRNalogNom: TStringField
      FieldName = 'NalogNom'
      FixedChar = True
      Size = 10
    end
    object quNaklRDateReestr: TDateTimeField
      FieldName = 'DateReestr'
    end
    object quNaklRRetNom: TStringField
      FieldName = 'RetNom'
      FixedChar = True
      Size = 10
    end
    object quNaklRDateRet: TDateTimeField
      FieldName = 'DateRet'
    end
    object quNaklRRetNo: TIntegerField
      FieldName = 'RetNo'
    end
    object quNaklRNom: TIntegerField
      FieldName = 'Nom'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklRSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
  end
  object dsNaklR: TDataSource
    DataSet = quNaklR
    Left = 312
    Top = 136
  end
end
