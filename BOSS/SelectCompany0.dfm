object fmSelectCompany: TfmSelectCompany
  Left = 221
  Top = 194
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1086#1088' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1081
  ClientHeight = 465
  ClientWidth = 440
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
    Top = 416
    Width = 440
    Height = 49
    Align = alBottom
    TabOrder = 1
    object bbCancel: TBitBtn
      Left = 325
      Top = 10
      Width = 92
      Height = 31
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbOk: TBitBtn
      Left = 226
      Top = 10
      Width = 93
      Height = 31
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
    object BitBtn1: TBitBtn
      Left = 20
      Top = 10
      Width = 80
      Height = 31
      Caption = #1043#1088#1091#1087#1087#1072' 1'
      TabOrder = 2
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 30
      Top = 59
      Width = 227
      Height = 31
      Caption = #1055#1086#1084#1077#1090#1080#1090#1100' '#1074#1089#1077#1093' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1081
      TabOrder = 3
      OnClick = BitBtn2Click
    end
    object BitBtn3: TBitBtn
      Left = 108
      Top = 10
      Width = 80
      Height = 31
      Caption = #1043#1088#1091#1087#1087#1072' 2'
      TabOrder = 4
      OnClick = BitBtn3Click
    end
  end
  object DBGridEh1: TDBGridEh
    Left = 0
    Top = 0
    Width = 440
    Height = 416
    Align = alClient
    DataSource = dsCompany
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -14
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -14
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnKeyDown = DBGridEh1KeyDown
    OnKeyPress = DBGridEh1KeyPress
    OnTitleBtnClick = DBGridEh1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'CompanyNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 80
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 267
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'IsBrand'
        Footers = <>
        Title.Caption = #1041#1088#1101#1085#1076
        Title.TitleButton = True
        Width = 48
      end>
  end
  object dsCompany: TDataSource
    DataSet = quCompany
    Left = 136
    Top = 112
  end
  object quCompany: TRxQuery
    DatabaseName = 'Base'
    SQL.Strings = (
      'select CompanyNo,CompanyName,IsBrand'
      'from Company'
      'where %_where'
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
        Value = 'IsBrand desc,CompanyName'
      end>
    Left = 136
    Top = 48
    object quCompanyCompanyNo: TSmallintField
      FieldName = 'CompanyNo'
      Origin = 'BASE.Company.CompanyNo'
    end
    object quCompanyCompanyName: TStringField
      FieldName = 'CompanyName'
      Origin = 'BASE.Company.CompanyName'
      FixedChar = True
    end
    object quCompanyIsBrand: TBooleanField
      FieldName = 'IsBrand'
      Origin = 'BASE.Company.IsBrand'
    end
  end
end
