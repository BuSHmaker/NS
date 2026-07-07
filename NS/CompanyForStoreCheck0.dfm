object fmCompanyForStoreCheck: TfmCompanyForStoreCheck
  Left = 291
  Top = 77
  Width = 401
  Height = 579
  Caption = #1041#1088#1077#1085#1076#1099' '#1076#1083#1103' '#1089#1090#1086#1088#1095#1077#1082#1072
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
  object Panel2: TPanel
    Left = 0
    Top = 511
    Width = 393
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 72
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
      Left = 216
      Top = 8
      Width = 75
      Height = 25
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
  end
  object RxDBGrid1: TRxDBGrid
    Left = 0
    Top = 0
    Width = 393
    Height = 511
    Align = alClient
    DataSource = dsCompany
    Options = [dgEditing, dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'CompanyName'
        ReadOnly = True
        Title.Caption = #1041#1088#1077#1085#1076
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Kol'
        Title.Caption = #1050#1086#1083'-'#1074#1086' '#1087#1086#1079#1080#1094#1080#1081' '#1085#1072' '#1090#1086#1095#1082#1077
        Width = 150
        Visible = True
      end>
  end
  object quCompany: TRxQuery
    CachedUpdates = True
    DatabaseName = 'Base'
    SQL.Strings = (
      'select Company.CompanyNo,CompanyName, Kol'
      
        'from StoreCheckD join Company on StoreCheckD.CompanyNo=Company.C' +
        'ompanyNo'
      'where NaklNo = :NaklNo'
      'union all '
      'select CompanyNo,CompanyName, null'
      'from Company'
      'where NotDiscount =1'
      
        ' and CompanyNo not in (select CompanyNo from StoreCheckD where N' +
        'aklNo = :NaklNo)'
      'order by CompanyName')
    UpdateObject = UpdateSQL1
    Macros = <>
    Left = 128
    Top = 144
    ParamData = <
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'NaklNo'
        ParamType = ptInput
      end>
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      FixedChar = True
    end
    object quCompanyKol: TIntegerField
      FieldName = 'Kol'
    end
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
    end
  end
  object dsCompany: TDataSource
    DataSet = quCompany
    Left = 128
    Top = 224
  end
  object UpdateSQL1: TUpdateSQL
    Left = 120
    Top = 296
  end
end
