object fmTestSurPrice: TfmTestSurPrice
  Left = 457
  Top = 326
  Width = 562
  Height = 412
  Caption = #1055#1086#1076#1072#1088#1082#1080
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
  object Panel1: TPanel
    Left = 0
    Top = 337
    Width = 554
    Height = 41
    Align = alBottom
    TabOrder = 1
    object bbExit: TBitBtn
      Left = 432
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
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333377F3333333333000033334224333333333333
        337337F3333333330000333422224333333333333733337F3333333300003342
        222224333333333373333337F3333333000034222A22224333333337F337F333
        7F33333300003222A3A2224333333337F3737F337F33333300003A2A333A2224
        33333337F73337F337F33333000033A33333A222433333337333337F337F3333
        0000333333333A222433333333333337F337F33300003333333333A222433333
        333333337F337F33000033333333333A222433333333333337F337F300003333
        33333333A222433333333333337F337F00003333333333333A22433333333333
        3337F37F000033333333333333A223333333333333337F730000333333333333
        333A333333333333333337330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 554
    Height = 337
    Align = alClient
    DataSource = dsNaklR
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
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
        FieldName = 'NaklNo'
        Title.Caption = #1050#1086#1076
        Width = 53
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DateNakl'
        Title.Caption = #1044#1072#1090#1077
        Width = 59
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NamePost'
        Title.Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaBonus'
        Title.Caption = #1041#1086#1085#1091#1089
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaSurPrice'
        Title.Caption = #1055#1086#1076#1072#1088#1086#1082
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Delta'
        Title.Caption = #1056#1072#1079#1085#1080#1094#1072
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NamePostFirst'
        Title.Caption = ' '
        Visible = True
      end>
  end
  object quNaklR: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select NaklR.NaklNo,NaklR.DateNakl,NaklR.SummaBonus,NaklR.SummaS' +
        'urPrice,'
      '       NaklR.SummaBonus-NaklR.SummaSurPrice Delta,'
      '       P1.Name NamePost,P2.Name NamePostFirst'
      'from NaklR,Post P1,Post P2'
      'where (NaklR.PostNo=P1.PostNo) and'
      '      (NaklR.PostNoFirst=P2.PostNo) and'
      '      (NaklR.SummaSurPrice>NaklR.SummaBonus) and'
      '      %_where'
      'order by %_order'
      ''
      ' '
      ' ')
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
        Value = 'NaklNo'
      end>
    Left = 200
    Top = 64
    object quNaklRNaklNo: TIntegerField
      FieldName = 'NaklNo'
    end
    object quNaklRDateNakl: TDateTimeField
      FieldName = 'DateNakl'
    end
    object quNaklRSummaBonus: TBCDField
      FieldName = 'SummaBonus'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRSummaSurPrice: TBCDField
      FieldName = 'SummaSurPrice'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quNaklRNamePost: TStringField
      FieldName = 'NamePost'
      FixedChar = True
      Size = 30
    end
    object quNaklRNamePostFirst: TStringField
      FieldName = 'NamePostFirst'
      FixedChar = True
      Size = 30
    end
    object quNaklRDelta: TBCDField
      FieldName = 'Delta'
      DisplayFormat = '0.00'
      Precision = 19
      Size = 2
    end
  end
  object dsNaklR: TDataSource
    DataSet = quNaklR
    Left = 200
    Top = 120
  end
end
