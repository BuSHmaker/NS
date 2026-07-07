object fmSelectCompany: TfmSelectCompany
  Left = 1026
  Top = 128
  BorderStyle = bsSingle
  Caption = #1042#1099#1073#1086#1088' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1081
  ClientHeight = 491
  ClientWidth = 336
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Microsoft Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 437
    Width = 336
    Height = 38
    Align = alCustom
    TabOrder = 1
    object bbCancel: TBitBtn
      Left = 257
      Top = 8
      Width = 70
      Height = 23
      Caption = #1054#1090#1084#1077#1085#1072
      TabOrder = 1
      Kind = bkCancel
    end
    object bbOk: TBitBtn
      Left = 181
      Top = 8
      Width = 71
      Height = 23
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
      Left = 7
      Top = 8
      Width = 50
      Height = 23
      Caption = #1043#1088#1091#1087#1087#1072' 1'
      TabOrder = 2
      OnClick = BitBtn1Click
    end
    object BitBtn2: TBitBtn
      Left = 23
      Top = 45
      Width = 174
      Height = 24
      Caption = #1055#1086#1084#1077#1090#1080#1090#1100' '#1074#1089#1077#1093' '#1087#1088#1086#1080#1079#1074#1086#1076#1080#1090#1077#1083#1077#1081
      TabOrder = 3
      OnClick = BitBtn2Click
    end
    object BitBtn3: TBitBtn
      Left = 59
      Top = 8
      Width = 54
      Height = 23
      Caption = #1043#1088#1091#1087#1087#1072' 2'
      TabOrder = 4
      OnClick = BitBtn3Click
    end
    object Filter: TEdit
      Left = 120
      Top = 8
      Width = 57
      Height = 21
      Hint = 
        #1042#1099#1073#1088#1072#1090#1100' '#1092#1080#1083#1100#1090#1088#1086#1084' '#1087#1086' '#1085#1072#1095#1072#1083#1100#1085#1099#1084' '#1089#1080#1084#1074#1086#1083#1072#1084'.'#13#1053#1091#1078#1085#1086' '#1074#1074#1077#1089#1090#1080' 1-'#1081' '#1089#1080#1084#1074#1086#1083' ' +
        #1085#1072#1079#1074#1072#1085#1080#1103', '#1086#1089#1090#1072#1085#1091#1090#1100#1089#1103' '#1090#1086#1083#1100#1082#1086' '#1085#1072#1079#1074#1072#1085#1080#1103' '#1085#1072#1095#1080#1085#1072#1102#1097#1080#1077#1089#1103' '#1085#1072' '#1074#1074#1077#1076#1105#1085#1085#1099#1081' '#1089 +
        #1080#1084#1074#1086#1083'. '#1047#1072#1090#1077#1084' 2-'#1081' '#1080' '#1090'. '#1076'.'#13#1057#1087#1077#1094#1080#1072#1083#1100#1085#1099#1077' '#1087#1086#1076#1089#1090#1072#1085#1086#1074#1086#1095#1085#1099#1077' '#1089#1080#1084#1074#1086#1083#1099':'#13'_ '#8212 +
        ' '#1086#1079#1085#1072#1095#1072#1077#1090' '#1089#1090#1088#1086#1075#1086' '#1086#1076#1080#1085' '#1083#1102#1073#1086#1081' '#1089#1080#1084#1074#1086#1083'.'#13'[] '#8212' '#1091#1082#1072#1079#1099#1074#1072#1077#1090' '#1076#1080#1072#1087#1072#1079#1086#1085' '#1080#1083#1080' ' +
        #1085#1072#1073#1086#1088' '#1089#1080#1084#1074#1086#1083#1086#1074#13'[^] '#8212' '#1086#1079#1085#1072#1095#1072#1077#1090' '#1083#1102#1073#1086#1081' '#1089#1080#1084#1074#1086#1083', '#1082#1088#1086#1084#1077' '#1091#1082#1072#1079#1072#1085#1085#1099#1093' '#1074' '#1089#1082 +
        #1086#1073#1082#1072#1093#13#1053#1072#1087#1088#1080#1084#1077#1088':'#13'[89] '#8212' '#1074#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077' '#1085#1072#1095#1080#1085#1072#1102#1097#1080#1077#1089#1103' '#1085#1072' 8 '#1080' 9'#13'[2-5] ' +
        #8212' '#1074#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077' '#1085#1072#1095#1080#1085#1072#1102#1097#1080#1077#1089#1103' '#1085#1072' 2, 3, 4 '#1080' 5'#13'8['#1084#1073'] '#8212' '#1074#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077' ' +
        #1085#1072' 8'#1052' '#1080' 8'#1041#13'______30 (6 '#1087#1086#1076#1095#1105#1088#1082#1080#1074#1072#1085#1080#1081') '#8212' '#1074#1099#1073#1077#1088#1077#1090' '#1074#1089#1077' '#1082#1077#1075#1080' 30'#1083#13'6[^' +
        #1083#1084'] '#8212' '#1074#1099#1076#1077#1083#1080#1090#1100' '#1074#1089#1077' '#1085#1072' 6 '#1082#1088#1086#1084#1077' '#1083#1102#1073#1099#1089#1090#1082#1072' '#1080' '#1084#1086#1083#1086#1095#1082#1080
      HelpType = htKeyword
      HelpKeyword = #1053#1072#1079#1074#1072#1085#1080#1077' '#1085#1072#1095#1080#1085#1072#1077#1090#1089#1103' '#1089
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnChange = FilterChange
    end
  end
  object RxDBGrid1: TDBGridEh
    Left = 0
    Top = 0
    Width = 336
    Height = 441
    Align = alCustom
    DataSource = dsCompany
    FooterColor = clWindow
    FooterFont.Charset = DEFAULT_CHARSET
    FooterFont.Color = clWindowText
    FooterFont.Height = -11
    FooterFont.Name = 'Microsoft Sans Serif'
    FooterFont.Style = []
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
    OptionsEh = [dghFixed3D, dghHighlightFocus]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'Microsoft Sans Serif'
    TitleFont.Style = []
    OnCellClick = RxDBGrid1CellClick
    OnKeyDown = RxDBGrid1KeyDown
    OnKeyPress = RxDBGrid1KeyPress
    OnKeyUp = RxDBGrid1KeyUp
    OnTitleBtnClick = RxDBGrid1TitleBtnClick
    Columns = <
      item
        EditButtons = <>
        FieldName = 'CompanyNo'
        Footers = <>
        Title.Caption = #1050#1086#1076
        Title.TitleButton = True
        Width = 30
      end
      item
        EditButtons = <>
        FieldName = 'CompanyName'
        Footers = <>
        Title.Caption = #1053#1072#1079#1074#1072#1085#1080#1077
        Title.TitleButton = True
        Width = 235
      end
      item
        Checkboxes = True
        EditButtons = <>
        FieldName = 'IsBrand'
        Footers = <>
        Title.Caption = #1041#1088#1101#1085#1076
        Title.TitleButton = True
      end>
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 472
    Width = 336
    Height = 19
    Panels = <
      item
        Alignment = taCenter
        Text = #1042#1099#1073#1088#1072#1085#1086':'
        Width = 60
      end
      item
        Alignment = taCenter
        Width = 35
      end
      item
        Alignment = taRightJustify
        Width = 140
      end
      item
        Alignment = taCenter
        Text = #1042#1089#1077#1075#1086':'
        Width = 60
      end
      item
        Alignment = taCenter
        Width = 35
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
