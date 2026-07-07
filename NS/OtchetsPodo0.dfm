object fmOtchetsPodo: TfmOtchetsPodo
  Left = 200
  Top = 268
  Width = 574
  Height = 346
  Caption = #1054#1090#1095#1077#1090#1099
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
    Width = 566
    Height = 271
    Align = alClient
    DataSource = dsOtchets
    Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'DateClose'
        Title.Caption = #1044#1072#1090#1072
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Title.Caption = #8470
        Width = 46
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
        FieldName = 'SummaClose'
        Title.Caption = #1057#1091#1084#1084#1072
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Spravka'
        Title.Caption = #1057#1087#1088#1072#1074#1082#1072
        Width = 205
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 271
    Width = 566
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 456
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
  object quOtchets: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      
        'select Otchets.PlatNo,Otchets.Nom,Otchets.PostNo,Otchets.SummaCl' +
        'ose,'
      '       Otchets.DateClose,Otchets.Spravka,Post.Name'
      'from Otchets join Post on (Post.PostNo=Otchets.PostNo)'
      'where %_where '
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
        Value = 'DateClose'
      end>
    Left = 248
    Top = 32
    object quOtchetsPlatNo: TIntegerField
      FieldName = 'PlatNo'
      Origin = 'BASE.Otchets.PlatNo'
    end
    object quOtchetsNom: TIntegerField
      FieldName = 'Nom'
      Origin = 'BASE.Otchets.Nom'
    end
    object quOtchetsPostNo: TSmallintField
      FieldName = 'PostNo'
      Origin = 'BASE.Otchets.PostNo'
    end
    object quOtchetsSummaClose: TBCDField
      FieldName = 'SummaClose'
      Origin = 'BASE.Otchets.SummaClose'
      DisplayFormat = '0.00'
      Precision = 18
      Size = 2
    end
    object quOtchetsDateClose: TDateTimeField
      FieldName = 'DateClose'
      Origin = 'BASE.Otchets.DateClose'
      EditMask = '!99/99/0099;1;_'
    end
    object quOtchetsSpravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.Otchets.Spravka'
      FixedChar = True
      Size = 55
    end
    object quOtchetsName: TStringField
      FieldName = 'Name'
      Origin = 'BASE.Post.Name'
      FixedChar = True
      Size = 30
    end
  end
  object dsOtchets: TDataSource
    DataSet = quOtchets
    Left = 248
    Top = 88
  end
end
