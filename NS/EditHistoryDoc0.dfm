object fmEditHistoryDoc: TfmEditHistoryDoc
  Left = 145
  Top = 166
  BorderStyle = bsSingle
  Caption = #1048#1089#1090#1086#1088#1080#1103' '#1076#1086#1082#1091#1084#1077#1085#1090#1072
  ClientHeight = 452
  ClientWidth = 782
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 120
  TextHeight = 17
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 70
    Width = 782
    Height = 332
    Align = alClient
    DataSource = dsHistoryDoc
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'DateTimeInsert'
        Title.Caption = #1044#1072#1090#1072'-'#1074#1088#1077#1084#1103
        Width = 145
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Spravka'
        Title.Caption = #1054#1087#1080#1089#1072#1085#1080#1077
        Width = 640
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'UserName'
        Title.Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
        Width = 170
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 402
    Width = 782
    Height = 50
    Align = alBottom
    TabOrder = 0
    object bbExit: TBitBtn
      Left = 335
      Top = 10
      Width = 92
      Height = 31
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 782
    Height = 70
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 2
    object Label1: TLabel
      Left = 20
      Top = 10
      Width = 48
      Height = 17
      Caption = #1057#1086#1079#1076#1072#1085
    end
    object Label2: TLabel
      Left = 207
      Top = 10
      Width = 93
      Height = 17
      Caption = #1055#1086#1083#1100#1079#1086#1074#1072#1090#1077#1083#1100
    end
    object deDateInsert: TDBEdit
      Left = 20
      Top = 30
      Width = 149
      Height = 25
      DataField = 'DateInsert'
      DataSource = dsDoc
      TabOrder = 0
    end
    object deUserName: TDBEdit
      Left = 207
      Top = 30
      Width = 149
      Height = 25
      DataField = 'UserName'
      DataSource = dsDoc
      TabOrder = 1
    end
  end
  object quHistoryDoc1: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select HistoryNo,TipDoc,DocNo,Spravka,DateTimeInsert,'
      '       Users.UserName'
      
        'from HistoryDoc left outer join Users on HistoryDoc.UserNo=Users' +
        '.UserNo'
      'where (TipDoc in :TipDoc) and'
      '          (DocNo=:DocNo)'
      'order by DateTimeInsert,HistoryNo'
      ' '
      ' '
      ' ')
    Left = 136
    Top = 80
    ParamData = <
      item
        DataType = ftString
        Name = 'TipDoc'
        ParamType = ptInput
        Value = '(2)'
      end
      item
        DataType = ftInteger
        Name = 'DocNo'
        ParamType = ptInput
        Value = '41225'
      end>
    object quHistoryDoc1HistoryNo: TAutoIncField
      FieldName = 'HistoryNo'
      Origin = 'BASE.HistoryDoc.HistoryNo'
    end
    object quHistoryDoc1TipDoc: TSmallintField
      FieldName = 'TipDoc'
      Origin = 'BASE.HistoryDoc.TipDoc'
    end
    object quHistoryDoc1DocNo: TIntegerField
      FieldName = 'DocNo'
      Origin = 'BASE.HistoryDoc.DocNo'
    end
    object quHistoryDoc1Spravka: TStringField
      FieldName = 'Spravka'
      Origin = 'BASE.HistoryDoc.Spravka'
      FixedChar = True
      Size = 100
    end
    object quHistoryDoc1DateTimeInsert: TDateTimeField
      FieldName = 'DateTimeInsert'
      Origin = 'BASE.HistoryDoc.DateTimeInsert'
    end
    object quHistoryDoc1UserName: TStringField
      FieldName = 'UserName'
      Origin = 'BASE.Users.UserName'
      FixedChar = True
    end
  end
  object dsHistoryDoc: TDataSource
    DataSet = quHistoryDoc
    Left = 384
    Top = 176
  end
  object quDoc: TQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select NaklP.DateInsert,Users.UserName'
      'from NaklP,Users'
      'where (NaklP.UserNo=Users.UserNo) and'
      '      (NaklP.NaklNo=:NaklNo)'
      ' '
      ' '
      ' '
      ' ')
    Left = 272
    Top = 88
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
        Value = '41225'
      end>
    object quDocDateInsert: TDateTimeField
      FieldName = 'DateInsert'
      Origin = 'BASE.NaklP.DateInsert'
    end
    object quDocUserName: TStringField
      FieldName = 'UserName'
      Origin = 'BASE.Users.UserName'
      FixedChar = True
    end
  end
  object dsDoc: TDataSource
    DataSet = quDoc
    Left = 272
    Top = 144
  end
  object quHistoryDoc: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select HistoryNo,TipDoc,DocNo,Spravka,DateTimeInsert,'
      '       Users.UserName'
      
        'from HistoryDoc left outer join Users on HistoryDoc.UserNo=Users' +
        '.UserNo'
      'where (TipDoc in %_TipDoc) and'
      '          (DocNo=:DocNo)         and'
      '          (ISNULL(TipProgram,1) = 1)'
      'UNION ALL'
      'select HistoryNo,TipDoc,DocNo,Spravka,DateTimeInsert,'
      '       UsersKassa.UserName'
      
        'from HistoryDoc left outer join UsersKassa on HistoryDoc.UserNo=' +
        'UsersKassa.UserNo'
      'where (TipDoc in %_TipDoc) and'
      '          (DocNo=:DocNo)         and'
      '          (ISNULL(TipProgram,1) = 2)'
      ''
      'order by DateTimeInsert,HistoryNo')
    Macros = <
      item
        DataType = ftString
        Name = '_TipDoc'
        ParamType = ptInput
        Value = '(1)'
      end>
    Left = 392
    Top = 120
    ParamData = <
      item
        DataType = ftInteger
        Name = 'DocNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'DocNo'
        ParamType = ptInput
      end>
  end
end
