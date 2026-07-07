object fmSelectPostRet: TfmSelectPostRet
  Left = 92
  Top = 135
  BorderStyle = bsSingle
  Caption = #1057#1087#1080#1089#1086#1082' '#1086#1088#1075#1072#1085#1080#1079#1072#1094#1080#1081' '#1076#1083#1103' '#1074#1079#1072#1080#1084#1086#1079#1072#1095#1077#1090#1086#1074
  ClientHeight = 547
  ClientWidth = 694
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 120
  TextHeight = 17
  object Panel1: TPanel
    Left = 0
    Top = 50
    Width = 694
    Height = 431
    Align = alClient
    BevelWidth = 2
    TabOrder = 0
    object DBGridEh1: TDBGridEh
      Left = 2
      Top = 2
      Width = 690
      Height = 427
      Align = alClient
      DataSource = dsRetPost
      FooterColor = clWindow
      FooterFont.Charset = DEFAULT_CHARSET
      FooterFont.Color = clWindowText
      FooterFont.Height = -14
      FooterFont.Name = 'Microsoft Sans Serif'
      FooterFont.Style = []
      FooterRowCount = 1
      SumList.Active = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -14
      TitleFont.Name = 'Microsoft Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          EditButtons = <>
          FieldName = 'Name'
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
          Width = 380
        end
        item
          EditButtons = <>
          FieldName = 'SummaP'
          Footer.FieldName = 'SummaP'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1057#1091#1084#1084#1072' '#1087#1088#1080#1093#1086#1076#1085#1099#1093
          Width = 131
        end
        item
          EditButtons = <>
          FieldName = 'SummaR'
          Footer.FieldName = 'SummaR'
          Footer.ValueType = fvtSum
          Footers = <>
          Title.Alignment = taCenter
          Title.Caption = #1057#1091#1084#1084#1072' '#1088#1072#1089#1093#1086#1076#1085#1099#1093
          Width = 127
        end>
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 481
    Width = 694
    Height = 66
    Align = alBottom
    BevelWidth = 2
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 373
      Top = 20
      Width = 92
      Height = 30
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 0
      Kind = bkCancel
    end
    object BitBtn2: TBitBtn
      Left = 229
      Top = 20
      Width = 92
      Height = 30
      TabOrder = 1
      Kind = bkOK
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 694
    Height = 50
    Align = alTop
    BevelWidth = 2
    TabOrder = 2
    object Label1: TLabel
      Left = 30
      Top = 16
      Width = 78
      Height = 17
      Caption = #1058#1080#1087' '#1086#1087#1083#1072#1090#1099
    end
    object cbBuh: TComboBox
      Left = 112
      Top = 11
      Width = 155
      Height = 25
      Style = csDropDownList
      ItemHeight = 17
      TabOrder = 0
      OnChange = cbBuhChange
    end
  end
  object quRetPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Post.PostNo, Post.Name, Sum(SummaR) SummaR, Sum(SummaP) S' +
        'ummaP   '
      'FROM   Post,'
      
        '(SELECT  PostNo, Sum(NaklR.SummaDolg) SummaR, convert(float,0) S' +
        'ummaP'
      ' FROM  NaklR'
      ' WHERE NaklR.SummaDolg > 0 and'
      '       NaklR.Buh = :Buhs'
      ' GROUP BY PostNo'
      ' UNION ALL'
      
        ' SELECT  PostNo, convert(float,0) SummaR, Sum(NaklP.SummaDolg) S' +
        'ummaP'
      ' FROM  NaklP'
      ' WHERE NaklP.SummaDolg > 0 and'
      '       NaklP.Buh = :Buhs'
      ' GROUP BY PostNo) AS SS'
      'WHERE Post.PostNo = SS.PostNo '
      'GROUP BY  Post.PostNo,Post.Name '
      'HAVING Sum(SummaR) > 0 and Sum(SummaP) > 0'
      'ORDER BY Post.Name')
    Macros = <>
    Left = 64
    Top = 104
    ParamData = <
      item
        DataType = ftInteger
        Name = 'Buhs'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'Buhs'
        ParamType = ptInput
      end>
    object quRetPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quRetPostPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quRetPostSummaR: TFloatField
      FieldName = 'SummaR'
      DisplayFormat = '0.00'
    end
    object quRetPostSummaP: TFloatField
      FieldName = 'SummaP'
      DisplayFormat = '0.00'
    end
  end
  object dsRetPost: TDataSource
    DataSet = quRetPost
    Left = 120
    Top = 136
  end
  object quBuh: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'SELECT TipName'
      'FROM TipNakl'
      'ORDER BY TipNo')
    Macros = <>
    Left = 352
    Top = 104
    object quBuhTipName: TStringField
      FieldName = 'TipName'
      FixedChar = True
      Size = 6
    end
  end
end
