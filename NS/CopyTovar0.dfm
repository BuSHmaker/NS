object fmCopyTovar: TfmCopyTovar
  Left = 112
  Top = 201
  Width = 696
  Height = 480
  Caption = #1050#1086#1087#1080#1088#1086#1074#1072#1085#1080#1077' '#1090#1086#1074#1072#1088#1086#1074
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -14
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 120
  TextHeight = 16
  object paBottom: TPanel
    Left = 0
    Top = 396
    Width = 688
    Height = 51
    Align = alBottom
    TabOrder = 0
    DesignSize = (
      688
      51)
    object bbOk: TBitBtn
      Left = 599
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
    object bbCancel: TBitBtn
      Left = 718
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
    Width = 688
    Height = 396
    Align = alClient
    DataSource = dsTovar
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    ClearSelection = False
    MultiSelect = True
    TitleButtons = True
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        Expanded = False
        FieldName = 'TovarNo'
        Title.Caption = #1050#1086#1076
        Width = 33
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VidName'
        Title.Caption = #1042#1080#1076
        Width = 91
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NameTovar'
        Title.Caption = #1053#1072#1080#1084#1077#1085#1086#1074#1072#1085#1080#1077
        Width = 208
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EdIzm'
        Title.Caption = #1077#1076'.'#1080#1079#1084
        Width = 42
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CompanyName'
        Title.Caption = #1055#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1100
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KolPerPak'
        Title.Caption = #1042' '#1103#1097#1080#1082#1077
        Width = 47
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Liters'
        Title.Caption = #1025#1084#1082'.('#1083')'
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BarCode'
        Title.Caption = #1064#1090#1088#1080#1093'-'#1082#1086#1076
        Width = 94
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Sertificat'
        Width = 103
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CodeUKT'
        Title.Caption = #1050#1086#1076' '#1059#1050#1058#1047#1045#1044
        Width = 100
        Visible = True
      end>
  end
  object quUnion: TQuery
    DatabaseName = 'UnionBase'
    SQL.Strings = (
      'select PointName, DataBaseName, ServerName'
      'from Points')
    Left = 80
    Top = 96
    object quUnionPointName: TStringField
      FieldName = 'PointName'
      Origin = 'UNIONBASE.Points.PointName'
      FixedChar = True
      Size = 50
    end
    object quUnionDataBaseName: TStringField
      FieldName = 'DataBaseName'
      Origin = 'UNIONBASE.Points.DataBaseName'
      FixedChar = True
      Size = 50
    end
    object quUnionServerName: TStringField
      FieldName = 'ServerName'
      Origin = 'UNIONBASE.Points.ServerName'
      FixedChar = True
      Size = 50
    end
  end
  object dbDatabase1: TDatabase
    DatabaseName = 'UnionBase'
    DriverName = 'MSSQL'
    KeepConnection = False
    LoginPrompt = False
    Params.Strings = (
      'DATABASE NAME=union_bir'
      'SERVER NAME=panibratov'
      'OPEN MODE=READ/WRITE'
      'SCHEMA CACHE SIZE=8'
      'BLOB EDIT LOGGING='
      'LANGDRIVER=ancyrr'
      'SQLQRYMODE='
      'SQLPASSTHRU MODE=SHARED AUTOCOMMIT'
      'DATE MODE=0'
      'SCHEMA CACHE TIME=-1'
      'MAX QUERY TIME=3600'
      'MAX ROWS=-1'
      'BATCH COUNT=200'
      'ENABLE SCHEMA CACHE=FALSE'
      'SCHEMA CACHE DIR='
      'HOST NAME='
      'APPLICATION NAME='
      'NATIONAL LANG NAME='
      'ENABLE BCD=TRUE'
      'TDS PACKET SIZE=4096'
      'BLOBS TO CACHE=64'
      'BLOB SIZE=32'
      'USER NAME='
      'PASSWORD=')
    SessionName = 'Default'
    BeforeConnect = dbDatabase1BeforeConnect
    Left = 163
    Top = 122
  end
  object quTovar: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Tovar.TovarNo,Tovar.NameTovar,Tovar.VidNo,Tovar.EdIzm,'
      
        '       Tovar.MonVidNo,Tovar.Liters,Tovar.NameCash,Tovar.KolPerPa' +
        'k,'
      
        '       Tovar.CompanyNo,VidTov.VidName,Company.CompanyName,Tovar.' +
        'Tip,'
      '       Tovar.MonVidNoTobaco,Tovar.KolPerPakCigaret,Tovar.Weight,'
      '       VidTov.Spirt,VidTov.IsTobaco, Tovar.NotBuy,'
      '       Tovar.Price0,Tovar.Price1,Tovar.Price3,Tovar.TipNDS,'
      
        '       Tovar.TimeLife,Tovar.BarCode,Tovar.Mulyazh, Tovar.Sertifi' +
        'cat, '
      
        '       Tovar.DateSertificat, KolPakOnTray, Tovar.MakeWeight,Tova' +
        'rGroup.TovarGroupName,'
      
        '       Tovar.TovarGroupNo, Tovar.Volume, Tovar.NameTovarFull, To' +
        'var.CodeUKT'
      'from Tovar left outer join VidTov on (VidTov.VidNo=Tovar.VidNo)'
      
        '           left outer join Company on (Company.CompanyNo=Tovar.C' +
        'ompanyNo) '
      
        '          left outer join TovarGroup on (TovarGroup.TovarGroupNo' +
        '=Tovar.TovarGroupNo)'
      'where %_where '
      'order by %_order'
      ''
      ' '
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
        Value = 'NameTovar'
      end>
    Left = 280
    Top = 72
    object quTovarTovarNo: TSmallintField
      FieldName = 'TovarNo'
    end
    object quTovarNameTovar: TStringField
      FieldName = 'NameTovar'
      FixedChar = True
      Size = 50
    end
    object quTovarVidNo: TSmallintField
      FieldName = 'VidNo'
    end
    object quTovarEdIzm: TStringField
      FieldName = 'EdIzm'
      FixedChar = True
      Size = 5
    end
    object quTovarMonVidNo: TSmallintField
      FieldName = 'MonVidNo'
    end
    object quTovarLiters: TBCDField
      FieldName = 'Liters'
      Precision = 18
      Size = 3
    end
    object quTovarNameCash: TStringField
      FieldName = 'NameCash'
      FixedChar = True
      Size = 14
    end
    object quTovarKolPerPak: TBCDField
      FieldName = 'KolPerPak'
      Precision = 10
      Size = 3
    end
    object quTovarCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
    object quTovarVidName: TStringField
      FieldName = 'VidName'
      FixedChar = True
      Size = 30
    end
    object quTovarCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quTovarTip: TSmallintField
      FieldName = 'Tip'
    end
    object quTovarMonVidNoTobaco: TSmallintField
      FieldName = 'MonVidNoTobaco'
    end
    object quTovarKolPerPakCigaret: TSmallintField
      FieldName = 'KolPerPakCigaret'
    end
    object quTovarWeight: TBCDField
      FieldName = 'Weight'
      Precision = 10
      Size = 3
    end
    object quTovarSpirt: TBooleanField
      FieldName = 'Spirt'
    end
    object quTovarIsTobaco: TBooleanField
      FieldName = 'IsTobaco'
    end
    object quTovarNotBuy: TBooleanField
      FieldName = 'NotBuy'
    end
    object quTovarPrice0: TBCDField
      FieldName = 'Price0'
      Precision = 10
      Size = 2
    end
    object quTovarPrice1: TBCDField
      FieldName = 'Price1'
      Precision = 10
      Size = 2
    end
    object quTovarPrice3: TBCDField
      FieldName = 'Price3'
      Precision = 10
      Size = 2
    end
    object quTovarTipNDS: TSmallintField
      FieldName = 'TipNDS'
    end
    object quTovarTimeLife: TBCDField
      FieldName = 'TimeLife'
      Precision = 10
      Size = 2
    end
    object quTovarBarCode: TStringField
      FieldName = 'BarCode'
      FixedChar = True
      Size = 30
    end
    object quTovarMulyazh: TBooleanField
      FieldName = 'Mulyazh'
    end
    object quTovarSertificat: TStringField
      FieldName = 'Sertificat'
      FixedChar = True
      Size = 60
    end
    object quTovarDateSertificat: TDateTimeField
      FieldName = 'DateSertificat'
    end
    object quTovarKolPakOnTray: TSmallintField
      FieldName = 'KolPakOnTray'
    end
    object quTovarMakeWeight: TBCDField
      FieldName = 'MakeWeight'
      Precision = 18
      Size = 3
    end
    object quTovarTovarGroupName: TStringField
      FieldName = 'TovarGroupName'
      FixedChar = True
      Size = 200
    end
    object quTovarTovarGroupNo: TIntegerField
      FieldName = 'TovarGroupNo'
    end
    object quTovarVolume: TFloatField
      FieldName = 'Volume'
    end
    object quTovarNameTovarFull: TStringField
      FieldName = 'NameTovarFull'
      FixedChar = True
      Size = 70
    end
    object quTovarCodeUKT: TStringField
      FieldName = 'CodeUKT'
      FixedChar = True
    end
  end
  object dsTovar: TDataSource
    DataSet = quTovar
    Left = 288
    Top = 152
  end
end
