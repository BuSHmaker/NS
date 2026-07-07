object fmSkidki: TfmSkidki
  Left = 124
  Top = 180
  Width = 596
  Height = 374
  Caption = #1057#1082#1080#1076#1082#1080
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
    Width = 588
    Height = 299
    Align = alClient
    DataSource = dsRashod
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = RxDBGrid1DblClick
    OnKeyDown = RxDBGrid1KeyDown
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NaklNo'
        Title.Caption = #1050#1086#1076
        Width = 58
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1072
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaBase'
        Title.Caption = #1057#1091#1084#1084#1072' '#1087#1086' '#1073#1072#1079#1077
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Summa'
        Title.Caption = #1057#1091#1084#1084#1072' '#1087#1086' '#1086#1090#1087#1091#1089#1082#1091
        Width = 102
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Percent_'
        Title.Caption = '% '#1089#1082#1080#1076#1082#1080
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NamePostFirst'
        Title.Caption = ' '
        Width = 0
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 299
    Width = 588
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbExit: TBitBtn
      Left = 472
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
    object bbPrint: TBitBtn
      Left = 352
      Top = 8
      Width = 75
      Height = 25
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
  end
  object quRashod: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Rashod.NaklNo,Sum(Kol*BasePrice) SummaBase,Sum(Kol*PriceO' +
        'ut) Summa,'
      
        '       (1-(Sum(Kol*PriceOut)/Sum(Kol*BasePrice)))*100 Percent_,N' +
        'aklR.DateNakl,'
      '       P1.Name,P2.Name NamePostFirst'
      
        'from Rashod,NaklR left outer join Post P1 on (P1.PostNo=NaklR.Po' +
        'stNo)'
      
        '                  left outer join Post P2 on (P2.PostNo=NaklR.Po' +
        'stNoFirst)'
      'where (Rashod.NaklNo=NaklR.NaklNo) and (%_where)'
      'group by Rashod.NaklNo,NaklR.DateNakl,P1.Name,P2.Name'
      'order by %_order')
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
        Value = 'DateNakl'
      end>
    Left = 216
    Top = 72
    object quRashodNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quRashodName: TStringField
      FieldName = 'Name'
      Size = 30
    end
    object quRashodNamePostFirst: TStringField
      FieldName = 'NamePostFirst'
      Size = 30
    end
    object quRashodSummaBase: TBCDField
      FieldName = 'SummaBase'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object quRashodSumma: TBCDField
      FieldName = 'Summa'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 9
    end
    object quRashodPercent_: TBCDField
      FieldName = 'Percent_'
      DisplayFormat = '0.00'
      Precision = 32
      Size = 6
    end
    object quRashodDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
  end
  object dsRashod: TDataSource
    DataSet = quRashod
    Left = 216
    Top = 128
  end
end
