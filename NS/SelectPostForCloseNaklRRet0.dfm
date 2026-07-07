object fmSelectPostForCloseNaklRRet: TfmSelectPostForCloseNaklRRet
  Left = 165
  Top = 227
  ActiveControl = RxDBGrid1
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1086#1088' '#1087#1072#1088#1090#1085#1077#1088#1086#1074' '#1076#1083#1103' '#1079#1072#1082#1088#1099#1090#1080#1103' '#1074#1086#1079#1074#1088#1072#1090#1086#1074
  ClientHeight = 474
  ClientWidth = 753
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
  object CoolBar1: TCoolBar
    Left = 0
    Top = 0
    Width = 753
    Height = 28
    AutoSize = True
    Bands = <
      item
        Control = ToolBar1
        ImageIndex = -1
        MinHeight = 24
        Width = 749
      end>
    object ToolBar1: TToolBar
      Left = 9
      Top = 0
      Width = 736
      Height = 24
      AutoSize = True
      Caption = 'ToolBar1'
      Flat = True
      Images = dmDataModule.ImageList1
      TabOrder = 0
      object ToolButton4: TToolButton
        Left = 0
        Top = 0
        Action = acOk
      end
      object ToolButton3: TToolButton
        Left = 23
        Top = 0
        Action = acCancel
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 455
    Width = 753
    Height = 19
    Panels = <>
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 28
    Width = 753
    Height = 427
    Align = alClient
    DataSource = dsPost
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'PostNo'
        Title.Caption = #1050#1086#1076
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Name'
        Title.Caption = #1055#1086#1082#1091#1087#1072#1090#1077#1083#1100
        Width = 240
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaR'
        Title.Caption = #1057#1091#1084#1084#1072' '#1088#1072#1089#1093'. '#1085#1072#1082#1083'.'
        Width = 130
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SummaP'
        Title.Caption = #1057#1091#1084#1084#1072' '#1074#1086#1079#1074#1088'. '#1085#1072#1082#1083'.'
        Visible = True
      end>
  end
  object ActionList1: TActionList
    Images = dmDataModule.ImageList1
    Left = 408
    Top = 120
    object acOk: TAction
      Caption = 'OK'
      ImageIndex = 32
      ShortCut = 13
      SecondaryShortCuts.Strings = (
        'Ctrl+Enter')
      OnExecute = acOkExecute
    end
    object acCancel: TAction
      Caption = #1054#1090#1084#1077#1085#1072
      ImageIndex = 33
      ShortCut = 27
      OnExecute = acCancelExecute
    end
  end
  object quPost: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'SELECT Post.PostNo, Post.Name, Sum(SummaR) SummaR, Sum(SummaP) S' +
        'ummaP   '
      'FROM   Post,'
      
        '(SELECT  PostNo, Sum(NaklR.SummaDolg) SummaR, convert(float,0) S' +
        'ummaP'
      ' FROM  NaklR'
      ' WHERE NaklR.SummaDolg > 0'
      ' GROUP BY PostNo'
      ' UNION ALL'
      
        ' SELECT  PostNo, convert(float,0) SummaR, Sum(NaklRRet.SummaDolg' +
        ') SummaP'
      ' FROM  NaklRRet'
      ' WHERE NaklRRet.SummaDolg > 0'
      ' GROUP BY PostNo) AS SS'
      'WHERE Post.PostNo = SS.PostNo'
      'GROUP BY  Post.PostNo,Post.Name'
      'HAVING Sum(SummaR) > 0 and Sum(SummaP) > 0'
      'ORDER BY Post.Name')
    Macros = <>
    Left = 208
    Top = 104
    object quPostPostNo: TSmallintField
      FieldName = 'PostNo'
    end
    object quPostName: TStringField
      FieldName = 'Name'
      FixedChar = True
      Size = 30
    end
    object quPostSummaR: TFloatField
      FieldName = 'SummaR'
      DisplayFormat = '0.00'
    end
    object quPostSummaP: TFloatField
      FieldName = 'SummaP'
      DisplayFormat = '0.00'
    end
  end
  object dsPost: TDataSource
    DataSet = quPost
    Left = 208
    Top = 160
  end
end
